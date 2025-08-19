/*******************************************************************************
* Copyright(C) 2010, 2011 Renesas Electronics Corporation
********************************************************************************
**	SYSTEM명		:	IS-11D_Project
**	모델명		:	IS-11D_Project
**	업체명		:	The inus
**	Device		:	R5F100LE, ROM:64K, RAM:4KB, Dataflash: 4KB
**	Compiler	:	CA78K0R V1.71
**	kick up		:	2021. 12. 01 (수)
*******************************************************************************/

/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		FLOWVALVE_C
#include	"header.h"


/****************************************************************************
*	함수  개요 	:	FlowValve 관련 변수 및 Register 초기화
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void FlowValve_Init(void)
{
	/*------------------------------------------------*/
	switch (M_Program){ 								// 	switch(프로그램모드)
		case 0x00: 								// 	[0x00:HARD안정대기]인 경우
			M_FVInitStep = 0;
			C_FVMove = 0;
			C_FVPosition = 0;
			T_FlowValveSelf = 0;
			T_SolOffWait = 0;
			break;
		case 0x11: 								// 	[0x11:TEST MODE]인 경우
			break;
		case 0x22: 								// 	[0x22:MAIN]인 경우
			break;
		default: 								// 	상기 이외
			break;
	}
}


/****************************************************************************
*	함수  개요 	:	Flow Valve 원점 Reset
*----------------------------------------------------------------------------
*	기	능 	:	Flow valve 위치 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t FlowValve_Reset(void)
{
	u8_t ret = 0;
	u8_t data = 0;
	/*------------------------------------------------*/
	switch(M_FVInitStep){
		case 0x00:										//	0. Flow Valve 좌표 설정
			C_FVMove = Z_FVMin;							//	Flow Vlave 현재 위치 원점 값으로 설정
			M_FVInitStep = 0x10;						//	다음 step
			break;
			
		case 0x10:
			if(FlowValve_Set(Z_FVMax , 2) == 1){		//	Flow Valve Stoper에 이동 완료 하면
				M_FVInitStep = 0x20;					//	다음 step
			}
			break;
			
		case 0x20:
			if(FlowValve_Set(ZC_Self , 2) == 1){		//	Flow Valve Self Cleanning에 이동 
				S_FlowMeterOut = 0;						//	Flow meter output pin Low(Flow meter Power ON)
				S_SVBitOn;								//	Sol Valve On
				M_FVInitStep = 0x30;					//	다음 step
			}
			break;
			
		case 0x30:										//	3. 수류 체크(Solvalve Off)
			/*	FlowMeter 동작 check	*/
			if(DC_FmPulse > ZDC_FmPulse){				//	Flow Meter 검지시 정상인 경우
				if(T_FmCheck <= 0){ 
					data = 1;
					f_FvCheck = 1;						// 
					S_SVBitOff;							//	Sol Valve Off
					M_FVInitStep = 0x40;				//	다음 step
				}
			}else{
				data = 0;
				T_FmCheck = ZT_FmCheck;					//	1초
			}
			if(f_InitCompletePresure == 1){				//	Stop 키를 눌러 초기화 강제로 종료 시킨 경우
				data = 1;
				T_FlowValveSelf = 0;
				M_FVInitStep = 0x50;					//	다음 step
			}
			break;
			
		case 0x40:
			if(f_NzComplete){
				if(FlowValve_Set(ZC_Rear_3 , 2) == 1){	//	Flow Valve Self Cleanning에 이동 
					S_SVBitOn;							//	Sol Valve On
					f_NzComplete = 0;
					f_FvCheck2 = 1;
				}
			}
			if((DC_FmPulse > ZDC_FmPulse) && (f_FvCheck2 == 1)){
				T_FlowValveSelf = ZT_FlowValveSelf;		//	Solvalve On timer 설정(5초)
				S_SVBitOn;								//	Sol Valve On
				M_FVInitStep = 0x50;					//	다음 step
			}
			break;
			
		case 0x50:
			if(T_FlowValveSelf <= 0){					//	Sol Valve On 동작 대기 Timer가 경과되면 T_HardWait
				T_SolOffWait = ZT_SolOffWait;			//	Sol Valve Off 동작 대기 Timer 설정
				S_SVBitOff;								//	Sol Valve Off
				M_FVInitStep = 0x60;					//	다음 step
			}
			break;
			
		case 0x60:
			if(T_SolOffWait <= 0){						//	Sol Valve On 동작 대기 Timer가 경과되면 T_HardWait
				f_FvComplete = 1;						// fv reset complete 
				f_NzComplete = 0;
				M_FVInitStep = 0xFE;					//	다음 step
			}
			break;
			
		case 0xFE:										//	5. 초기화 완료
			ret = 1;									//	retun = 1;
			break;
			
		default:										//	상기 이외
			M_FVInitStep = 0x00;						//	step 초기화
			S_SVBitOff;									//	Sol Valve Off
			break;
	}
	return(ret);
}

