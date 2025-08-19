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
//	@@CODEL Error 발생시 작성
/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		OPERATION_C
#include	"header.h"

/****************************************************************************
*	함수   개요 	:	
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void OperationInit(void)
{
	/*------------------------------------------------*/
	switch (M_Program){								//	switch(프로그램 모드)
		case 0x00:									//	[0x00:초기화 설정]
			M_OPStep = 0x00;
			break;
		case 0x11:									//	[0x11:검사]
			break;
		case 0x22:									//	[0x22:MAIN]
			break;
		default:									//	상기 이외 then
			break;
	}
}

/****************************************************************************
*	함수   개요 	:	세정, 비데, 건조, Kids, Auto, Self Cleaning(전,후) 동작 시퀀스
*----------------------------------------------------------------------------
*	기	     능 	:	세정, 비데, 건조, Kids, Auto, Self Cleaning(전,후) 동작 사양
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Operation_Control(void)
{
	typedef struct{
		void	(*exe)(void);						//	이행 조건 함수
	}MainOper;
	
	static const MainOper DT_MainOper[]
	={
		{SC_MainOperStep00},						//	00 	: 정지(대기)
		{SC_MainOperStep10},						//	10	: 세정(Rear)
		{SC_MainOperStep20},             			//	20	: 와이드 세정(Wide 세정)
		{SC_MainOperStep30},             			//	30	: 비데(Front)
		{SC_MainOperStep40},             			//	40	: 자동(Auto)
		{SC_MainOperStep50},             			//	50	: 어린이(KIDS)
		{SC_MainOperStep60},             			//	60	: 건조(Dry)
		//{SC_MainOperStep70},             			//	70	: Auto Flush
		{SC_MainOperStep80},             			//	80	: Nozzle 자동 청소
		{SC_MainOperStep90},             			//	90	: Nozzle 수동 청소
	};
	
	DT_MainOper[M_OPStep].exe();					//	각 스탭 처리 함수 호출
}

/****************************************************************************
*	함수   개요 	:	동작도중 스위치 눌렸을때 처리
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t KeyScanService(void)
{
	u8_t ret = 0;
	/*------------------------------------------------*/
	if(f_StopKey == 1){									//	정지 키
		B_KeyBackUp_1.word = F_KeyData_1.word;			//	Key값 back Up
	}else if(f_RearKey == 1){							//	세정 키
		B_KeyBackUp_1.word = F_KeyData_1.word;			//	Key값 back Up
	}else if(f_WideRearKey == 1){						//	와이드 세정 키
		B_KeyBackUp_1.word = F_KeyData_1.word;			//	Key값 back Up
	}else if(f_FrontKey == 1){							//	비데 키
		B_KeyBackUp_1.word = F_KeyData_1.word;			//	Key값 back Up
	}else if(f_KidsKey == 1){							//	어린이 키
		B_KeyBackUp_1.word = F_KeyData_1.word;			//	Key값 back Up
	}else if(f_AutoKey == 1){							//	자동 키
		B_KeyBackUp_1.word = F_KeyData_1.word;			//	Key값 back Up
	}else if(f_DryKey == 1){							//	건조 키
		B_KeyBackUp_1.word = F_KeyData_1.word;			//	Key값 back Up
	}else if(f_NAClearKey == 1){						//	자동 노즐 청소 키
		B_KeyBackUp_2.word = F_KeyData_2.word;			//	Key값 back Up
	}else if(f_NMClearKey == 1){						//	수동 노즐 청소 키
		B_KeyBackUp_2.word = F_KeyData_2.word;			//	Key값 back Up
	}/*else if(f_User1Key == 1){						//	수동 노즐 청소 키
		B_KeyBackUp_2.word = F_KeyData_2.word;			//	Key값 back Up
	}else if(f_User2Key == 1){						//	수동 노즐 청소 키
		B_KeyBackUp_2.word = F_KeyData_2.word;			//	Key값 back Up
	}*/else{	}
	
	F_KeyData_1.word = 0;								//	Key값 clr
	F_KeyData_2.word = 0;								//	Key값 clr
	
	return(ret);
}

