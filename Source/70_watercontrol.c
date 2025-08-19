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
#define		WATERCONTROL_C
#include	"header.h"


/****************************************************************************
*	함수   개요 	:	water control 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	온수 제어 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void WaterInit(void)
{
	/************************************************/
	switch (M_Program){								//	switch(프로그램 모드)
		case 0x00:								//	[0x00:초기화 설정]
			S_FlowMeterOut = 0;						//	Flow meter output pin Low(Flow meter Power ON)
			break;
		case 0x11:								//	[0x11:검사]
			break;
		case 0x22:								//	[0x22:MAIN]
			S_FlowMeterOut = 0;						//	Flow meter output pin Low(Flow meter Power ON)
			break;
		default:								//	상기 이외 then
			break;
	}
}

/****************************************************************************
*	함수   개요 	:	Flow Meter 측정 및 계산
*----------------------------------------------------------------------------
*	기	    능 	:	100ms 씩 4회 측정 하여 평균 계산한 값을 최종 Pulse data로 사용함
			-	1ms timer에서 호출
					
		평균화를 통하여 Noise 제거를 하고, 안정된 Data를 취득 하기 위함
					
		최소 500ms 다시 계산
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void FlowMeter_Check(void)								//	1ms 타이머에서 호출
{
	u8_t data = 0;
	/*------------------------------------------------*/
	//S_FlowMeterOut = 0;								//	Flow meter output pin Low(Flow meter Power ON)

	C_FmEdge.Bit.b1 = C_FmEdge.Bit.b0;						//	Flow meter 이전 상태 저장
	C_FmEdge.Bit.b0 = S_FlowMeterIn;						//	Flow meter input pin 저장
	
	if(C_FmEdge.Bit.b1 != C_FmEdge.Bit.b0){						//	Flow meter가 이전 상태와 다른 경우
		BC_FmPulse++;
	}

	if(T_FmCheckTimer <= 0){							//	timer 경과한 경우(250ms 가 경과된 경우)
		DC_FmPulse = BC_FmPulse;						//	확정 Data에 저장
		BC_FmPulse = 0;								//	버퍼 초기화
		T_FmCheckTimer = ZT_FmCheckTimer;					//	Timer set(500ms set)
	}

	if(DC_FmPulse >= 109){								//	109Pulse 이상인 경우
		DC_FmPulse = 109;							//	109pulse set
	}

}

/****************************************************************************
*	함수   개요 	:	온수 Heater 동작 천이(순간 온수 Heater)
*----------------------------------------------------------------------------
*	기	    능 	:	온수 제어
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void WaterHeaterControl(void)
{
	/*------------------------------------------------*/
	
	if(S_SVSTATUS == 1){								//	sol valve On인 경우
		S_FlowMeterOut = 0;								//	Flow meter output pin Low(Flow meter Power ON)
		if(f_HeaterWater == ON){
			WaterTempControl();
		}
		
		if(DC_FmPulse > ZDC_FmPulse){						//	수류가 검지된 경우
			F_WtNotChecking = 0;						//	수류 미검지 flag clr
			T_WtCheckTime = ZT_WtCheckTime;					//	수류 미검지 타이머 set
			if(F_WtNotCheckStatus){
				S_SVBitOff;					//	Sol Valve Off
				F_WtNotCheckStatus = 0;
				ToneStep = Z_Buzzer_Mode2;				//	Buzzer "장" 음
			}
		}else{									//	수류가 미 검지된 경우
			if(T_WtCheckTime_3min > 0){
				if(T_WtCheckTime <= 0){						//	수류 미검지 타이머 경과된 경우
					F_WtNotChecking = 1;					//	수류 미검지 flag set
					F_WtNotCheckStatus = 1;
					if(M_OPStep > Z_SC_MainOperStep00){			//	[정지] 상태가 아니고,
						f_StopKey = 1;					//	정지 flag set
						
						if(F_Stop == 0){
							ToneStep = Z_Buzzer_Mode2;		//	Buzzer "장"음
							F_Stop = 1;
						}
						
						B_OperModeBefore = 0x00;			//	사전 동작 buffer clr
						D_RxSeatTempSetVal = (D_RFRxBuff[1]&0x0C)>>2;
						D_RxWtTemSetVal = (D_RFRxBuff[1]&0x03);
					}
				}
			}else{
				F_WtNotChecking = 1;					//	수류 미검지 flag set
				S_SVBitOff;							//	Sol Valve Off
			}
		}
	}else{
		S_FlowMeterOut = 1;							//	Flow meter output pin High(Flow meter Power OFF)
		WaterHeaterOut = 0;
		D_WaterHeaterOut = 0;
		WaterHeaterCount = 0;
		D_WaterHeaterOnTime = 0;
		WtValuebuf = 0;
		PIDControl_OFF();
		T_WtCheckTime = ZT_WtCheckTime;						//	수류 미검지 타이머 set
		T_WtCheckTime_3min = ZT_WtCheckTime_3min;	//	수류 미검지 타이머 set
	}
}

