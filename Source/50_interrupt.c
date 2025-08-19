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

#pragma	interrupt	INTP0		ZeroCrossInt

/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		INTERRUPT_C
#include	"header.h"

/****************************************************************************
*	함수   개요 	:	InterruptInit 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	InterruptInit 제어 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void InterruptInit(void)
{
	/*------------------------------------------------*/
	switch (M_Program){									//	switch(프로그램 모드)
		case 0x00:										//	[0x00:초기화 설정]
			/* zero cross register 설정 */
			PMK0 = 0U;									//	enable INTP0 operation
			PIF0 = 0U;									//	Clear INTP0 interrupt flag
			
			EGP0.0 = 1;									//	EX_INT0 : rising edge
			EGN0.0 = 0;
			
			PPR10 = 0U;									// 	Specifi Level 0(high Priority level) 인터럽트 우선 순위 가장 높음
			PPR00 = 0U;
			
			TPS0 = 0x0005U;								//	timer clock select register 0 set
			F_ZeroCrossErr = OFF;
			T_ZC_Chk_Min = 255;
			T_ZC_Chk_Max = 255;
			break;
		case 0x11:										//	[0x11:검사]
			break;
		case 0x22:										//	[0x22:MAIN]
			T_ZC_Chk_Min = 255;
			T_ZC_Chk_Max = 255;
			break;
		default:										//	상기 이외 then
			break;
	}
}