/****************************************************************************
*	함수   개요 	:	동작전 self cleanning
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t SelfCleanning_Before(void)
{
	u8_t ret = 0;
	u16_t l_wtsettemp = 0;
	u16_t buff = 0;
	u16_t WtValue = 0;
	//u16_t WtRevision = 0;
	/*------------------------------------------------*/
	switch(M_BeforeSelfcln){
		case 0x00:										//	0. 초기화
			PIDControl_OFF();
			WtValuebuf = 0;
			M_AutoOperMode = 0;							//	자동 동작 모드 clr
			T_OperTime = 0;								//	동작 시간 초기화
			S_SVBitOff;									//	Sol Valve Off
			f_HeaterWater = OFF;						//	온수 Heater Off
			f_HeaterDry = OFF;							//	건조 Heater Off
			D_WtSetTempBack = D_WtSetTemp;
			f_PID_Off = OFF;
			f_SelfTime = 0;
			M_AfterSelfcln  = 0;						//	동작 후 self cleanning step 초기화
			M_BeforeSelfcln = 0x01;						//	동작 전 self cleanning step up
			D_RxKidsFvVal_Backup = D_RxKidsFvVal = 0;							//  1단 수압
			D_RxKidsNzVal = 4;							//  5단 노즐
			break;

			
		case 0x01:										//	1. 모터 초기화
			if(!f_flag1){
				if(Nozzle_Set(Z_NZResetHome , 2) == 1){		//	Nozzle 원점으로 이동 Z_NZResetHome Z_NZSelfclean
					f_flag1 = 1;
				}
			}
			if(f_flag1){
				if(Nozzle_Set(Z_NZSelfclean , 2) == 1){		//	Nozzle 원점으로 이동 Z_NZResetHome Z_NZSelfclean
					f_flag2 = 1;
				}
			}

			if(DryArm_Set(Z_DryWaterOut) == 1){		//	건조 전진(내부 물 차는거 방지)
				f_flag3 = 1;
			}
	
			if((f_flag1)&&(f_flag2)&&(f_flag3)){
				f_flag = 0;
				M_BeforeSelfcln = 0x02;				//	동작 전 self cleanning step up
				D_SelClrfRevision = 0;
			}
			break;
			
		case 0x02:										//	2. Flow valve 동작 위치 1단 이동
			if((D_WaterInTemp >= 0) && (D_WaterInTemp < 150)){
				if(D_RxWtTemSetVal == 1){
					if((fB_RearMode)||(fB_AutoMode)||(fB_KidsMode)){//	세정, 자동, 어린이 키가 눌렸을때
						if(D_RxRearFvVal == 0){
							if(FlowValve_Set(ZC_Rear_5 , 2) == 1){		//	Flow Valve가 세정 5단 위치로 이동
								f_flag1 = 1;
							}
						}else{
							if(FlowValve_Set(ZC_Rear_3, 2) == 1){		//	Flow Valve가 세정 3단 위치로 이동
								f_flag1 = 1;
								f_SelfTime = 1;
							}
						}
					}else if(fB_WideRearMode){					//	와이드 세정 키가 눌렸을 때
						if(FlowValve_Set(ZC_WideRear_4 , 2) == 1){	//	Flow Valve가 와이드 세정 4단 위치로 이동
							f_flag1 = 1;
						}
					}else if(fB_FrontMode){						//	비데 키가 눌렸을 때
						if(D_RxFrontFvVal == 0){
							if(FlowValve_Set(ZC_Front_3 , 2) == 1){		//	Flow Valve가 비데 3단 위치로 이동
								f_flag1 = 1;
							}
						}else{
							if(FlowValve_Set(ZC_Front_3, 2) == 1){		//	Flow Valve가 비데 3단 위치로 이동
								f_flag1 = 1;
								f_SelfTime = 1;
							}
						}
					}else{										//	상기 이외 동작일때
						if(FlowValve_Set(ZC_Self , 2) == 1){		//	Flow Valve self cleaning 위치로 이동
							f_flag1 = 1;
						}
					}
				}
				else if(D_RxWtTemSetVal == 3){
					if((fB_RearMode)||(fB_AutoMode)||(fB_KidsMode)){//	세정, 자동, 어린이 키가 눌렸을?
						if(D_RxRearFvVal == 0){
							if(FlowValve_Set(ZC_Rear_4 , 2) == 1){		//	Flow Valve가 세정 4단 위치로 이동
								f_flag1 = 1;
							}
						}else{
							if(FlowValve_Set(ZC_Rear_4 , 2) == 1){		//	Flow Valve가 세정 4단 위치로 이동
								f_flag1 = 1;
								f_SelfTime = 2;
							}
						}
					}else if(fB_WideRearMode){					//	와이드 세정 키가 눌렸을 때
						if(FlowValve_Set(ZC_WideRear_5 , 2) == 1){	//	Flow Valve가 와이드 세정 5단 위치로 이동
							f_flag1 = 1;
						}
					}else if(fB_FrontMode){						//	비데 키가 눌렸을 때
						if(D_RxFrontFvVal == 0){
							if(FlowValve_Set(ZC_Front_4, 2) == 1){		//	Flow Valve가 비데 4단 위치로 이동
								f_flag1 = 1;
							}
						}else{
							if(FlowValve_Set(ZC_Front_3_5, 2) == 1){		//	Flow Valve가 비데 3.5단 위치로 이동
								f_flag1 = 1;
								f_SelfTime = 2;
							}
						}
					}else{										//	상기 이외 동작일때
						if(FlowValve_Set(ZC_Self , 2) == 1){		//	Flow Valve self cleaning 위치로 이동
							f_flag1 = 1;
						}
					}
				}
				else{
					if((fB_RearMode)||(fB_AutoMode)||(fB_KidsMode)){//	세정, 자동, 어린이 키가 눌렸을때
						if(FlowValve_Set(ZC_Rear_3_5 , 2) == 1){		//	Flow Valve가 세정 3.5단 위치로 이동
							f_flag1 = 1;
						}
					}else if(fB_WideRearMode){					//	와이드 세정 키가 눌렸을 때
						if(FlowValve_Set(ZC_WideRear_5 , 2) == 1){	//	Flow Valve가 와이드 세정 5단 위치로 이동
							f_flag1 = 1;
						}
					}else if(fB_FrontMode){						//	비데 키가 눌렸을 때
						if(FlowValve_Set(ZC_Front_3_5 , 2) == 1){		//	Flow Valve가 비데 3.5단 위치로 이동
							f_flag1 = 1;
						}
					}else{										//	상기 이외 동작일때
						if(FlowValve_Set(ZC_Self , 2) == 1){		//	Flow Valve self cleaning 위치로 이동
							f_flag1 = 1;
						}
					}
				}
			}else{

				if((fB_RearMode)||(fB_AutoMode)||(fB_KidsMode)){//	세정, 자동, 어린이 키가 눌렸을때
					if(FlowValve_Set(ZC_Rear_3_5 , 2) == 1){		//	Flow Valve가 세정 3.5단 위치로 이동
						f_flag1 = 1;
					}
				}else if(fB_WideRearMode){					//	와이드 세정 키가 눌렸을 때
					if(FlowValve_Set(ZC_WideRear_4 , 2) == 1){	//	Flow Valve가 와이드 세정 4단 위치로 이동
						f_flag1 = 1;
					}
				}else if(fB_FrontMode){						//	비데 키가 눌렸을 때
					if(FlowValve_Set(ZC_Front_3_5 , 2) == 1){		//	Flow Valve가 비데 3.5단 위치로 이동
						f_flag1 = 1;
					}
				}else{										//	상기 이외 동작일때
					if(FlowValve_Set(ZC_Self , 2) == 1){		//	Flow Valve self cleaning 위치로 이동
						f_flag1 = 1;
					}
				}

			}
			
			if(f_flag1){								//	Nozzle & Flow Valve가 이동 완료 한 경우
				f_flag1 = 0;
				M_BeforeSelfcln = 0x03;					//	동작 전 self cleanning step up
			}
			break;	
			
		case 0x03:										//	3. 온수 Heater On & Sol valve On (온수 예열)
			S_SVBitOn;									//	Sol valve On
			if(D_RxWtTemSetVal != 0){
				f_HeaterWater = ON;							//	온수 Heater ON
				if((D_WaterInTemp >= 0) && (D_WaterInTemp < 50)){
					D_OperTime = T_OperTime = 90;			//	self cleaning 동작 최대 시간 9초 설정
				}else if((D_WaterInTemp >= 50) && (D_WaterInTemp < 80)){
					D_OperTime = T_OperTime = 85;			//	self cleaning 동작 최대 시간 8.5초 설정
				}else if((D_WaterInTemp >= 80) && (D_WaterInTemp < 100)){
					if(f_SelfTime == 1){
						D_OperTime = T_OperTime = 63; //세정 비데 33도시 초기 튀는거 방지 
						f_SelfTime = 0;
					}else if(f_SelfTime == 2){
						D_OperTime = T_OperTime = 75; 
						f_SelfTime = 0;
					}else{
						D_OperTime = T_OperTime = 80;	
						f_SelfTime = 0;
					}
				}else if((D_WaterInTemp >= 100) && (D_WaterInTemp < 130)){
					if(f_SelfTime == 1){
						D_OperTime = T_OperTime = 65;
						f_SelfTime = 0;
					}else if(f_SelfTime == 2){
						D_OperTime = T_OperTime = 77; 
						f_SelfTime = 0;
					}else{
						D_OperTime = T_OperTime = 75;
						f_SelfTime = 0;
					}
				}else if((D_WaterInTemp >= 130) && (D_WaterInTemp < 150)){
					D_OperTime = T_OperTime = 70;
				}else if((D_WaterInTemp >= 150) && (D_WaterInTemp < 180)){
					D_OperTime = T_OperTime = 63;				//	self cleaning 동작 최대 시간 6.3초 설정
				}else if((D_WaterInTemp >= 180) && (D_WaterInTemp < 200)){
					D_OperTime = T_OperTime = 58;			//	self cleaning 동작 최대 시간 5.8초 설정
				}else if((D_WaterInTemp >= 200) && (D_WaterInTemp < 240)){
					D_OperTime = T_OperTime = 56;			//	self cleaning 동작 최대 시간 5.6초 설정
				}else if((D_WaterInTemp >= 240) && (D_WaterInTemp < 270)){
					D_OperTime = T_OperTime = 54;			//	self cleaning 동작 최대 시간 5.4초 설정
				}else if((D_WaterInTemp >= 270) && (D_WaterInTemp < 300)){
					D_OperTime = T_OperTime = 40;			//	self cleaning 동작 최대 시간 4초 설정
				}else{D_OperTime = T_OperTime = 30;}		// 그외 3초 
			}else{
				T_OperTime = 20;						//	self cleaning 동작 시간 2초 설정
			}
			M_BeforeSelfcln = 0x77;						//	step up
			f_SelfTime = 0;
			f_Speed = 0;
			break;

		case 0x77:
			l_wtsettemp = DT_WtSetTemp[D_RxWtTemSetVal];	
//********************************FLOW RATE**************************************************************//

			WtValue = DT_WtParametor[DC_FmPulse];	
			WtValuebuf = WtValue;
			D_WtFlow = WtValue/60;						//	초당 유입되는 입수 유량(mL)
		
//********************************************************************************************************//
			if(D_RxWtTemSetVal != 0){
				if(D_WaterInTemp < l_wtsettemp) {	
					if(D_WaterOutTemp < (l_wtsettemp)) {
						if(!f_Speed){
							T_WPHTimer = ((l_wtsettemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
							WHPOut = 100;
							T_NoHeatLimet = 100;
							f_Speed = ON;
						}
					}
//****************************************PI 제어 추가 (초기 가열량 증가)****************************************************//					
					if(T_WtDeltaT_Self <= 0){									
						Error = (l_wtsettemp - (D_WaterOutTemp));			// 목표출수 온도 - 현재 출수 온도 값  = 에러 (잔류 편차 )
						if((D_WaterInTemp >= 0) && (D_WaterInTemp <= 200)){
//****************************************온수온도 39도시 P 제어 ****************************************************//						
							if(D_RxWtTemSetVal == 3){
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Kp_Term =  0.40 * Error;			// P GAIN * 에러 = Kp_Term
									     }else if(D_RxRearFvVal == 3){
									      	Kp_Term =  0.38 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Kp_Term =  0.33 * Error;			// P GAIN * 에러 = Kp_Term
									     }else if(D_RxRearFvVal == 1){
									      	Kp_Term =  0.32 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.12 * Error;			// P GAIN * 에러 = Kp_Term
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Kp_Term =  0.43 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Kp_Term =  0.42 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Kp_Term =  0.37 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Kp_Term =  0.33 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.32 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Kp_Term =  0.53 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Kp_Term =  0.47 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Kp_Term =  0.43 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Kp_Term =  0.38 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.33 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{}
									}
								}
								else{
									PIDControl_OFF();
								}
							}
//****************************************온수온도 36도시 P 제어 ****************************************************// 
							else if(D_RxWtTemSetVal == 2){
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxRearFvVal == 3){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxRearFvVal == 1){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.25 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{}
									}
								}
								else{
									PIDControl_OFF();
								}

							}
//****************************************온수온도 33도시 P 제어 ****************************************************// 

							else if(D_RxWtTemSetVal == 1){
									if(D_WaterOutTemp < D_WtSetTemp - 50){
										if(fB_RearMode == 1){
											if(D_RxRearFvVal == 4){
									  			Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxRearFvVal == 3){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxRearFvVal == 2){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxRearFvVal == 1){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxRearFvVal == 0){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else{}
										}else if(fB_FrontMode == 1){
											if(D_RxFrontFvVal == 4){
									  			Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxFrontFvVal == 3){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxFrontFvVal == 2){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxFrontFvVal == 1){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxFrontFvVal == 0){
										      	Kp_Term =  0.1 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else{}
										}else if(fB_WideRearMode == 1){
											if(D_RxWideRearFvVal == 4){
									  			Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxWideRearFvVal == 3){
										      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxWideRearFvVal == 2){
										      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxWideRearFvVal == 1){
										      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else if(D_RxWideRearFvVal == 0){
										      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 
										     }else{}
										}
									}
									else{
										PIDControl_OFF();
									}
							}else{}
//******************************************************************************************************************// 

						}else{
							if(D_RxWtTemSetVal == 3){                         //39도 
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.5 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.4 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.4 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else{}
								}
								else{
									PIDControl_OFF();
								}	
							}
							else if(D_RxWtTemSetVal == 2){
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.44 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.4 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.4 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else{}
								}
								else{
									PIDControl_OFF();
								}	
							}
							else if(D_RxWtTemSetVal == 1){
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.40 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.35 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.35 * Error;			// P GAIN * 에러 = Kp_Term 
									     }else{
									     	Kp_Term =  0.3 * Error;			// P GAIN * 에러 = Kp_Term
									     }
									}else{}
								}
								else{
									PIDControl_OFF();
								}	
							}
							else{}
						}
						
						
						if(Kp_Term >= 100){					//P anti windup
							Kp_Term = 100;
						}
						if(Kp_Term <= 0){					//P anti windup
							Kp_Term = 0;
						}
						
						I_Error += Error * Dt_Self;            //dt 0.01
						if(I_Error >= 10){				// Integral anti windup
							I_Error = 10;
						}
						
						if(I_Error <= 0){				// Integral anti windup
							I_Error = 0;
						}

						if((D_WaterInTemp >= 0) && (D_WaterInTemp <= 200)){
//****************************************온수온도 39도시 I 제어 ****************************************************// 

							if(D_RxWtTemSetVal == 3){
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Ki_Term =  0.04 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 3){
									      	Ki_Term =  0.038 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Ki_Term =  0.033 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 1){
									      	Ki_Term =  0.033 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Ki_Term =  0.015 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Ki_Term =  0.043 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Ki_Term =  0.043 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Ki_Term =  0.038 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Ki_Term =  0.033 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Ki_Term =  0.033 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Ki_Term =  0.055 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Ki_Term =  0.048 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Ki_Term =  0.044 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Ki_Term =  0.038 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Ki_Term =  0.033 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}
								}
								else{
									PIDControl_OFF();
								}
							}
