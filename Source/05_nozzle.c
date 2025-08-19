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

#pragma section @@CODEL subCODEL
/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		NOZZLE_C
#include	"header.h"


/****************************************************************************
*	함수  개요 	:	Nozzle 관련 변수 및 Register 초기화
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Nozzle_Init(void)
{
	/*------------------------------------------------*/
	switch (M_Program){ 								// 	switch(프로그램모드)
		case 0x00: 										// 	[0x00:HARD안정대기]인 경우
			M_NZInitStep = 0;
			C_NZMove = 0;
			C_NZPosition = 0;
			F_MoveFlag = 0;
			M_NZBrakeStep = 0;
			break;
		case 0x11: 										// 	[0x11:TEST MODE]인 경우
			break;
		case 0x22: 										// 	[0x22:MAIN]인 경우
			break;
		default: 										// 	상기 이외
			break;
	}
}

/****************************************************************************
*	함수  개요 	:	Nozzle 원점 Reset
*----------------------------------------------------------------------------
*	기		능 	:	Nozzle 위치 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t Nozzle_Reset(void)
{
	u8_t ret = 0;
	/*------------------------------------------------*/
	switch(M_NZInitStep){
		case 0x00:
			C_NZMove = Z_NZMin;							//	Nozzle 현재 위치 원점 값으로 설정
			M_NZInitStep = 0x10;						//	다음 step
			break;
		case 0x10:
			if(Nozzle_Set(Z_NZMax-100 , 2) == 1){			//	Nozzle 최대 전진 완료 하면
				M_NZInitStep = 0x20;					//	다음 step
			}
			break;
		case 0x20:
			if(Nozzle_Set(Z_NZResetHome-200 , 2) == 1){		//	Nozzle 최대 후진 완료 하면
				C_NZPosition = Z_NZMin;
				C_NZMove = Z_NZMin;
				M_NZInitStep = 0x30;					//	다음 step
				T_NozzleResetWait = 10;
			}
			break;
		case 0x30:
			if(T_NozzleResetWait <= 0){
				//M_NZInitStep = 0x40;					//	다음 step
				M_NZInitStep = 0x31;					//	다음 step
			}
			break;
			
		case 0x31:
			if(f_FvCheck){
				if(Nozzle_Set(Z_NZSelfclean+200 , 2) == 1){		//	Nozzle 원점으로 이동 Z_NZResetHome Z_NZSelfclean
					f_NzComplete = 1;						//	Nozzle 초기화 완료 flag set
					f_FvCheck = 0;
					M_NZInitStep = 0x40;					//	다음 step
				}
			}
			if(f_InitCompletePresure == 1){				//	Stop 키를 눌러 초기화 강제로 종료 시킨 경우
				M_NZInitStep = 0x40;						//	다음 step
			}
			break;
			
		case 0x40:
			if(f_FvComplete){
				if(Nozzle_Set(Z_NozzleHome+30 , 2) == 1){			//	Nozzle 보정값 전진(기구 끝단에 맞추기 위함)
					C_NZPosition = Z_NZMin;
					C_NZMove = Z_NZMin;
					f_FvComplete = 0;
					//f_NzComplete = 1;						//	Nozzle 초기화 완료 flag set
					M_NZInitStep = 0xFE;					//	다음 step
				}
			}
			break;
			
		case 0xFE:										//	Nozzle 원점 setting 완료
			ret = 1;
			break;
		default:
			M_NZInitStep = 0x00;						//	상기 이외
			break;
	}
	
	return(ret);
}