/****************************************************************************
*	함수   개요 	:	PID 온수 히터 제어 
*----------------------------------------------------------------------------
*	기	    능 	:	온수 제어

// 가열량  = ((타겟온도 - 입수온도) * 유량 * 초당가열율) * 입력전압 변화율      
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void WaterTempControl(void)
{
	u16_t WtValue = 0;
	/*------------------------------------------------*/
	//if(((D_ErrorCode >= 0x30)&&(D_ErrorCode <= 0x42))				//	온수 온도 센서(입수, 출수)가 단선,단락, 과승 Error인 경우
	if((D_AdcAve[2] >= 1000)||((D_WaterOutTemp >= 450)&&(D_WaterOutTemp < 600))||(D_AdcAve[2] <= 50)
		||(D_AdcAve[1] >= 1000)||((D_WaterInTemp >= 450)&&(D_WaterInTemp < 600))||(D_AdcAve[1] <= 50)
		||(D_ErrorCode == 0x60)){						//	수류 미검지인 경우
		f_HeaterWater = OFF;							//		Heater Off 신호
		return;									//		return;
	}

	if(f_Power_On){
//********************************AC VOLTAGE RATE*********************************************//
/*
		VoltRate = (float)D_AC_Voltage;							// 
		if(VoltRate != VoltRateBack){
			VoltRateBack = VoltRate;
			AC_VoltRate = (float)(VoltRate / 1000);				//	공식 대입을 위하여 float 변환 
		}
*/
		AC_VoltRate = 1;
//********************************************************************************************//
		D_WtSetTemp = DT_WtSetTemp[D_RxWtTemSetVal];				//	온수 설정 온도
//********************************FLOW RATE**************************************************//

		WtValue = DT_WtParametor[DC_FmPulse];	
		WtValuebuf = WtValue;
		D_WtFlow = (WtValue/60);						//	초당 유입되는 입수 유량(mL)
		
//********************************************************************************************//								
		//if(F_SelfCleaning_END == 1){
			if(D_WtSetTemp > D_WaterInTemp) {					// 입수온도 보다 타겟 온도가 높으면 
				/*if(HeatRate != HeatRateBack){
					HeatRateBack = HeatRate;
					// 가열량  = ((타겟온도 - 입수온도) * 유량 * 초당가열율) * 입력전압 변화율                                                                              
					WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HeatRate)*(AC_VoltRate);
				}*/
				//else{
				
					WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
	
					if(D_WtSetTempBack != D_WtSetTemp){
						if((D_WtSetTemp > D_WtSetTempBack) && (F_SelfCleaning_END==1)){
							f_PID_Off = ON;
							if((D_WtSetTemp > D_WaterOutTemp)&& !f_Speed){
								WHPOut=100;
								T_WPHTimer = ((((TankCapacity)/HTCPSec)*10)*(D_WtSetTemp - D_WaterOutTemp) * 0.100)*(AC_VoltRate);	// 
								f_Speed=ON;
								T_NoHeatLimet = 100;
							}
						}else{
							WHPOut=0;
						}	
						D_WtSetTempBack = D_WtSetTemp;	
					}
					
					if(WaterHeaterOut){
						if(D_WaterOutTemp > D_WtSetTemp){
							WHOOutTemp=(((D_WaterOutTemp - D_WtSetTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate)*0.7);
							if(D_WaterOutTemp > (D_WtSetTemp)){
								if(WaterHeaterOut > WHOOutTemp){
									WaterHeaterOut = WaterHeaterOut - (WHOOutTemp);
								}else{
									WaterHeaterOut = 0;
								}
							}
						}else if(D_WaterOutTemp < D_WtSetTemp){						
							if(!f_Speed ){
								if(D_WaterOutTemp < (D_WtSetTemp-30)){
									if(DC_FmPulse > 32) {
										WHPOut=100;
										T_WPHTimer=((((TankCapacity)/HTCPSec)*10)*(D_WtSetTemp - D_WaterOutTemp)*0.080)*(AC_VoltRate);//* 0.08
										f_Speed=ON;
										T_NoHeatLimet = 100;//
									}else{
										WHPOut=0;
									}
								}else{////
									
									if (D_WaterOutTemp > (D_WtSetTemp-10)){
										WaterHeaterOut = WaterHeaterOut+(( (D_WtSetTemp-D_WaterOutTemp  )*D_WtFlow*HEATRATE)*(AC_VoltRate)*0.65);
									}else if (D_WaterOutTemp > (D_WtSetTemp-20)){
										WaterHeaterOut = WaterHeaterOut+(( (D_WtSetTemp-D_WaterOutTemp  )*D_WtFlow*HEATRATE)*(AC_VoltRate)*0.75);
									}else{
										WaterHeaterOut = WaterHeaterOut+(( (D_WtSetTemp-D_WaterOutTemp  )*D_WtFlow*HEATRATE)*(AC_VoltRate)*0.90);
									}
								}
							}
						}
					}
					if(M_FVBusy && (DT_FVRLocation[1] < C_FVPosition)){
						if(FVCW_Flag && !FVCCW_Flag){
							WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
						}
						if(FVCCW_Flag){
							if(!FVCW_Flag){ 
								WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
							}
						}
					}else if(M_FVBusy && (DT_FVFLocation[1] > C_FVPosition)){
						if(FVCW_Flag && !FVCCW_Flag){
							WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
						}
						if(FVCCW_Flag){
							if(!FVCW_Flag){ 
								WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
							}
						}
					}else if(M_FVBusy && (DT_FVWLocation[1] < C_FVPosition)){
						if(FVCW_Flag && !FVCCW_Flag){
							WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
						}
						if(FVCCW_Flag){
							if(!FVCW_Flag){ 
								WaterHeaterOut=((D_WtSetTemp-D_WaterInTemp) * D_WtFlow * HEATRATE)*(AC_VoltRate);
							}
						}
					}else{}	
				//}*/

				if(f_PID_Off == 0){
				if((D_WaterInTemp >= 0) && (D_WaterInTemp < 300)){
					if(D_WaterOutTemp < (D_WtSetTemp)){
						WaterHeaterOut = WaterHeaterOut;
//******************************************* PI 제어 온도 보정 구간 ****************************************************//
						if(T_WtDeltaT <= 0){									
							Error = (D_WtSetTemp - D_WaterOutTemp);			// 목표출수 온도 - 현재 출수 온도 값  = 에러 (잔류 편차 )

							if((D_WaterInTemp >= 0) && (D_WaterInTemp < 135)){
								if(D_WaterOutTemp < (D_WtSetTemp-30)){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Kp_Term =  0.30 * Error;		// P GAIN * 에러 = Kp_Term 0.6
									     }else if(D_RxRearFvVal == 3){
									      	Kp_Term =  0.30 * Error;			// P GAIN * 에러 = Kp_Term 0.4
									     }else if(D_RxRearFvVal == 2){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.3
									     }else if(D_RxRearFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.2
									     }else if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.15
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Kp_Term =  0.30 * Error;		// P GAIN * 에러 = Kp_Term 0.06
									     }else if(D_RxFrontFvVal == 3){
									      	Kp_Term =  0.30 * Error;			// P GAIN * 에러 = Kp_Term 0.07
									     }else if(D_RxFrontFvVal == 2){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.08
									     }else if(D_RxFrontFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.09
									     }else if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.10
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Kp_Term =  0.30 * Error;		// P GAIN * 에러 = Kp_Term 0.06
									     }else if(D_RxWideRearFvVal == 3){
									      	Kp_Term =  0.30 * Error;			// P GAIN * 에러 = Kp_Term 0.07
									     }else if(D_RxWideRearFvVal == 2){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.08
									     }else if(D_RxWideRearFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.09
									     }else if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.10
									     }else{}
									}
									
								}else{
									PIDControl_OFF();
								}
							}
							else if((D_WaterInTemp >= 135) && (D_WaterInTemp < 200)){
								if(D_WaterOutTemp < (D_WtSetTemp-30)){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Kp_Term =  0.30 * Error;		// P GAIN * 에러 = Kp_Term 0.29
									     }else if(D_RxRearFvVal == 3){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.24
									     }else if(D_RxRearFvVal == 2){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.19
									     }else if(D_RxRearFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.14
									     }else if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.05
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Kp_Term =  0.30 * Error;		// P GAIN * 에러 = Kp_Term 0.06
									     }else if(D_RxFrontFvVal == 3){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.07
									     }else if(D_RxFrontFvVal == 2){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.08
									     }else if(D_RxFrontFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.09
									     }else if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.10
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Kp_Term =  0.30 * Error;		// P GAIN * 에러 = Kp_Term 0.06
									     }else if(D_RxWideRearFvVal == 3){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.07
									     }else if(D_RxWideRearFvVal == 2){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.08
									     }else if(D_RxWideRearFvVal == 1){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.09
									     }else if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.20 * Error;			// P GAIN * 에러 = Kp_Term 0.10
									     }else{}
									}
									
								}else{
									PIDControl_OFF();
								}
							}
							else if((D_WaterInTemp >= 200) && (D_WaterInTemp < 300)){
								if(D_WaterOutTemp < (D_WtSetTemp-30)){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Kp_Term =  0.15 * Error;		// P GAIN * 에러 = Kp_Term 0.35
									     }else if(D_RxRearFvVal == 3){
									      	Kp_Term =  0.15 * Error;			// P GAIN * 에러 = Kp_Term 0.30
									     }else if(D_RxRearFvVal == 2){
									      	Kp_Term =  0.15 * Error;			// P GAIN * 에러 = Kp_Term 0.25
									     }else if(D_RxRearFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.20
									     }else if(D_RxRearFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.15
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Kp_Term =  0.15 * Error;		// P GAIN * 에러 = Kp_Term 0.06
									     }else if(D_RxFrontFvVal == 3){
									      	Kp_Term =  0.15 * Error;			// P GAIN * 에러 = Kp_Term 0.07
									     }else if(D_RxFrontFvVal == 2){
									      	Kp_Term =  0.15 * Error;			// P GAIN * 에러 = Kp_Term 0.08
									     }else if(D_RxFrontFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.09
									     }else if(D_RxFrontFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.10
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Kp_Term =  0.15 * Error;		// P GAIN * 에러 = Kp_Term 0.06
									     }else if(D_RxWideRearFvVal == 3){
									      	Kp_Term =  0.15 * Error;			// P GAIN * 에러 = Kp_Term 0.07
									     }else if(D_RxWideRearFvVal == 2){
									      	Kp_Term =  0.15 * Error;			// P GAIN * 에러 = Kp_Term 0.08
									     }else if(D_RxWideRearFvVal == 1){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.09
									     }else if(D_RxWideRearFvVal == 0){
									      	Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.10
									     }else{}
									}
									
								}else{
									PIDControl_OFF();
								}
							}else{}

							if(Kp_Term >= 100){					//P anti windup
								Kp_Term = 100;
							}
							if(Kp_Term <= 0){					//P anti windup
								Kp_Term = 0;
							}
							
							I_Error += Error * Dt;            			//dt 0.01
							if(I_Error >= 10){					// Integral anti windup
								I_Error = 10;
							}
							
							if(I_Error <= 0){					// Integral anti windup
								I_Error = 0;
							}

							if((D_WaterInTemp >= 0) && (D_WaterInTemp < 135)){
								if(D_WaterOutTemp < (D_WtSetTemp-30)){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Ki_Term =  0.050 * I_Error;		// 0.029 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 3){
									      	Ki_Term =  0.040 * I_Error;			// 0.024 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Ki_Term =  0.030 * I_Error;			// 0.019 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// 0.014 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Ki_Term =  0.020 * I_Error;			// 0.005 * I에러 = Ki_Term 
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Ki_Term =  0.050 * I_Error;		// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Ki_Term =  0.040 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Ki_Term =  0.030 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Ki_Term =  0.050 * I_Error;		// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Ki_Term =  0.040 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Ki_Term =  0.030 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}								
								}else{
									PIDControl_OFF();
								}
							}
							else if((D_WaterInTemp >= 135) && (D_WaterInTemp < 200)){
								if(D_WaterOutTemp < (D_WtSetTemp-30)){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Ki_Term =  0.030 * I_Error;		// 0.029 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 3){
									      	Ki_Term =  0.020 * I_Error;			// 0.024 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Ki_Term =  0.020 * I_Error;			// 0.019 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// 0.014 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Ki_Term =  0.020 * I_Error;			// 0.005 * I에러 = Ki_Term 
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Ki_Term =  0.030 * I_Error;		// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Ki_Term =  0.030 * I_Error;		// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}								
								}else{
									PIDControl_OFF();
								}
							}
							else if((D_WaterInTemp >= 200) && (D_WaterInTemp < 300)){
								if(D_WaterOutTemp < (D_WtSetTemp-30)){
									if(fB_RearMode == 1){
										if(D_RxRearFvVal == 4){
								  			Ki_Term =  0.020 * I_Error;		// 0.029 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 3){
									      	Ki_Term =  0.020 * I_Error;			// 0.024 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 2){
									      	Ki_Term =  0.020 * I_Error;			// 0.019 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// 0.014 * I에러 = Ki_Term 
									     }else if(D_RxRearFvVal == 0){
									      	Ki_Term =  0.010 * I_Error;			// 0.005 * I에러 = Ki_Term 
									     }else{}
									}else if(fB_FrontMode == 1){
										if(D_RxFrontFvVal == 4){
								  			Ki_Term =  0.020 * I_Error;		// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 3){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 2){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxFrontFvVal == 0){
									      	Ki_Term =  0.015 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}else if(fB_WideRearMode == 1){
										if(D_RxWideRearFvVal == 4){
								  			Ki_Term =  0.020 * I_Error;		// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 3){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 2){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 1){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else if(D_RxWideRearFvVal == 0){
									      	Ki_Term =  0.020 * I_Error;			// I GAIN * I에러 = Ki_Term 
									     }else{}
									}								
								}else{
									PIDControl_OFF();
								}
							}else{
								//Ki_Term =  0.01 * I_Error;					// P GAIN * 에러 = Kp_Term
							}
								
							PIDHeaterOut = Kp_Term + Ki_Term;					//최종 PI출력 	
							T_WtDeltaT = ZT_WtDeltaT;						//delta t 초기화 
						}