//****************************************온수온도 36도시 I 제어 ****************************************************//

							else if(D_RxWtTemSetVal == 2){
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 3){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 1){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Ki_Term =  0.03 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}
								}
								else{
									PIDControl_OFF();
								}
							}
//****************************************온수온도 33도시 I 제어 ****************************************************//

							if(D_RxWtTemSetVal == 1){
								if(D_WaterOutTemp < D_WtSetTemp - 50){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 3){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 1){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Ki_Term =  0.01* I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Ki_Term =  0.015 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Ki_Term =  0.015 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Ki_Term =  0.015 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Ki_Term =  0.015 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Ki_Term =  0.01 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}
								}
								else{
									PIDControl_OFF();
								}
							}else{}
//********************************************************************************************************************//

						}else{
							Ki_Term =  0.026 * I_Error;			// I GAIN * I에러 = Ki_Term
						}

						PIDHeaterOut = Kp_Term + Ki_Term;			//최종 PI출력 	
						T_WtDeltaT_Self = ZT_WtDeltaT_Self;			//delta t 초기화 
					}
//********************************************************************************************************************//
				}
			}else{
				PIDControl_OFF();
			}

			if(D_RxWtTemSetVal == 0){				//	온수 설정 온도가 0단인 경우
				if(T_OperTime <= 0){				//	self cleaning시간 경과
					f_flag1 = 1;
					T_WtOverTempChk = 0;
					M_BeforeSelfcln = 0x04;
				}
			}else if((T_OperTime <= 0)){//||(D_WaterOutTemp >= l_wtsettemp-40)){// 설정 온도 -4도 이상 도달한 경우
				f_HeaterWater = OFF;				//	온수 Heater OFF
				S_WaterTracOFF;			
				f_flag1 = 1;
				PIDControl_OFF();
				T_WtOverTempChk = 15;
				M_BeforeSelfcln = 0x04;	
			}else{}
			break;
		case 0x04:										//	4. Heater Off & Sol valve Off
			
			if(f_flag1){								//	셀프크리닝 시간 경과되면
				if((T_WtOverTempChk <= 0) || (D_RxWtTemSetVal <= 0)){			//	잔수 배수 시간 완료되면
														//	온수 온도 설정이 없거나, 설정 온도보다 출수 온도가 낮은 경우
					f_flag1 = 0;
					f_HeaterWater = OFF;				//	온수 Heater OFF
					S_SVBitOff;							//	Sol valve Off
					T_SolOffWait = ZT_SolOffWait;		//	Sol Valve Off 대기 Timer Set
					M_BeforeSelfcln = 0x05;				//	step up
				}
			}
			break;
			
		case 0x05:										//	5. Flow valve self hole로 이동		
			if((D_WaterInTemp > DT_WtSetTemp[Z_WtHigh])||(D_WaterOutTemp > 410)){	//	입수 온도가 39도 이상이면
				if(FlowValve_Set(ZC_Self , 2) == 1){		//	Flow Valve self cleaning 위치로 이동
					S_SVBitOn;							//	Sol valve On
					f_HeaterWater = OFF;				//	온수 Heater OFF
					if(T_BuzzerOnOff <= 0){
						T_BuzzerOnOff = ZT_BuzzerOnOff;	//	Buzzer 타이머 2초 설정
						ToneStep = Z_Buzzer_Mode1;		//	Buzzer 출력
					}
				}else{									//	Flow Valve 위치 이동 완료가 되지 않았으면
					T_WtHighCutThrow = ZT_WtHighCutThrow;//	과승시 물 버림 시간 30초 set
				}
				
				if(T_WtHighCutThrow <= 0){				//	물 버림 시간 30초 경과된 경우
					S_SVBitOff;							//	Sol Valve Off
					B_KeyBackUp_1.word = 0;				//	눌린 Key값 clr
					B_KeyBackUp_2.word = 0;				//	눌린 Key값 clr
					M_BeforeSelfcln = 0x00;				//	Self cleanning 동작 step 초기화
					M_OPStep = Z_SC_MainOperStep00;		//	동작 정지
				}
			}else{										//	입수 온도가 정상 범위면
				if(T_SolOffWait <= 0){					//	Sol valve Off 대기 시간이 종료되면
					M_BeforeSelfcln = 0x11;				//	Self cleanning 동작 step u
				}
			}
			break;
			
		case 0x11:										//	2. Flow Valve 이동
			if(fB_WideRearMode == 1){	
				M_BeforeSelfcln = 0x06;				//	Step up	
			}else{
				if(FlowValve_Set(ZC_Self , 2) == 1){			//	Flow Valve self cleaning으로 이동 완료되면
					S_SVBitOn;									//	Sol Valve On
					f_HeaterWater = ON;
					M_BeforeSelfcln = 0x06;				//	Step up	
				}
			}
				/*
			if(FlowValve_Set(ZC_Self , 2) == 1){			//	Flow Valve self cleaning으로 이동 완료되면
				S_SVBitOn;									//	Sol Valve On
				f_HeaterWater = ON;
				M_BeforeSelfcln = 0x06;				//	Step up	
			}*/
			break;
		
		case 0x06:										//	6. Nozzle 전진
			if((fB_RearMode)||(fB_AutoMode)){			//	세정, 자동 키가 눌린 경우
				if(Nozzle_Set(RearLocation[D_RxRearNzVal+1] , 2) == 1){
														//	Nozzle 전진 완료
					f_flag1 = 1;
				}
			}else if(fB_KidsMode){						//	어린이 키가 눌린 경우
				if(Nozzle_Set(RearLocation[D_RxKidsNzVal+1] , 2) == 1){
														//	Nozzle 전진 완료
					f_flag1 = 1;
				}
			}else if(fB_WideRearMode){					//	와이드 세정 키가 눌린 경우
				if(Nozzle_Set(WidRearLocation[D_RxWideRearNzVal+1] , 2) == 1){
														//	Nozzle 전진 완료
					f_flag1 = 1;
				}
			}else if(fB_FrontMode){						//	비데 키가 눌린 경우
				if(Nozzle_Set(FrontLocation[D_RxFrontNzVal+1] , 2) == 1){
														//	Nozzle 전진 완료
					f_flag1 = 1;
				}
			}else{	}
			
			if(f_flag1 == 1){							//	Nozzle 이동 완료되었으면
				if(fB_WideRearMode == 1){
					S_SVBitOff;	
					f_flag = 0;								//	flag clr
					f_HeaterWater = OFF;
					M_BeforeSelfcln = 0x07;					//	Step up
				}else{
					S_SVBitOff;	
					f_flag = 0;								//	flag clr
					f_HeaterWater = OFF;
					T_SolOffWait = ZT_SolOffWait_2;		//	Sol Valve Off 대기 Timer Set
					M_BeforeSelfcln = 0x66;					//	Step up
				}
				/*
				S_SVBitOff;	
				f_flag = 0;								//	flag clr
				f_HeaterWater = OFF;
				T_SolOffWait = ZT_SolOffWait_2;		//	Sol Valve Off 대기 Timer Set
				M_BeforeSelfcln = 0x66;					//	Step up
				*/
			}
			break;

		case 0x66:
			if(T_SolOffWait <= 0){					//	Sol valve Off 대기 시간이 종료되면
				M_BeforeSelfcln = 0x07;				//	Self cleanning 동작 step u
			}
			break;
			
		case 0x07:										//	7.Flow Valve 동작 위치로 이동			
			if((fB_RearMode)||(fB_AutoMode)||(fB_KidsMode)){//	세정, 자동, 어린이 키가 눌린 경우
				if(FlowValve_Set(DT_FVRLocation[1] , 2) == 1){
														//	Flow Valve가 세정으로 이동 완료
					f_flag1 = 1;
				}
			}else if(fB_WideRearMode){					//	와이드 세정 키가 눌린 경우
				if(FlowValve_Set(DT_FVWLocation[1] , 2) == 1){
														//	Flow Valve가 와이드 세정으로 이동 완료
					f_flag1 = 1;
				}
			}else if(fB_FrontMode){						//	비데 키가 눌린 경우
				if(FlowValve_Set(DT_FVFLocation[1] , 2) == 1){
														//	Flow Valve가 비데으로 이동 완료
					f_flag1 = 1;
				}
			}else{	}
			
			if(f_flag1 == 1){							//	flow valve 이동 완료
				BD_RxRearFvVal = 0;
				BD_RxKidsFvVal = 0;
				BD_RxWideRearFvVal = 0;
				BD_RxFrontFvVal = 0;
				F_SelfCleaning_END = 1;
				f_flag1 = 0;
				M_BeforeSelfcln = 0x00;					//	Step up
				ret = 1;
			}
			break;
						
		default:
			f_flag = 0;
			S_SVBitOff;									//	Sol valve Off
			f_HeaterWater = OFF;						//	온수 Heater flag Off
			T_OperTime = 0;								//	동작 시간 초기화
			M_SelClrStep_10 = 0x00;						//	Step 초기화
			M_OPStep = Z_SC_MainOperStep00;				//	Self Cleaning(동작 후)로 이동
			break;
	}
	return(ret);
}