/****************************************************************************
*	함수   개요 	:	Zero Cross Int
*----------------------------------------------------------------------------
*	기	    능 	:	Zero Cross 인터럽트
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
__interrupt	void ZeroCrossInt(void)
{
	f_Zerocross = 1;
	Power_Cnt = 0;

	/*------------------------------------------------*/	
			T_PowerReset = ZT_PowerReset;						//	Power Reset Timer 설정
																//	2초 동안 ZeroCrossing 안걸리면 MCU Reset 시킴
			if((T_ZC_Chk_Max <= 0)&&(T_ZC_Chk_Min > 0)){		//	전원 주파수 40~80Hz 인경우 정상
				if(C_ZeroErrorCounter != 0){
					C_ZeroErrorCounter--;
				}
			}else{												//	상기 이외 Zerocross Error
				if(C_ZeroErrorCounter != 250){
					C_ZeroErrorCounter++;
				}
			}
			
			T_ZC_Chk_Min = ZC_ZeroMin;							//	최대 주파수 Timer Set
			T_ZC_Chk_Max = ZC_ZeroMax;							//	최소 주파수 Timer Set
			
	/*-------------------------------------------------*/
	
		if(f_HeaterWater == ON){
			WaterHeaterCount += D_WaterHeaterOnTime;
			if(WaterHeaterCount >= PWM_DUTY){				// 	100
				S_WaterTracON;								//	트라이악 On
				WaterHeaterCount -= PWM_DUTY;
			}
			else{
				S_WaterTracOFF;								//	트라이악 Off
			}
		}
		else{
			S_WaterTracOFF;									//	트라이악 Off
			WaterHeaterOut = 0;
			D_WaterHeaterOut = 0;	
			WHPOut = 0;
			WaterHeaterCount = 0;
			D_WaterHeaterOnTime = 0;
			Error = 0;
			Kp_Term = 0;
			I_Error = 0;
			Ki_Term = 0;
			PIDHeaterOut = 0;
		}
	
		/*-------------------------------------------------*/
		/*-------------------------------------------------*/
		if(C_SeatTracTotal<=0){								//	변좌 Heater Counter
			C_SeatTracTotal = 100;							//	트라이악 On
			F_SeatPwmSet = 1;
		}
		C_SeatTracTotal--;
		
		if((f_HeaterSeat == ON)								//	변좌 Heater 동작 신호인 ON
			&&(C_SeatTracTotal < C_SHPwm)){					//	&변좌 Heater ON 시간인 경우
			S_SeatTracON;									//	변좌 heater ON
		}else{												//	변좌 Heater 동작 신호 OFF인 경우
			S_SeatTracOFF;									//	변좌 heater OFF
		}
		/*-------------------------------------------------*/
		/*-------------------------------------------------*/

		if(C_DryTracTotal<=0){								//	Dry Heater Counter
			C_DryTracTotal = 30;							//	
		}
		C_DryTracTotal--;
		
		if(f_HeaterDry == ON){								//	건조 Heater 동작 신호인 ON경우
			if(C_DryTracTotal < C_DryTracOntime){
				S_DryTracON;								//	건조 heater ON
			}else{											//	건조 Heater 동작 신호 OFF인 경우
				S_DryTracOFF;								//	건조 heater OFF
			}
		}else{
			S_DryTracOFF;									//	건조 heater OFF
		}

		if(f_No_Power == 1){
		if(InPower_Cnt++ > 10){
			P0 = Backup_Port[0];
			P1 = Backup_Port[1];
			P2 = Backup_Port[2];
			P3 = Backup_Port[3];
			P4 = Backup_Port[4];
			P5 = Backup_Port[5];
			P6 = Backup_Port[6];
			P7 = Backup_Port[7];
			P12 = Backup_Port[8];
			P13 = Backup_Port[9];
			P14 = Backup_Port[10];
			
			S_RF_OnOff = 0;
			PM1 |= 0b01010010;
			P1 |= 0x08;
			PU1 = 0b11011000;
		
			D_RfModuleID[0] = SetData[Z_eep_block_10];
			D_RfModuleID[1] = SetData[Z_eep_block_11];
			D_RfModuleID[2] = SetData[Z_eep_block_12];
			D_RfModuleID[3] = SetData[Z_eep_block_13];
			D_RfModuleID[4] = SetData[Z_eep_block_14];
			
			M_EcoMode = (SetData[Z_eep_block_02]&0x30) >> 4;
			M_BuzzerOnOff = 1;								// 부저 온
			D_RxSeatTempSetVal = (SetData[Z_eep_block_02]&0x0C) >> 2;
		
			D_RxWtTemSetVal = (SetData[Z_eep_block_02]&0x03);
		
			D_RxRearFvVal = D_RxRearFvVal_Backup;
			D_RxRearNzVal = D_RxRearNzVal;
			
			D_RxFrontFvVal = D_RxFrontFvVal_Backup;
			D_RxFrontNzVal = D_RxFrontNzVal;
			
			D_RxWideRearFvVal = D_RxWideRearFvVal_Backup;
			D_RxWideRearNzVal = D_RxWideRearNzVal;
			//D_RxRearNzVal = (SetData[Z_eep_block_03]&0x70) >> 4;
			//D_RxRearFvVal = SetData[Z_eep_block_03]&0x07;
		
			//D_RxFrontNzVal = (SetData[Z_eep_block_04]&0x70) >> 4;
			//D_RxFrontFvVal = SetData[Z_eep_block_04]&0x07;

			F_MoveFlag = Backup_Move;
			F_MassageFlag = Backup_Massage;
			f_No_Power = 0;
			InPower_Cnt = 0;
				
		}
	}
	else{
		InPower_Cnt = 0;
	}
	//}
}


/****************************************************************************
*	함수   개요 	:	Zero Crossing check
*----------------------------------------------------------------------------
*	기	    능 	:	Zero Crossing 주파수가 비정상인 경우
					Heater 제어를 정상적으로 할 수가 없기 때문에
					Error 표시를 하고 Heater 제어를 하지 않는다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t ZeroCrossChk(void)
{
	u8_t ret=0;
	
	if(F_ZeroCrossErr == ON){							//	전원 주파수 허용 범위 초과된 경우
		f_HeaterOper = 0;								//	interrupt flag clr
		S_WaterTracOFF;									//	온수 heater OFF
		S_SeatTracOFF;									//	시트 heater OFF
		S_DryTracOFF;									//	건조 heater OFF
	}
	
	/*------------------------------------------------*/
	if(C_ZeroErrorCounter > 100){						//	Zero Crossing check Counter 10회 초과된 경우
		F_ZeroCrossErr = ON;							//	Error
	}else{												//	Zero Crossing check Counter 10회 초과되지 않은 경우
		F_ZeroCrossErr = OFF;							//	Error 해지
		ret=1;
	}
	
	return(ret);
}