/****************************************************************************
*	함수  개요 	:	Nozzle 동작 위치 설정
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/

u8_t Nozzle_Set(u16_t cnt , u8_t speed)
{
	u8_t ret=0;

	C_NZPosition = cnt;									//	목표 Position 설정
	
	if(F_MoveFlag == 0){								//	Move가 아닌 경우
		if(Nozzle_Move(speed) == 1){			//	목표 Position에 도착 하면
			ret = 1;									//	return 1
		}
	}else{												//	Move인 경우
		if(Nozzle_Move(speed) == 1){			//	목표 Position에 도착 하면
			ret = 1;									//	return 1
		}
	}
	
	return(ret);										//	return
}


/****************************************************************************
*	함수  개요 	:	Nozzle 제어
*----------------------------------------------------------------------------
*	기		능 	:	Nozzle Rpm에 따라 이동
					(return: 1 = 이동 완료, 0 = 이동 중)
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t Nozzle_Move(u8_t speed)
{
	u8_t ret=0;
	/*------------------------------------------------*/
	if(T_NZSpeed > 0){									//	Nozzle 동작 속도
		return(ret);
	}
	/*------- Motor 초기 속도 조절 --------*/
	switch(M_NzRpmStep){
		case 0x00:										//	Motor 초기 동작 RPM 설정(20step)
			T_NZSpeed = 3;								//	3ms 마다 
			if(C_NzRpmCounter < 10){						//	초기 8Count 이하면 는 3ms 마다 Motor 출력
				C_NzRpmCounter++;						//	Counter 증가
			}else{										//	20 Counter 이상이면
				C_NzRpmCounter = 0;						//
				M_NzRpmStep = 0x01;						//	다음 step
			}
			
			break;
		case 0x01:										//	Motor 중반 동작 RPM 설정(20step)
			T_NZSpeed = 3;								//	3ms
			if(C_NzRpmCounter < 10){						//	8Count 이하면 는 3ms 마다 Motor 출력
				C_NzRpmCounter++;						//	Counter 증가
			}else{										//	20 Counter 이상이면
				C_NzRpmCounter = 0;						//
				M_NzRpmStep = 0x02;						//	다음 step
			}
			break;
		case 0x02:										//	Motor 초기 동작 RPM 설정
			T_NZSpeed = speed;							//	설정값
			break;
		default:
			T_NZSpeed = speed;							//	설정값
			break;
	}

	/*----------- Motor 출력 ------------*/
	if(C_NZPosition > C_NZMove){						// 	목표 Counter보다 현재 Counter가 작으면
		C_NZMove++;										//	증가
		f_NzBackLashOper = 1;
		M_NozzleBusy=1;
	}else if(C_NZPosition < C_NZMove){					//	목표 Counter보다 현재 Counter가 크면
		C_NZMove--;										//	감소
		f_NzBackLashOper = 2;
		M_NozzleBusy=1;
	}else if(C_NZPosition == C_NZMove){					//	목표 Counter와 현재 Counter가 같으면
		switch(M_NZBrakeStep){							//	Motor Brake 동작 처리
			case 0x00:
				if(M_NozzleBusy){
					if(f_NzBackLashOper == 1){
						if(C_NzBackLash < ZC_NzBackLash){
							C_NzBackLash++;
						}else{
							M_NZBrakeStep = 0x01;			//	다음 step
						}
					}else if(f_NzBackLashOper == 2){
						if(C_NzBackLash != 0){
							C_NzBackLash--;
						}else{
							M_NZBrakeStep = 0x01;			//	다음 step
						}
					}
				}else{
					M_NZBrakeStep = 0x00;
				}
				break;
			case 0x01:
				if(M_NozzleBusy){
					if(F_MoveFlag == 0){					//	Move 동작이 아니면
						T_NZBrake = Z_MotorBrake;			//	Brake 동작 Timer 100ms Set
					}else{
						T_NZBrake = Z_MotorBrake-5;		//	Brake 동작 Timer 50ms Set
					}
				}
				M_NZBrakeStep = 0x02;					//	다음 step
				break;
			case 0x02:
				if(M_NozzleBusy){
					if(T_NZBrake <= 0){						//	Breke 동작 시간 경과
						M_NzRpmStep = 0;					//	Motor 초기 속도 조절 step 초기화
						M_NZBrakeStep = 0x00;					//	Step 초기화							//	return = 1
						S_NZPort_7 &= 0xF0;					//	이동 완료 되었으면 port low 출력
						f_NzBackLashOper = 0;
						M_NozzleBusy=0;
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
	if(f_NzBackLashOper != 0){							//	동작이 완료되지 않았으면
		S_NZPort_7 = ((S_NZPort_7 & 0xF0)|(NZPhaseDB[(C_NZMove&0x03)] & 0x0F));
														//	Port 출력
	}
	if(!M_NozzleBusy)
	{
		ret = 1;
	}
	return(ret);										//	return
}


/****************************************************************************
*	함수   개요 	:	세정, 비데, 와이드 세정 Nozzle Move 처리
*----------------------------------------------------------------------------
*	기	    능 	:	type 1 = 세정 Move, type 2= 비데 Move, type 3= 와이드 세정 Move
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void NZMoveFun(u8_t type)
{
	/*------------------------------------------------*/
	if(type == Z_REAR){									//	type = 1	세정 Move
		if(F_MoveBusy == OFF){
			if(Nozzle_Set(RearMLocation[D_RxRearNzVal*2] , 2) == 1){
				F_MoveBusy = ON;
			}
		}else{
			if(Nozzle_Set(RearMLocation[(D_RxRearNzVal*2)+1] , 2) == 1){
				F_MoveBusy = OFF;
			}
		}
	}else if(type == Z_KIDS){							//	type = 4	어린이 Move
		if(F_MoveBusy == OFF){
			if(Nozzle_Set(RearMLocation[D_RxKidsNzVal*2] , 2) == 1){
				F_MoveBusy = ON;
			}
		}else{
			if(Nozzle_Set(RearMLocation[(D_RxKidsNzVal*2)+1] , 2) == 1){
				F_MoveBusy = OFF;
			}
		}
	}else if(type == Z_FRONT){							//	type = 2	비데 Move
		if(F_MoveBusy == OFF){
			if(Nozzle_Set(FrontMLocation[D_RxFrontNzVal*2] , 2) == 1){
				F_MoveBusy = ON;
			}
		}else{
			if(Nozzle_Set(FrontMLocation[(D_RxFrontNzVal*2)+1] , 2) == 1){
				F_MoveBusy = OFF;
			}
		}
	}else if(type == Z_WIDEREAR){						//	type = 3 	와이드 세정 Move
		if(F_MoveBusy == OFF){
			if(Nozzle_Set(WidRearMLocation[D_RxWideRearNzVal*2] , 2) == 1){
				F_MoveBusy = ON;
			}
		}else{
			if(Nozzle_Set(WidRearMLocation[(D_RxWideRearNzVal*2)+1] , 2) == 1){
				F_MoveBusy = OFF;
			}
		}
	}else{
		
	}
}

/****************************************************************************
*	함수  개요 	:	Auto중 Nozzle 제어
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Auto_NozzleControl(void)
{
	/*------------------------------------------------*/
	if(F_MoveFlag == 1){								//	Nozzle Move 신호를 받은 경우
		NZMoveFun(M_AutoOperMode);						//	Move
	}else{												//	일반 동작 신호를 받은 경우
		if(M_AutoOperMode == Z_REAR){					//	세정
			Nozzle_Set(RearLocation[D_RxRearNzVal+1] , 2);
		}else if(M_AutoOperMode == Z_FRONT){			//	비데
			Nozzle_Set(FrontLocation[D_RxFrontNzVal+1] , 2);
		}else{	}
	}
}