/****************************************************************************
*	함수   개요 	:	동작 후 self cleaning
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t AfterSelfCln(void)
{	
	u8_t ret = 0;
	/*------------------------------------------------*/
	switch(M_AfterSelfcln){
		case 0x00:										//	0. 동작 종료(온수 관련 부하 OFF)
			PIDControl_OFF();
			WtValuebuf = 0;
			F_SelfCleaning_END = 0;
			T_NoHeatLimet = 0;
			WaterHeaterCount = 0;
			D_WaterHeaterOnTime = 0;
			D_WaterHeaterOut = 0;
			T_DryStopDelay = ZT_DryStopDelay;			//	건조 정지 딜레이 타이머 5초 설정
			F_MassageFlag = 0;							//	Massage flag clr
			f_HeaterDry = OFF;							//	Dry Heater Off
			f_HeaterWater = OFF;						//	온수 Heater OFF
			S_SVBitOff;									//	Sol Valve Off
			D_WtSetTempBack = D_WtSetTemp;
			f_PID_Off = OFF;
			f_SelfTime = 0;
			T_OperTime = 0;								//	동작 시간 초기화
			T_SolOffWait = ZT_SolOffWait;				//	Soff Off 대기시간 설정
			f_DryTurboOper = 0;
			D_RxKidsFvVal_Backup = D_RxKidsFvVal = 0;							//  1단 수압
			D_RxKidsNzVal = 4;							//  5단 노즐
			f_Kids_oper = 0;
			T_Kids_Timer = 0;
			if(B_OperModeBefore != Z_KIDS){
				F_MoveFlag = 0;
				Move_Cnt = 1;
			}
			M_AfterSelfcln = 0xAA;						//	Step up
			break;

		case 0xAA:
			if(f_Dry_Oper == 1){						//	건조 히터가 켜져 있는 경우
				DryFan_Oper(DT_DYFan[0]);				//	50%
				if(T_DryStopDelay <= 0){				//	건조 동작 시간 경과된 경우
					DryFan_Oper(0);						//	드라이 OFF
					f_DryTurboOper = 0;
					M_AfterSelfcln = 0x01;	
				}
			}else{										//	건조 히터가 꺼져 있는 경우
				T_DryStopDelay = 0;						//	건조 정지 딜레이 타이머 0초
				M_AfterSelfcln = 0x01;	
			}
			break;
			
		case 0x01:										//	1. 건조 & Sol valve 종료 대기 타이머 경과
			if(T_SolOffWait <= 0){						//	Sol off 대기시간 경과되면
				f_flag1 = 1;							//	flag set
			}

			if(f_flag1){								//	Sol valve, 건조 동작 완료된 경우
				f_flag = 0;								//	flag 초기화
				if(f_Dry_Oper == 1){
					M_AfterSelfcln = 0x08;
				}else{
					M_AfterSelfcln = 0x02;					//	step up
				}
			}
			break;

		case 0x02:										//	3. Nozzle Reset
			if(M_OPStep != Z_SC_MainOperStep60){		//	건조 동작이 아니면
				if(((C_NZMove == Z_NZResetHome)&&(C_NZPosition == Z_NZResetHome))
					&&(F_NozzleReset == 0)){			//	Nozzle 위치가 원점이면
					M_AfterSelfcln = 0x03;				//	Self cleanning 동작 step 초기화
					F_NozzleReset = 1;					//	노즐 위치 초기화 flag set
				}else{									//	상기 조건이 아니면
					F_NozzleReset = 1;					//	노즐 위치 초기화 flag set
					if(Nozzle_Set(Z_NZResetHome , 2) == 1){	//	Nozzle Reset
						C_NZPosition = Z_NZMin;
						C_NZMove = Z_NZMin;
						M_AfterSelfcln = 0x03;			//	Self cleanning 동작 step 초기화
					}
				}
			}else{
				M_AfterSelfcln = 0x03;					//	Self cleanning 동작 step 초기화
			}
			break;
			
		case 0x03:										//	
			f_flag1 = 1;		
			if(f_flag1){								//  Nozzle 후진 완료
				f_flag = 0;								//	flag 초기화
				S_SVBitOff;								//	Sol Valve Off
				M_AfterSelfcln = 0x04;					//	다음 step
			}
			break;
			
		case 0x04:										//	4. Nozzle 원점 이동
			if(T_NozzleResetWait > 0){
				return;
			}
	
			if(((M_OPStep == Z_SC_MainOperStep10)||(M_OPStep == Z_SC_MainOperStep20)||(M_OPStep == Z_SC_MainOperStep30)
			||(M_OPStep == Z_SC_MainOperStep40)||(M_OPStep == Z_SC_MainOperStep50)||(M_OPStep == Z_SC_MainOperStep90))&&(F_NozzleReset == 1)){				//	Nozzle Reset 이력이 있으면

				if((M_OPStep == Z_SC_MainOperStep10)
					||((M_OPStep == Z_SC_MainOperStep50))){	//	세정, 어린이 동작일때
					D_SelClrfRevision = -35;
					if(FlowValve_Set(DT_FVRLocation[1] , 2) == 1){
														//	Flow Valve가 세정 1단 위치로 이동
						f_flag2 = 1;					//	flag set
					}
				}else if(M_OPStep == Z_SC_MainOperStep20){//	와이드 세정 동작일 때
					D_SelClrfRevision = -35;;		//	뒤로 nozzle 70step 이동
					if(FlowValve_Set(DT_FVWLocation[1] , 2) == 1){
														//	Flow Valve가 와이드 세정 1단 위치로 이동
						f_flag2 = 1;					//	flag set
					}
				}else if(M_OPStep == Z_SC_MainOperStep30){//	비데 동작일 때
					D_SelClrfRevision = -35;		//	뒤로 nozzle 100step 이동
					if(FlowValve_Set(DT_FVFLocation[1] , 2) == 1){
														//	Flow Valve가 비데 1단 위치로 이동
						f_flag2 = 1;					//	flag set
					}
				}else if(M_OPStep == Z_SC_MainOperStep40){	
														//	자동 동작일 때
					if(M_AutoOperMode == Z_REAR){		//	세정
						D_SelClrfRevision = -35;
						if(FlowValve_Set(DT_FVRLocation[1] , 2) == 1){
														//	Flow Valve가 세정 1단 위치로 이동
							f_flag2 = 1;				//	flag set
							M_AutoOperMode = 0;			//	자동 동작 모드 clr
						}
					}else if(M_AutoOperMode == Z_FRONT){//	비데
						D_SelClrfRevision = -35;	//	뒤로 nozzle 100step 이동
						if(FlowValve_Set(DT_FVFLocation[1] , 2) == 1){
														//	Flow Valve가 비데 1단 위치로 이동
							f_flag2 = 1;				//	flag set
							M_AutoOperMode = 0;			//	자동 동작 모드 clr
						}
					}else{
						f_flag2 = 1;					//	flag set
					}
				}else{									//	상기 이외 동작일때
					if(FlowValve_Set(DT_FVRLocation[1] , 2) == 1){
						D_SelClrfRevision = 0;
						f_flag2 = 1;
					}
				}
				if(!f_flag1){
					if(Nozzle_Set(Z_NZResetHome , 2) == 1){		//	Nozzle 원점으로 이동
						f_flag1 = 1;
					}
				}
				
				if(f_flag1){
					if(Nozzle_Set(Z_NZSelfclean , 2) == 1){		//	Nozzle 원점으로 이동 Z_NZResetHome Z_NZSelfclean
						f_flag3 = 1;
					}
				}
				if((f_flag1 == 1)&&(f_flag2 == 1)&&(f_flag3 == 1)){
					f_flag = 0;
					S_SVBitOn;							//	Sol Valve On
					T_AfterSelfClean = 70;				//	Self Cleannig 동작 시간 4.0초 설정
					M_AfterSelfcln = 0x05;				//	다음 step
					F_NozzleReset = 0;
				}
			}else{
				M_AfterSelfcln = 0x08;					//	다음 step
			}
			break;
		
		case 0x05:										//	5. Self cleanning 동작
			if(T_AfterSelfClean <= 0)				{//	Self Cleannign 시간 완료
					f_flag1 = 1;
			}
			if(f_flag1 == 1){
				S_SVBitOff;								//	Sol Valve Off
				T_SolOffWait = ZT_SolOffWait;			//	Sol Off 대기 시간 설정
				f_flag1 = 0;
				M_AfterSelfcln = 0x06;					//	다음 step
			}
			break;
			
		case 0x06:										//	6. Sol valve Off 대기	
			if(T_SolOffWait <= 0){						//	Sol Off 대기 시간이 완료되면
				if(Nozzle_Set(Z_NZResetHome-D_SelClrfRevision , 2) == 1){		//	Nozzle 원점으로 이동
					C_NZPosition = Z_NZMin;
					C_NZMove = Z_NZMin;
					M_AfterSelfcln = 0x07;				//	다음 step
				}
			}
			break;

		case 0x07:
			if(((C_FlowValveResetCount >= 3)&&(B_KeyBackUp_1.word == 0))
			||(F_FVResetBusy)){
														//	2회 초과 동작 한 경우, 다른 동작 키가 눌리지 않은 경우
														//	or Flow Valve Reset 동작이 시작된 경우
				F_FVResetBusy = 1;						//	Flow Vavle Reset동작 시작 flag set
				if(FV_Reset() == 1){					//	Flow vavle Reset
					F_FVResetBusy = 0;
					C_FlowValveResetCount = 0;
					M_AfterSelfcln = 0x08;				//	다음 step
				}
			}else{
				C_FlowValveResetCount++;				//	Flow Valve Reset 하기 위해 동작 횟수 카운트
				M_AfterSelfcln = 0x08;					//	다음 step
			}
			break;

		case 0x08:										//	7. Flow valve self hole로 이동
			if((M_OPStep >= Z_SC_MainOperStep10)&&(M_OPStep <= Z_SC_MainOperStep60)){
														//	세정, 와이드세정, 비데, 어린이, 자동, 건조 동작인 경우
				if(f_flag1 == 0){						//	건조 모터 reset 완료가 되지 않았으면
					if(DryArm_Set(Z_DryArmHome) == 1){	//	건조 모터 Reset
						C_DAPosition = Z_DAMin;			//	위치값 초기화
				 		C_DAMove = Z_DAMin;				//	위치값 초기화
						f_flag1 = 1;					//	동작 완료 flag set
					}
				}
			}else{										//	상기 이외면
				f_flag1 = 1;							//	동작 완료 flag set
			}

			if(f_Dry_Oper == 1){						// 자동 , 어린이 동작 후 건조 모드 종료시 셀프 크리닝 안함 
				f_flag2 = 1;
			}else{
				if(FlowValve_Set(ZC_Self , 2) == 1){	//	Flow Valve Self Cleaning쪽으로 이동
					f_flag2 = 1;
				}
			}
					
			if((f_flag1)&&(f_flag2)){					//	동작 완료 되었으면
				f_flag = 0;								//	flag 초기화
				f_Dry_Oper = 0;
				M_AfterSelfcln = 0x00;					//	self cleanning Step 초기화
				if(B_OperModeBefore == Z_AUTO){
					M_SelClrStep_40 = 0x00;
					M_OPStep = Z_SC_MainOperStep40;
				}
				if(f_Kids_Again){								//  어린이 동작 건조중 어린이 키 눌리면 재동작 하기 위해 
					f_KidsKey = 1;								//	어린이 Key On으로 인식
					F_MoveFlag = 1;								//  Move인 경우 flag set
					f_Kids_Masking_Move = 1;
					Move_Cnt = 1;
					M_OPStep = Z_SC_MainOperStep50;
					f_Kids_Again = 0;
				}
				if(fB_DryMode == 1){					//	건조 키가 눌린 경우
					M_OPStep = Z_SC_MainOperStep60;
				}else if(fB_NMClearMode == 1){			//	수동 노즐 청소 키가 눌린 경우
					M_OPStep = Z_SC_MainOperStep90;
				}else{									//	상기 이외
					M_OPStep = Z_SC_MainOperStep00;
					Stop_Buzcnt = 0;
				}
				ret = 1;
			}
			break;
			
		default:
			S_SVBitOff;									//	Sol Valve Off
			M_AfterSelfcln = 0x00;
			break;
	}
	return(ret);
}