//******************************************* PI 제어 온도 보정 구간 ****************************************************//

					}else{
						PIDControl_OFF();
						WaterHeaterOut = WaterHeaterOut;
					}
					
				}else{
					if(D_WaterOutTemp < (D_WtSetTemp)){
						WaterHeaterOut = WaterHeaterOut;
						if(T_WtDeltaT <= 0){									
							Error = (D_WtSetTemp - D_WaterOutTemp);			// 목표출수 온도 - 현재 출수 온도 값  = 에러 (잔류 편차 )
							if(D_WaterOutTemp < (D_WtSetTemp-30)){
								Kp_Term =  0.10 * Error;			// P GAIN * 에러 = Kp_Term 0.10
							}else{
								PIDControl_OFF();
							}
							if(Kp_Term >= 100){					//P anti windup
								Kp_Term = 100;
							}
							if(Kp_Term <= 0){					//P anti windup
								Kp_Term = 0;
							}
							
							I_Error += Error * Dt;            			//dt 0.01
							if(I_Error >= 10){					// Integral anti windup
								I_Error = 10;
							}
							
							if(I_Error <= 0){					// Integral anti windup
								I_Error = 0;
							}
							if(D_WaterOutTemp < (D_WtSetTemp-30)){
									Ki_Term =  0.010 * I_Error;
							}else{
								PIDControl_OFF();
							}
							PIDHeaterOut = Kp_Term + Ki_Term;			//최종 PI출력 	
							T_WtDeltaT = ZT_WtDeltaT;				//deta t reset
						}
					}else{
						PIDControl_OFF();
					}
				}
			}//pidoff
			else{
				if(D_WaterOutTemp < (D_WtSetTemp-40)){
						WaterHeaterOut = WaterHeaterOut;
						if(T_WtDeltaT <= 0){									
							Error = (D_WtSetTemp - D_WaterOutTemp);			// 목표출수 온도 - 현재 출수 온도 값  = 에러 (잔류 편차 )
							if(D_WaterOutTemp < (D_WtSetTemp-40)){
								Kp_Term =  0.50 * Error;			// P GAIN * 에러 = Kp_Term 0.10
							}else{
								PIDControl_OFF();
							}
							if(Kp_Term >= 30){					//P anti windup
								Kp_Term = 30;
							}
							if(Kp_Term <= 0){					//P anti windup
								Kp_Term = 0;
							}
							
							I_Error += Error * Dt_Self;           			 //dt 0.01
							if(I_Error >= 10){					// Integral anti windup
								I_Error = 10;
							}
							
							if(I_Error <= 0){					// Integral anti windup
								I_Error = 0;
							}
							if(D_WaterOutTemp < (D_WtSetTemp-40)){
									Ki_Term =  0.10 * I_Error;
							}else{
								PIDControl_OFF();
							}
							PIDHeaterOut = Kp_Term + Ki_Term;			//최종 PI출력 	
							T_WtDeltaT_Self = ZT_WtDeltaT_Self;			//deta t reset
						}
					}else{
						PIDControl_OFF();
					}
				}
			}else{
				WaterHeaterOut = 0;
				PIDControl_OFF();
			}
	////}

		if(T_WPHTimer <= 0){
			WHPOut=0;
			if(No__WPHTimer >= T_NoHeatLimet){
				if(f_Speed){
					f_Speed=OFF;
				}
			}
		}
		
	//-------------------------------------------------------------------------------------------------------------------------------
		if(D_WaterOutTemp > D_WtSetTemp){
			WHPOut=0;
		}																						//
	//-------------------------------------------------------------------------------------------------------------------------------
		if(D_RxWtTemSetVal != 0){
			D_WaterHeaterOut = WaterHeaterOut + WHPOut + PIDHeaterOut;
		}else{ D_WaterHeaterOut = WaterHeaterOut + WHPOut + PIDHeaterOut;}
		if(D_WaterHeaterOut >= 100) {											//
			D_WaterHeaterOut = 100;											//
		}else if(D_WaterHeaterOut <= 0){
			D_WaterHeaterOut = 0;
		}
	//-------------------------------------------------------------------------------------------------------------------------------
		}else {														// 단수이거나 센서에러이면
		PIDControl_OFF();
		WHPOut = 0;
		WaterHeaterOut = 0;
		D_WaterHeaterOut = 0;												//
	}															//
	D_WaterHeaterOnTime = D_WaterHeaterOut;

}

/****************************************************************************
*	함수   개요 	:	PID OFF
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/

void PIDControl_OFF(void)
{
	Error = 0;
	Kp_Term = 0;
	I_Error = 0;
	Ki_Term = 0;
	PIDHeaterOut = 0;
}