/****************************************************************************
*	함수  개요 	:	Flow Valve 동작 위치 설정
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t FlowValve_Set(u16_t cnt , u8_t speed)
{
	u8_t ret=0;
	/*------------------------------------------------*/
	C_FVPosition = cnt;								//	목표 Position 설정
	
	if(FlowValve_Move(speed) == 1){					//	목표 Position에 도착 하면
		ret = 1;									//	return 1
	}

	return(ret);									//	return
}

/****************************************************************************
*	함수  개요 	:	Flow Valve 이동
*----------------------------------------------------------------------------
*	기		능 	:	Motor Rpm에 따라 이동
					(return: 1 = 이동 완료, 0 = 이동 중)
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t FlowValve_Move(u8_t speed)
{
	u8_t ret=0;
	/*------------------------------------------------*/
	if(T_FVSpeed > 0){								//	Nozzle 동작 속도
		return(ret);
	}
		/*------- Motor 초기 속도 조절 --------*/
	switch(M_FvRpmStep){
		case 0x00:
			T_FVSpeed = 3;
			if(C_FvRpmCounter < 10){				//	초기 8Count 이하면 는 3ms 마다 Motor 출력
				C_FvRpmCounter++;					//	Counter 증가
			}else{									//	20 Counter 이상이면
				C_FvRpmCounter = 0;					//
				M_FvRpmStep = 0x01;					//	다음 step
			}
			break;
		case 0x01:
			T_FVSpeed = 3;
			if(C_FvRpmCounter < 10){				//	8Count 이하면 는 3ms 마다 Motor 출력
				C_FvRpmCounter++;					//	Counter 증가
			}else{									//	20 Counter 이상이면
				C_FvRpmCounter = 0;					//
				M_FvRpmStep = 0x02;					//	다음 step
			}
			break;
		case 0x02:
			T_FVSpeed = speed;						//	설정 값
			break;
		default:
			T_FVSpeed = speed;						//	설정 값
			break;
	}
	
	/*----------- Motor 출력 ------------*/
	if(C_FVPosition > C_FVMove){					// 	목표 Counter보다 현재 Counter가 작으면
		C_FVMove++;									//	증가
		f_FvBackLashOper = 1;
		M_FVBusy=1;
	}else if(C_FVPosition < C_FVMove){				//	목표 Counter보다 현재 Counter가 크면
		C_FVMove--;									//	감소
		f_FvBackLashOper = 2;
		M_FVBusy=1;
	}else if(C_FVPosition == C_FVMove){				//	목표 Counter와 현재 Counter가 같으면
		switch(M_FVBrakeStep){						//	Motor Brake 동작 처리
			case 0x00:
				if(M_FVBusy){
					if(f_FvBackLashOper == 1){
						if(C_FvBackLash < ZC_FvBackLash){
							C_FvBackLash++;
						}else{
							M_FVBrakeStep = 0x01;		//	다음 step
						}
					}else if(f_FvBackLashOper == 2){
						if(C_FvBackLash > 0){
							C_FvBackLash--;
						}else{
							M_FVBrakeStep = 0x01;		//	다음 step
						}
					}else{
						M_FVBrakeStep = 0x02;			//	다음 step M_FVBrakeStep = 0x01;
					}
				}else{
					M_FVBrakeStep = 0x00;
				}
				break;
			case 0x01:
				if(M_FVBusy){
					if(F_MassageFlag == 0){				//	Massage 동작이 아니면
						T_FVBrake = Z_MotorBrake;		//	Brake 동작 Timer 100ms Set
					}else{
						T_FVBrake = Z_MotorBrake-5;		//	Brake 동작 Timer 50ms Set
					}
				}
				M_FVBrakeStep = 0x02;					//	다음 step
				break;
			case 0x02:
				if(M_FVBusy){
					if(T_FVBrake <= 0){					//	Break 동작 Timer 경과 완료
						M_FvRpmStep = 0x00;
						M_FVBrakeStep = 0x00;
						S_FVPort_7 &= 0x0F;
						f_FvBackLashOper = 0;
						M_FVBusy=0;
					}
				}else{
					M_FVBrakeStep = 0x00;
				}
				break;

			default:
				M_FVBrakeStep = 0x00;
				break;
		}
	}else{	}
	
	/* Port에 따라 변경 해야함 */	
	if(f_FvBackLashOper != 0){									//	동작이 완료되지 않았으면
		S_FVPort_7 = ((S_FVPort_7 & 0x0F)|(FVPhaseDB[((C_FVMove+C_FvBackLash)&0x03)] & 0xF0));	//	Port 출력
	}
	if(!M_FVBusy)
	{
		ret = 1;
	}
	return(ret);
}