/****************************************************************************
*	함수   개요 	:	0x00 대기 상태 처리
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep00(void)
{
	/*------------------------------------------------*/
	if(M_Program == 0x22){								//	Mainloop 동작 Mode인 경우
		KeyScanService();								//	Key 값 처리
		
		if((fB_RearMode == 1)||(fB_AutoMode == 1)){		//	세정 키 or 자동 키가 눌린 경우
			if(fB_AutoMode == 1){						//	대기 상태에서 자동 키가 바로 눌린 경우
				M_AutoOperMode = Z_REAR;				//	세정 자동 동작 바로 실행
			}
			M_OPStep = Z_SC_MainOperStep10;
		}else if(fB_WideRearMode == 1){					//	와이드 세정 키가 눌린 경우
			M_OPStep = Z_SC_MainOperStep20;
		}else if(fB_FrontMode == 1){					//	비데 키가 눌린 경우
			M_OPStep = Z_SC_MainOperStep30;
		}else if(fB_KidsMode == 1){						//	어린이 키가 눌린 경우
			M_OPStep = Z_SC_MainOperStep50;
		}else if(fB_DryMode == 1){						//	건조 키가 눌린 경우
			M_OPStep = Z_SC_MainOperStep60;
		}else if(fB_NAClearMode == 1){					//	자동 노즐 청소 키가 눌린 경우
			B_KeyBackUp_2.word = 0;						//	동작이 끝나면 해당 모드 Key clr
			M_OPStep = Z_SC_MainOperStep80;
			B_KeyBackUp_1.word = 0;	
		}else if(fB_NMClearMode == 1){					//	수동 노즐 청소 키가 눌린 경우
			B_KeyBackUp_2.word = 0;						//	동작이 끝나면 해당 모드 Key clr
			M_OPStep = Z_SC_MainOperStep90;
			B_KeyBackUp_1.word = 0;	
		}else{	}										//	상기 이외
	}
	
	WtOutputoper();
}

/****************************************************************************
*	함수   개요 	:	0x10 세정(Rear)
*----------------------------------------------------------------------------
*	기	    능 	:	세정 동작 시퀀스
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep10(void)
{
	/*------------------------------------------------*/
	KeyScanService();									//	Key scan
	
	switch(M_SelClrStep_10){
		case 0x00:										//	0. self cleanning 동작
			if(SelfCleanning_Before() == 1){			//	self cleanning 동작 완료
				D_OperTime = T_OperTime = ZT_RearOperTime;	//	동작 시간 설정(120초)
				M_SelClrStep_10 = 0x01;					//	다음 step
			}
			break;
			
		case 0x01:										//	1. 세정 동작 中
			S_SVBitOn;									//	Sol Valve On		
			f_HeaterWater = ON;							//	온수 Heater On
			if(Move_Cnt == 2){F_MoveFlag = 1;}

			Massage_Move_Control(Z_REAR, D_RxRearNzVal, ZT_RearOperTime);
														//	Nozzle 및 Flow Vavle 제어
			if(T_OperTime <= 0){						//	세정 동작 시간이 완료되면
				B_KeyBackUp_1.word = 0;					//	해당 모드 Key clr
				M_SelClrStep_10 = 0x02;					//	Step up
				F_OperFlag = 0;							//	Massage, Move 동작 flag set
				F_Remote_OperStop = 1;					//  시간에 의한 자동종료시 
				FullHigh_Flag = OFF;						//  파워세정 플래그 온  
			}
			break;

		case 0x02:										//	2. self cleanning 동작
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				M_SelClrStep_10 = 0x00;					//	step 초기화
				
#if(Continue_Mode == 1)
				Continue_step = 2;
#endif	
				return;
			}
			break;
			
		default:										//	상기 이외
			f_HeaterWater = OFF;						//	온수 Heater Off
			S_SVBitOff;									//	Sol Valve Off
			T_OperTime = 0;								//	동작 시간 초기화
			M_SelClrStep_10 = 0x00;						//	Step 초기화
			return;										//	밑에 source 미 처리
			break;
	}

	if((fB_WideRearMode == 1)||(fB_FrontMode == 1)||(fB_KidsMode == 1)){
														// 	와이드 세정, 비데, 어린이 키가 눌린 경우
		M_SelClrStep_10 = 0x02;							//	세정 종료 스탭 이행	
		M_BeforeSelfcln = 0x00;	
	}else if(fB_DryMode == 1){
		M_SelClrStep_10 = 0x02;							//	세정 종료 스탭 이행		
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
	}else if((fB_StopMode == 1)||(f_LevelSS == 0)){		//	정지, 착좌 off인 경우
		B_KeyBackUp_1.word = 0;							//	동작 Key값 clr
		M_SelClrStep_10 = 0x02;							//	세정 종료 스탭 이행
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
		F_OperFlag = 0;
		F_Remote_OperStop = 1;					//  시간에 의한 자동종료시 
	}else if(fB_AutoMode == 1){							//	자동키가 눌린 경우
		if(M_SelClrStep_10 == 0x01){					//	동작전 self cleanning이 완료된 경우
			B_KeyBackUp_1.word = 0;						//	동작 Key값 clr
			B_OperModeBefore = Z_REAR;					//	강,약,전,후 조절을 위한 BackUp
			M_AutoOperMode = Z_REAR;					//	자동 동작시 처리할 기능 저장
			M_SelClrStep_10 = 0x00;						//	세정 동작 step 초기화
			M_OPStep = Z_SC_MainOperStep40;				//	자동 동작 step으로 이동
		}
	}
}

/****************************************************************************
*	함수   개요 	:	0x20 와이드 세정(Wide Rear)
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep20(void)
{
	/*------------------------------------------------*/
	KeyScanService();									//	Key scan
	
	switch(M_SelClrStep_20){
		case 0x00:										//	0. self cleanning 동작
			if(SelfCleanning_Before() == 1){			//	self cleanning 동작 완료
				D_OperTime = T_OperTime = ZT_WideRearOperTime;		//	동작 시간 설정(120초)
				M_SelClrStep_20 = 0x01;					//	다음 step
			}
			break;
			
		case 0x01:										//	1. 와이드 세정 동작 中
			S_SVBitOn;									//	Sol Valve On
			f_HeaterWater = ON;							//	온수 Heater On
			if(Move_Cnt == 2){F_MoveFlag = 1;}			
			Massage_Move_Control(Z_WIDEREAR, D_RxWideRearFvVal, ZT_WideRearOperTime);
														//	Nozzle 및 Flow Vavle 제어
			if(T_OperTime <= 0){						//	와이드 세정 동작 시간이 완료되면
				B_KeyBackUp_1.word = 0;					//	해당 모드 Key clr
				M_SelClrStep_20 = 0x02;					//	Step up
				F_OperFlag = 0;							//	Massage, Move 동작 flag set
				F_Remote_OperStop = 1;					//  시간에 의한 자동종료시 
			}
			break;

		case 0x02:										//	2. self cleanning 동작
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				M_SelClrStep_20 = 0x00;					//	step 초기화
#if(Continue_Mode == 1)
				Continue_step = 4;
#endif
				return;
			}
			break;
			
		default:										//	상기 이외
			f_HeaterWater = OFF;						//	온수 Heater Off
			S_SVBitOff;									//	Sol Valve Off
			T_OperTime = 0;								//	동작 시간 초기화
			f_HeaterWater = OFF;						//	온수 Heater OFF
			M_SelClrStep_20 = 0x00;						//	Step 초기화
			return;										//	밑에 source 미 처리
			break;
	}

	if((fB_RearMode == 1)||(fB_FrontMode == 1)			//	세정, 비데 키
		||(fB_KidsMode == 1)||(fB_AutoMode == 1)){		//	어린이, 자동키가 눌린 경우
		M_SelClrStep_20 = 0x02;							//	와이드 세정 종료
		M_BeforeSelfcln = 0x00;							//	샐프클리닝 종료
	}else if(fB_DryMode == 1){							//	건조 키가 눌린 경우
		M_SelClrStep_20 = 0x02;							//	와이드 세정 종료 스탭 이행
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
	}else if((fB_StopMode == 1)||(f_LevelSS == 0)){		//	정지, 착좌 off인 경우
		B_KeyBackUp_1.word = 0;							//	동작 Key값 clr
		M_SelClrStep_20 = 0x02;							//	와이드 세정 종료 스탭 이행
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
		F_OperFlag = 0;
		F_Remote_OperStop = 1;					//  시간에 의한 자동종료시 
	}
}

/****************************************************************************
*	함수   개요 	:	0x30 비데 동작 처리
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep30(void)
{
	/*------------------------------------------------*/
	KeyScanService();									//	Key scan
		
	switch(M_SelClrStep_30){
		case 0x00:										//	0. self cleanning 동작
			if(SelfCleanning_Before() == 1){			//	self cleanning 동작 완료
				D_OperTime = T_OperTime = ZT_FrontOperTime;			//	동작 시간 설정(120초)
				M_SelClrStep_30 = 0x01;					//	다음 step
			}
			break;
			
		case 0x01:										//	1. 비데 동작 中
			S_SVBitOn;									//	Sol Valve On
			f_HeaterWater = ON;							//	온수 Heater On
			if(Move_Cnt == 2){F_MoveFlag = 1;}
			Massage_Move_Control(Z_FRONT, D_RxFrontFvVal, ZT_FrontOperTime);
														//	Nozzle 및 Flow Vavle 제어
			if(T_OperTime <= 0){						//	비데 동작 시간이 완료되면
				B_KeyBackUp_1.word = 0;					//	해당 모드 Key clr
				M_SelClrStep_30 = 0x02;					//	Step up
				F_OperFlag = 0;							//	Massage, Move 동작 flag set
				F_Remote_OperStop = 1;					//  시간에 의한 자동종료시 
			}
			break;

		case 0x02:										//	2. self cleanning 동작
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				M_SelClrStep_30 = 0x00;					//	step 초기화
#if(Continue_Mode == 1)
				Continue_step = 3;
#endif
				return;									//	밑에 source 미 처리
			}
			break;
			
		default:										//	상기 이외
			f_HeaterWater = OFF;						//	온수 Heater Off
			S_SVBitOff;									//	Sol Valve Off
			T_OperTime = 0;								//	동작 시간 초기화
			f_HeaterWater = OFF;						//	온수 Heater OFF
			M_SelClrStep_30 = 0x00;						//	Step 초기화
			break;
	}
	
	if((fB_RearMode == 1)||(fB_WideRearMode == 1)||(fB_KidsMode == 1)){
		M_SelClrStep_30 = 0x02;
		M_BeforeSelfcln = 0x00;
	}else if(fB_DryMode == 1){
		M_SelClrStep_30 = 0x02;							//	세정 종료 스탭 이행		
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
	}else if((fB_StopMode == 1)||(f_LevelSS == 0)){		//	정지, 착좌 off인 경우
		B_KeyBackUp_1.word = 0;							//	동작 Key값 clr
		M_SelClrStep_30 = 0x02;							//	세정 종료 스탭 이행
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
		F_OperFlag = 0;
		F_Remote_OperStop = 1;					//  시간에 의한 자동종료시 
	}else if(fB_AutoMode == 1){							//	자동키가 눌린 경우
		if(M_SelClrStep_30 == 0x01){					//	동작전 self cleanning이 완료된 경우
			B_KeyBackUp_1.word = 0;						//	동작 Key값 clr
			B_OperModeBefore = Z_FRONT;					//	강,약,전,후 조절을 위한 BackUp
			M_AutoOperMode = Z_FRONT;					//	자동 동작시 처리할 기능 저장
			M_SelClrStep_30 = 0x00;						//	세정 동작 step 초기화
			M_OPStep = Z_SC_MainOperStep40;				//	자동 동작 step으로 이동
		}
	}
}

/****************************************************************************
*	함수   개요 	:	0x40 자동 동작 처리
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep40(void)
{
	/*------------------------------------------------*/
	KeyScanService();									//	Key scan
		
	switch(M_SelClrStep_40){
		case 0x00:										//	0. 세정, 와이드 세정, 비데 동작
			S_SVBitOn;									//	Sol Valve On
			f_HeaterWater = ON;							//	온수 Heater On
			if(T_OperTime > 700){						//	남은 동작 시간 100초 이상
				Auto_NozzleControl();					// 	자동 동작중 Nozzle control
				Auto_FlowValveControl();				// 	자동 동작중 Flow valve control
			}else{										//	20초 경과된 경우
				F_MoveFlag = 1;							//	Move flag set
				M_SelClrStep_40 = 0x01;					//	다음 step
			}
			break;
			
		case 0x01:										//	1. Move 동작
			Auto_NozzleControl();						// 	자동 동작중 Nozzle control
			Auto_FlowValveControl();					// 	자동 동작중 Flow valve control
			
			if(T_OperTime < 500){						//	남은 동작 시간 80초 이상
				F_MassageFlag = 1;						//	Massage flag set
				M_SelClrStep_40 = 0x02;					//	다음 step
			}
			break;
			
		case 0x02:										//	2. Move, Massage
			Auto_NozzleControl();						// 	자동 동작중 Nozzle control
			Auto_FlowValveControl();					// 	자동 동작중 Flow valve control
			
			if(T_OperTime <= 0){						//	동작 시간 경과
				B_KeyBackUp_1.word = 0;					//	해당 모드 Key clr
				S_SVBitOff;								//	Sol Valve Off
				f_HeaterWater = OFF;					//	온수 Heater Off
				T_SolOffWait = ZT_SolOffWait;			//	Sol Off 대기 시간 설정
				M_SelClrStep_40 = 0x03;					//	다음 step
			}
			break;
			
		case 0x03:
			if(T_SolOffWait <= 0){						//	Sol Off 대기 시간이 완료되면
				M_SelClrStep_40 = 0x04;					//	다음 step
				F_OperFlag = 0;							//	Massage, Move 동작 flag set
			}
			break;
			
		case 0x04:
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				f_flag = 0x00;
				F_CompulsionStop = 0;
				M_SelClrStep_40 = 0x00; 				//	step 초기화
				return;

			}
			break;
			
		case 0x05:
			B_OperModeBefore = Z_DRY;					//	현재 상태 저장
			F_CompulsionStop = 1;
			if(DryArm_Set(Z_DAMax) == 1){				//	Dry Arm 위치 이동 완료
				T_OperTime = ZT_DryOperTime;			//	Dry 동작 시간 설정
				D_RxDryTempVal = 2;						//	어린이 건조 3단계 설정
#if(Dry_Mode == 0)	// 터보 only
				D_RxDryFanVal = 1;	//	Fan 회전수(0:Normal,1:Turbo) // 무조건 초기 소프트 스타트 
#endif
#if(Dry_Mode == 1)	// 
				D_RxDryFanVal = 0;	//	Fan 회전수(0:Normal,1:Turbo) // 무조건 초기 소프트 스타트 
#endif
				f_DryTurboOper = 1;
				M_SelClrStep_40 = 0x06;					//	Dry step Up
			}
			break;
						
		case 0x06:										//	5. 건조 동작(Dry Fan, Heater 동작)
			f_HeaterDry = ON;							//	Dry Heater On
			f_Dry_Oper = 1;
			DryFan_Oper(DT_DYFan[D_RxDryFanVal]);		//	Dry Fan 출력
					
			if(T_OperTime <= 0){						//	동작 시간 완료
				B_KeyBackUp_1.word = 0;					//	해당 모드 Key clr
				B_KeyBackUp_2.word = 0;					//	해당 모드 Key clr
				M_SelClrStep_40 = 0x07;					//	step Up
				F_CompulsionStop = 1;
			}
			break;
			
		case 0x07:										//	6. 자동 동작 종료
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				f_flag = 0x00;
				M_SelClrStep_40 = 0x00;
				F_CompulsionStop = 0;
				return;
			}
			break;
			
		default:
			f_HeaterWater = OFF;						//	온수 Heater Off
			S_SVBitOff;									//	Sol Valve Off
			T_OperTime = 0;								//	동작 시간 초기화
			f_HeaterWater = OFF;						//	온수 Heater OFF
			M_SelClrStep_40 = 0x00;						//	Step 초기화
			break;
	}
	
	if(fB_RearMode == 1){								//	세정 키가 눌린 경우
		if(M_AutoOperMode != Z_REAR){					//	현재 자동 세정 동작이 아닌 경우
			M_SelClrStep_40 = 0x07;						//	동작 종료
		}else{
			B_KeyBackUp_1.word = 0;						//	해당 모드 Key clr
		}
	}else if(fB_FrontMode == 1){						//	비데 키가 눌린 경우
		if(M_AutoOperMode != Z_FRONT){					//	현재 비데 동작이 아닌 경우
			M_SelClrStep_40 = 0x07;						//	동작 종료
		}else{
			B_KeyBackUp_1.word = 0;						//	해당 모드 Key clr
		}
	}else if(fB_DryMode == 1){							//	건조 키가 눌린 경우
		if(M_SelClrStep_40 < 0x05){						//	현재 건조 동작이 아닌 경우
			M_SelClrStep_40 = 0x07;						//	동작 종료
			F_OperFlag = 0;								//	Massage, Move 동작 flag set
		}else{
			B_KeyBackUp_1.word = 0;						//	해당 모드 Key clr
		}
	}else if((fB_KidsMode == 1)||(fB_WideRearMode == 1)){//	어린이 키, 와이드 세정키가 눌린 경우
		M_SelClrStep_40 = 0x07;							//	동작 종료
		F_OperFlag = 0;									//	Massage, Move 동작 flag set
	}else if(fB_AutoMode == 1){							//	자동키가 눌린 경우
		if(M_SelClrStep_40 != 0x04){					//	동작전 self cleanning이 완료된 경우	
			M_AutoOperMode = Z_REAR;					//	자동 동작시 처리할 기능 저장
			M_SelClrStep_40 = 0x07;						//	
			M_OPStep = Z_SC_MainOperStep40;				//	자동 동작 step으로 이동
		}
	}else if((fB_StopMode == 1)||(f_LevelSS == 0)){		//	정지 및 착좌 OFF인 경우
		B_KeyBackUp_1.word = 0;							//	해당 모드 Key clr
		F_OperFlag = 0;									//	Massage, Move 동작 flag set
		M_SelClrStep_40 = 0x07;							//	동작 종료
	}else{	}
}