/****************************************************************************
*	함수   개요 	:	세정, 비데, 와이드 세정 Massage 처리
*----------------------------------------------------------------------------
*	기	    능 	:	type 1 = 세정 Massage, type 2= 비데 Massage, type 3= 와이드 세정 Massage
					수압 1단~5단 까지 순차적으로 이동함
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void MassageFun(u8_t type)
{
	/*------------------------------------------------*/
	if((type == Z_REAR)||(type == Z_KIDS)){				//	type = 1,4	세정 Massage
		if(F_MassageBusy == OFF){						//	MASSAGE 
			if(FlowValve_Set(DT_FVRLocation[1] , 2) == 1){	//	세정 1단
				F_MassageBusy = ON;
			}
		}else{
			if(FlowValve_Set(DT_FVRLocation[5] , 2) == 1){	//	세정 5단
				F_MassageBusy = OFF;
			}
		}
	}else if(type == Z_FRONT){							//	type = 2	비데 Massage
		if(F_MassageBusy == OFF){						//	MASSAGE 동작
			if(FlowValve_Set(DT_FVFLocation[1] , 2) == 1){	//	비데 1단
				F_MassageBusy = ON;
			}
		}else{
			if(FlowValve_Set(DT_FVFLocation[5] , 2) == 1){	//	세정 5단
				F_MassageBusy = OFF;
			}
		}
	}else if(type == Z_WIDEREAR){						//	type = 3	와이드 세정  Massage
		if(F_MassageBusy == OFF){						//	MASSAGE 동작
			if(FlowValve_Set(DT_FVWLocation[1] , 2) == 1){	//	와이드 세정 1단
				F_MassageBusy = ON;
			}
		}else{
			if(FlowValve_Set(DT_FVWLocation[5] , 2) == 1){	//	와이드 세정 5단
				F_MassageBusy = OFF;
			}
		}
	}else{}	
}

/****************************************************************************
*	함수  개요 	:	Auto중 Flow valve 제어
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Auto_FlowValveControl(void)
{
	/*------------------------------------------------*/
	if(F_MassageFlag == 1){								//	Massage 신호를 받은 경우
		MassageFun(M_AutoOperMode);						//	Massage
	}else{												//	일반 동작 신호를 받은 경우
		if(M_AutoOperMode == Z_REAR){					//	세정
			FlowValve_Set(DT_FVRLocation[D_RxRearFvVal+1] , 2);
		}else if(M_AutoOperMode == Z_FRONT){			//	비데
			FlowValve_Set(DT_FVFLocation[D_RxFrontFvVal+1] , 2);
		}else{	}
	}
}

/****************************************************************************
*	함수  개요 	:	Flow Valve 동작 중 초기화
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t FV_Reset(void)
{
	u8_t ret = 0;
	/*------------------------------------------------*/
	switch(M_FVResetStep){
		case 0x00:										//	0. Flow Valve 좌표 설정
			C_FVMove = Z_FVMin;							//	Flow Vlave 현재 위치 원점 값으로 설정
			M_FVResetStep = 0x10;						//	다음 step
			break;
			
		case 0x10:
			if(FlowValve_Set(Z_FVMax , 2) == 1){		//	Flow Valve Stoper에 이동 완료 하면
				M_FVResetStep = 0x20;					//	다음 step
			}
			break;

		case 0x20:
			if(FlowValve_Set(ZC_Self , 2) == 1){		//	Flow Valve Self Cleanning에 이동 
				M_FVResetStep = 0xFE;					//	다음 step
			}
			break;
			
		case 0xFE:										//	5. 초기화 완료
			M_FVResetStep = 0;
			ret = 1;									//	retun = 1;
			break;
			
		default:										//	상기 이외
			M_FVResetStep = 0x00;						//	step 초기화
			S_SVBitOff;									//	Sol Valve Off
			break;
	}
	return(ret);
}