/****************************************************************************
*	함수   개요 	:	0x50 어린이 동작 처리
*----------------------------------------------------------------------------
*	기	    능 	:	- 어린이 세정 동작 
					- 어린이 세정: 수압 1단, 노즐위치 5단, 무브 세정   (2분)
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep50(void)
{
	u8_t data = 0;
	/*------------------------------------------------*/
	KeyScanService();									// 	Key Data Scan
	
	switch(M_SelClrStep_50){
		case 0x00:										//	0. 초기화
			if(SelfCleanning_Before() == 1){			//	self cleanning 동작 완료
				D_OperTime = T_OperTime = ZT_KidsROperTime;			//	동작 시간 설정(60초)
				M_SelClrStep_50 = 0x01;					//	다음 step
			}
			break; 
			
		case 0x01:										//	1. 세정 동작
			S_SVBitOn;									//	Sol Valve On
			f_HeaterWater = ON;							//	온수 Heater On
			Massage_Move_Control(Z_KIDS, D_RxKidsFvVal, ZT_KidsROperTime);
														//	Nozzle 및 Flow Vavle 제어
			if(T_OperTime <= 0){						//	세정 동작 시간이 완료되었으면
				B_KeyBackUp_1.word = 0;					//	해당 모드 Key clr
				M_SelClrStep_50 = 0x02;					//	step up
				Move_Cnt = 0;							//	무브 카운트 클리어 
				F_OperFlag = 0;							//	Massage, Move 동작 flag set
				D_RxKidsFvVal_Backup = D_RxKidsFvVal = 0;							//  1단 수압
				D_RxKidsNzVal = 4;							//  5단 노즐
			}
			break;

		case 0x02:
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면		
				M_SelClrStep_50 = 0x00;					//	step 초기화
				return;
			}
			break;

		default:										//	상기 이외
			f_HeaterWater = OFF;						//	온수 Heater Off
			S_SVBitOff;									//	Sol Valve Off
			T_OperTime = 0;								//	동작 시간 초기화
			M_SelClrStep_50 = 0x00;						//	Step 초기화
			return;										//	밑에 source 미 처리
			break;
	}

	if((fB_WideRearMode == 1)||(fB_FrontMode == 1)||(fB_RearMode == 1)){
														// 	와이드 세정, 비데, 세정  키가 눌린 경우
		M_SelClrStep_50 = 0x02;							//	세정 종료 스탭 이행	
		M_BeforeSelfcln = 0x00;	
	}else if(fB_DryMode == 1){
		M_SelClrStep_50 = 0x02;							//	세정 종료 스탭 이행		
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
	}else if(fB_StopMode == 1){							//	정지인경우
		B_KeyBackUp_1.word = 0;							//	동작 Key값 clr
		M_SelClrStep_50 = 0x02;							//	세정 종료 스탭 이행
		M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
		F_OperFlag = 0;
	}else{	}
}


/****************************************************************************
*	함수   개요 	:	0x60 건조 상태 처리
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep60(void)
{
	u8_t data = 0;
	/*------------------------------------------------*/
	KeyScanService();									// Key Data Scan
	
	if((fB_RearMode == 1)||(fB_WideRearMode == 1)||(fB_FrontMode == 1)
		||(fB_AutoMode == 1)||(fB_KidsMode == 1)){
		T_OperTime = 0;									//	동작 시간 초기화
		M_SelClrStep_60 = 0x03;							//	동작 종료 Step 이행
	}

	if((f_LevelSS == 0)||(fB_StopMode == 1)){			//	착좌 센서 Off, Stop Key가 On
		B_KeyBackUp_1.word = 0;							//	동작이 끝나면 해당 모드 Key clr
		T_OperTime = 0;									//	동작 시간 초기화
		M_SelClrStep_60 = 0x03;							//	4. 동작 종료 Step 이행
		////B_OperModeBefore = 0;///////////
	}
	
	switch(M_SelClrStep_60){
		case 0x00:										//	0. 초기화
			f_HeaterDry = OFF;							//	Dry Heater Off
			DryFan_Oper(0);								//	Dry Fan Off
			M_SelClrStep_60 = 0x01;						//	step Up
			break;
			
		case 0x01:										//	1. Dry Arm 위치 이동
			if(DryArm_Set(Z_DAMax) == 1){				//	Dry Arm 위치 이동 완료
				T_OperTime = ZT_DryOperTime;			//	Dry 동작 시간 설정
				M_SelClrStep_60 = 0x02;					//	Dry step Up
#if(Dry_Mode == 0)	// 터보 only
				D_RxDryFanVal = 1;	//	Fan 회전수(0:Normal,1:Turbo) // 무조건 초기 소프트 스타트 
#endif
#if(Dry_Mode == 1)	// 
				D_RxDryFanVal = 0;	//	Fan 회전수(0:Normal,1:Turbo) // 무조건 초기 소프트 스타트 
#endif
				f_DryTurboOper = 1;
			}
			break;
			
		case 0x02:										//	2. Dry Fan, Heater 동작
			f_HeaterDry = ON;							//	Dry Heater On
			DryFan_Oper(DT_DYFan[D_RxDryFanVal]);		//	Dry Fan 출력
			f_Dry_Oper = 1;
			if(T_OperTime <= 0){						//	동작 시간 완료
				B_KeyBackUp_1.word = 0;					//	해당 모드 Key clr
				M_SelClrStep_60 = 0x03;					//	step Up
			}
			break;
			
		case 0x03:										//	3. 동작 종료
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				M_SelClrStep_60 = 0x00;					//	step 초기화
#if(Continue_Mode == 1)
				f_Cycle_End = 1;
#endif	
				B_OperModeBefore = 0x00;				//	사전 동작 buffer clr
			}
			break;
					
		default:										//	5. 상기 이외
			f_HeaterDry = OFF;							//	Dry Heater Off
			f_Dry_Oper = 0;
			DryFan_Oper(0);								//	Dry Fan Off
			M_SelClrStep_60 = 0x00;						//	Dry step 초기화
			M_OPStep = Z_SC_MainOperStep00;				//	대기 처리 이동
			break;
	}
}


/****************************************************************************
*	함수   개요 	:	0x80 Nozzle 자동 청소
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep80(void)
{
	/*------------------------------------------------*/
//#if 0
	KeyScanService();									// Key Data Scan
	
	if((f_LevelSS == 1)||(fB_StopMode == 1)||(fB_NMClearMode == 1)||(fB_NAClearMode == 1)){
														//	착좌 센서 On , Stop Key On, 수동 노즐 청소 ON, 자동 노즐 청소 Key ON
		if(M_SelClrStep_80 != 0x04){					//	self cleanning이 아니면
			fB_NAClearMode = 0;							//	자동 key값 clr하여 자동 노즐 청소 종료
			f_CnKeyMoto = 0;
			ToneStep = Z_Buzzer_Mode2;			//	Buzzer "장"음
		}else{											//	self cleanning중 자동 청소를 누르면 자동 노즐 청소 재실행
			if(fB_NMClearMode == 1){					//	수동 키가 눌린 경우
				if(f_CnKeyAuto == 1){					//	셀프 클리닝 도중 수동 청소 OFF
					f_CnKeyAuto = 0;
					fB_NMClearMode = 0;
				}else{									//	셀프 클리닝 도중 수동 청소 ON
					f_CnKeyAuto = 1;
					fB_NMClearMode = 1;
				}
			}else if(fB_NAClearMode == 1){				//	자동 키가 눌린 경우
				if(f_CnKeyMoto == 1){					//	셀프 클리닝 도중 자동 청소 OFF
					f_CnKeyMoto = 0;
					fB_NAClearMode = 0;
				}else{									//	셀프 클리닝 도중 자동 청소 ON
					f_CnKeyMoto = 1;
					fB_NAClearMode = 1;
				}
			}else{	}
		}
		
		M_SelClrStep_80 = 0x04;
	}
	
	switch(M_SelClrStep_80){
		case 0x00:										//	1. 초기화
			S_SVBitOff;									//	Sol Valve Off
			B_KeyBackUp_1.word = 0;						//	Key값 clr
			B_KeyBackUp_2.word = 0;						//	Key값 clr
			M_SelClrStep_80 = 0x01;						//	Step up
			B_OperModeBefore = 0x00;					//	사전 동작 buffer clr
			break;
			
		case 0x01:										//	2. Flow Valve 이동
			if(FlowValve_Set(ZC_Self , 2) == 1){			//	Flow Valve self cleaning으로 이동 완료되면
				T_OperTime = ZT_NzAutoOperTime;		//	Nozzle 자동 청소 동작시간 설정
				M_SelClrStep_80 = 0x02;				//	Step up	
			}
			break;
			
		case 0x02:										//	3-1. Nozzle 전진
			S_SVBitOn;									//	Sol Valve On
			if(Nozzle_Set(Z_NZMax-100 , 2) == 1){			//	Nozzle 전진
				M_SelClrStep_80 = 0x03;					//	Step up
			}
			break;
			
		case 0x03:										//	3-2. Nozzle 후진
			S_SVBitOn;									//	Sol Valve On
			if(Nozzle_Set(Z_NozzleHome , 2) == 1){			//	Nozzle 후진
				M_SelClrStep_80 = 0x02;					//	Step down
			}
			
			if(T_OperTime <= 0){						//	동작 시간 종료
				M_SelClrStep_80 = 0x04;					//	Step up
			}
			break;
		case 0x04:										//	4. self cleanning
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				M_SelClrStep_80 = 0x00;
				B_OperModeBefore = 0x00;				//	사전 동작 buffer clr
				if(fB_NMClearMode == 1){
					M_OPStep = Z_SC_MainOperStep90;		//	수동 노즐 청소로 이동
				}else if(fB_NAClearMode == 1){
					M_OPStep = Z_SC_MainOperStep80;		//	자동 노즐 청소로 이동
				}else{
					M_OPStep = Z_SC_MainOperStep00;		//	대기 상태로 이동
				}
				f_CnKeyall = 0;							//	
				B_KeyBackUp_1.word = 0;					//	Key값 clr
				B_KeyBackUp_2.word = 0;					//	Key값 clr
			}
			break;
		default:
			T_OperTime = 0;								//	동작 시간 초기화
			f_HeaterWater = OFF;						//	온수 Heater Off
			S_SVBitOff;									//	Sol Valve Off
			if(Nozzle_Set(RearLocation[0] , 2) == 1){
				f_flag1 = 1;
			}
			if(FlowValve_Set(ZC_Self , 2) == 1){
				f_flag2 = 1;
			}
			
			if((f_flag1)&&(f_flag2)){
				
				M_SelClrStep_80 = 0x00;
				M_OPStep = Z_SC_MainOperStep00;			//	대기 상태로 이동
				f_flag = 0;
			}
			break;
	}
}

/****************************************************************************
*	함수   개요 	:	0x90 Nozzle 수동 청소
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SC_MainOperStep90(void)
{
	/*------------------------------------------------*/
	KeyScanService();									// Key Data Scan
	
	if((f_LevelSS == 1)||(fB_StopMode == 1)||(fB_NMClearMode == 1)||(fB_NAClearMode == 1)){
														//	착좌 센서 On , Stop Key On, 자동 노즐 청소 Key On, 수동 노즐 청소 Key ON
		if(M_SelClrStep_90 != 0x03){					//	self cleanning이 아니면
			fB_NMClearMode = 0;                         //	수동 key값 clr하여 자동 노즐 청소 종료
			f_CnKeyMoto = 0;      
			ToneStep = Z_Buzzer_Mode2;					//	Buzzer "장"음
		}else{                                          //	self cleanning중 자동 청소를 누르면 자동 노즐 청소 재실행
#if(Nozzle_Clean_Mode == 0)
			if(fB_NAClearMode == 1){      				//	자동 키가 눌린 경우
				fB_NAClearMode = 1;
			}else{	}
#else
			if(fB_NMClearMode == 1){           			 //	수동 키가 눌린 경우
				if(f_CnKeyAuto == 1){                   //	셀프 클리닝 도중 수동 청소 OFF
					f_CnKeyAuto = 0;                    
					fB_NMClearMode = 0;                 
				}else{                                  //	셀프 클리닝 도중 수동 청소 ON
					f_CnKeyAuto = 1;                    
					fB_NMClearMode = 1;                 
				}                                       
			}else if(fB_NAClearMode == 1){      		//	자동 키가 눌린 경우
				fB_NAClearMode = 1;
			}else{	}
#endif
		}
		B_KeyBackUp_1.word = 0;							//	동작이 끝나면 해당 모드 Key clr
		B_KeyBackUp_2.word = 0;							//	동작이 끝나면 해당 모드 Key clr
		M_SelClrStep_90 = 0x03;							//	Step up
	}
	

	switch(M_SelClrStep_90){
		case 0x00:										//	1. 초기화
			f_HeaterWater = OFF;						//	온수 heater 동작 flag off
			S_SVBitOff;									//	Sol Valve Off
			B_KeyBackUp_1.word = 0;						//	동작이 끝나면 해당 모드 Key clr
			B_KeyBackUp_2.word = 0;						//	동작이 끝나면 해당 모드 Key clr
			M_SelClrStep_90 = 0x01;						//	Step up
			break;
			
		case 0x01:
#if(Nozzle_Clean_Mode == 0)
			if(Nozzle_Set(Z_NZMax , 2) == 1){			//	2. Nozzle 전진
				M_SelClrStep_90 = 0x02;					//	Step up
			}
			break;
#else  
			if(Nozzle_Set(Z_NZMax , 2) == 1){				//	2. Nozzle 전진
				T_OperTime = ZT_NzManuOperTime;			//	Nozzle 수동 청소 동작시간 설정
				M_SelClrStep_90 = 0x02;					//	Step up
			}
#endif
			break;
			
		case 0x02:
#if(Nozzle_Clean_Mode == 0)
			break;
#else
			if(T_OperTime <= 0){						//	3. 동작
				M_SelClrStep_90 = 0x03;					//	Step up
			}
			break;
#endif
			
		case 0x03:										//	4. self cleanning
			if(AfterSelfCln() == 1){					//	Self cleaning 완료되면
				M_SelClrStep_90 = 0x00;
				if(fB_NAClearMode == 1){
					M_OPStep = Z_SC_MainOperStep80;		//	자동 노즐 청소로 이동
				}else if(fB_NMClearMode == 1){
					M_OPStep = Z_SC_MainOperStep90;		//	수동 노즐 청소로 재 실행
				}else{
					M_OPStep = Z_SC_MainOperStep00;		//	대기 상태로 이동
				}
				f_CnKeyall = 0;							//	
				B_KeyBackUp_1.word = 0;					//	동작이 끝나면 해당 모드 Key clr
				B_KeyBackUp_2.word = 0;					//	동작이 끝나면 해당 모드 Key clr
			}
			break;
		default:
			if(Nozzle_Set(RearLocation[0] , 2) == 1){		//	Nozzle 원점
				M_SelClrStep_90 = 0x00;
				M_OPStep = Z_SC_MainOperStep00;			//	대기 상태로 이동
			}
			break;
	}
}

/****************************************************************************
*	함수   개요 	:	Massage, Move 제어
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t Massage_Move_Control(u8_t Mode, u8_t Nozzle, u16_t Timer)
{	
	u8_t ret = 0;
	/*------------------------------------------------*/
	if(F_MoveFlag){										//	Nozzle Move 신호를 받은 경우
		NZMoveFun(Mode);								//	Move
	}else{												//	일반 동작 신호를 받은 경우
		if(Mode == Z_REAR){								//	세정
			Nozzle_Set(RearLocation[D_RxRearNzVal+1] , 2);	//	동작 도중 Nozzle 위치 변경시 바로 변경
		}else if(Mode == Z_KIDS){						//	어린이
			Nozzle_Set(RearLocation[D_RxKidsNzVal+1] , 2);	//	동작 도중 Nozzle 위치 변경시 바로 변경
		}else if(Mode == Z_WIDEREAR){					//	와이드 세정
			Nozzle_Set(WidRearLocation[D_RxWideRearNzVal+1] , 2);//	동작 도중 Nozzle 위치 변경시 바로 변경
		}else if(Mode == Z_FRONT){						//	비데
			Nozzle_Set(FrontLocation[D_RxFrontNzVal+1] , 2);//	동작 도중 Nozzle 위치 변경시 바로 변경
		}else{	}
	}
	
	if(F_MassageFlag){									//	Massage 신호를 받은 경우
		MassageFun(Mode);								//	Massage
	}else{												//	일반 동작 신호를 받은 경우
		if((T_OperTime < (Timer-10))&&(T_FvMoveTimer <= 0)){	//	Soft 세정중 수압 세기 변경한 경우 or 동작 시작 후 2초가 경과된 경우
			if(Mode == Z_REAR){							//	세정
				if(FlowValve_Set(DT_FVRLocation[BD_RxRearFvVal+1] , 2) == 1){
					if(D_RxRearFvVal > BD_RxRearFvVal){
						BD_RxRearFvVal++;
						T_FvMoveTimer = 70;
						FVCCW_Flag = 0;
						FVCW_Flag = 1;		
					}else if(D_RxRearFvVal < BD_RxRearFvVal){
						BD_RxRearFvVal--;
						T_FvMoveTimer = 70;
						FVCW_Flag = 0;
						FVCCW_Flag = 1;
					}
				}
			}else if(Mode == Z_KIDS){						//	어린이
				if(FlowValve_Set(DT_FVRLocation[BD_RxKidsFvVal+1] , 2) == 1){
					if(D_RxKidsFvVal > BD_RxKidsFvVal){
						BD_RxKidsFvVal++;
						T_FvMoveTimer = 70;
						FVCCW_Flag = 0;
						FVCW_Flag = 1;	
					}else if(D_RxKidsFvVal < BD_RxKidsFvVal){
						BD_RxKidsFvVal--;
						T_FvMoveTimer = 70;
						FVCW_Flag = 0;
						FVCCW_Flag = 1;
					}
				}
			}else if(Mode == Z_WIDEREAR){				//	와이드 세정
				if(FlowValve_Set(DT_FVWLocation[BD_RxWideRearFvVal+1] , 2) == 1){
					if(D_RxWideRearFvVal > BD_RxWideRearFvVal){
						BD_RxWideRearFvVal++;
						T_FvMoveTimer = 70;
						FVCCW_Flag = 0;
						FVCW_Flag = 1;
					}else if(D_RxWideRearFvVal < BD_RxWideRearFvVal){
						BD_RxWideRearFvVal--;
						T_FvMoveTimer = 70;
						FVCW_Flag = 0;
						FVCCW_Flag = 1;
					}
				}
			}else if(Mode == Z_FRONT){					//	비데
				if(FlowValve_Set(DT_FVFLocation[BD_RxFrontFvVal+1] , 2) == 1){
					if(D_RxFrontFvVal > BD_RxFrontFvVal){
						BD_RxFrontFvVal++;
						T_FvMoveTimer = 70;
						FVCCW_Flag = 0;
						FVCW_Flag = 1;
					}else if(D_RxFrontFvVal < BD_RxFrontFvVal){
						BD_RxFrontFvVal--;
						T_FvMoveTimer = 70;
						FVCW_Flag = 0;
						FVCCW_Flag = 1;
					}
				}
			}else{}
		}
	}
	
	return(ret);
}