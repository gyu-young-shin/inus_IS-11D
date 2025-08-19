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

#pragma	interrupt	INTTM02		R_TAU0_CH2_Int

/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		TIMER_C
#include	"header.h"



/*==============================================================================
	Function prototype declaration
==============================================================================*/
static void Timer100us(void);							//	100us TIMER 처리 함수
static void Timer1ms(void);								//	1ms TIMER 처리 함수
static void Timer10ms(void);							//	10ms TIMER 처리 함수
static void Timer100ms(void);							//	100ms TIMER 처리 함수
static void Timer1s(void);								//	1s TIMER 처리 함수
static void Timer10s(void);								//	10s TIMER 처리 함수
static void Timer1min(void);							//	1min TIMER 처리 함수
static void Timer10min(void);							//	10min TIMER 처리 함수
static void Timer1h(void);								//	1h TIMER 처리 함수


/****************************************************************************
*	함수   개요 	:	Timer 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	Timer 제어 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Timer_Init(void)
{
	/*------------------------------------------------*/
	switch (M_Program){ 								// 	switch(프로그램모드)
		case 0x00: 										// 	[0x00:HARD안정대기]인 경우
			TMR02 = 0x0000U;							//	bit15/14 (CKS021/020) = 0/0 : operation clock CK00
														//	bit3/2/1 (MD023/022/021) = 0/0/0 : interval mode
														//	bit0 (MD020) = 0 : timer output does not change
			TDR02 = 49U;								//	timer data register set	 (1/(0.5MHz))*(49+1) = 0.1ms
			TS0 |= 0x0004U;								//	timer 02 operation enabled
			TMMK02 = 0U;								//	timer 02 interrupt enabled
			TMPR002 = 0U;
			TMPR102 = 1U;								//	timer 02 priority level = 2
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
*	함수  개요 	:	timer 02 interrupt
*----------------------------------------------------------------------------
*	기		능 	:	100us마다 interrupt 발생
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
__interrupt	void R_TAU0_CH2_Int(void)
{
	static u8_t C_Timer1ms;								//	1ms COUNTER
	static u8_t C_Timer100us;								//	100us COUNTER
	static u8_t C_Timer10ms;							//	10ms COUNTER
	static u8_t C_Timer100ms;							//	100ms COUNTER
	/*------------------------------------------------*/
//	EI();												// 	enable interrupt
	Timer100us();										//	100us TIMER 처리
	C_Timer1ms++;										//	1ms TIMER COUNTER 가산
	
	if(C_Timer1ms >= 10){								//	1ms TIMER COUNTER가 10 이상인 경우
		C_Timer1ms = 0;
		Timer1ms();										//	1ms TIMER 처리
		C_Timer10ms++;									//	10ms TIMER COUNTER 가산
		if(C_Timer10ms >= 10){							//	10ms TIMER COUNTER가 10 이상인 경우
			C_Timer10ms = 0;							//	10ms TIMER COUNTER 초기화
			Timer10ms();								//	10ms TIMER 처리
			C_Timer100ms++;								//	100ms TIMER COUNTER 가산
			if(C_Timer100ms >= 10){						//	100ms TIMER COUNTER가 10 이상인 경우
				C_Timer100ms = 0;						//	100ms TIMER COUNTER 초기화
				f_TIMER100ms = 1;						//	100ms TIMER 경과 FLAG SET
			}
		}
	}
}

/****************************************************************************
*	함수  개요 	:	timer 02 interrupt
*----------------------------------------------------------------------------
*	기		능 	:	100us마다 기준 interrupt 발생
*""FUNC COMMENT END""*******************************************************/
void Timer(void)
{
	static u8_t	C_Time1s;								//	1s COUNTER
	static u8_t	C_Time10s;								//	10s COUNTER
	static u8_t	C_Time1min;								//	1min COUNTER
	static u8_t	C_Time10min;							//	10min COUNTER
	static u8_t	C_Time1h;								//	1h COUNTER
	/*------------------------------------------------*/
	if(f_TIMER100ms == 1){								//	100ms 경과 FLASH SET인 경우
		f_TIMER100ms = 0;								//	100ms 경과 FLASH CLEAR
		Timer100ms();
		C_Time1s++;
	}
	
	if (C_Time1s >= 10){								// 1s 경과한 경우
		C_Time1s = 0;									// 1s COUNTER CLR
		Timer1s();										// 1s TIMER 감산
		C_Time10s++;									// 10s COUNTER +1
	}

	if (C_Time10s >= 10){								// 10s 경과한 경우
		C_Time10s = 0;									// 10s COUNTER CLR
		Timer10s();										// 10s TIMER 감산
		C_Time1min++;									// 1min COUNTER +1
	}

	if (C_Time1min >= 6){								// 1min 경과한 경우
		C_Time1min = 0;									// 1min COUNTER CLR
		Timer1min();									// 1min TIMER 감산
		C_Time10min++;									// 10min COUNTER +1
	}

	if (C_Time10min >= 10){								// 10min 경과한 경우
		C_Time10min = 0;								// 10min COUNTER CLR
		Timer10min();									// 10min TIMER 감산
		C_Time1h++;										// 1h COUNTER +1
	}

	if (C_Time1h >= 6){									// 1h 경과한 경우
		C_Time1h = 0;									// 1h COUNTER CLR
		Timer1h();										// 1h TIMER 감산
	}
}

/****************************************************************************
*	함수  개요 	:	100us TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	100us 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer100us(void)
{
	SideKeyScan();
	FlowMeter_Check();									//	순간 온수 Flow Meter 제어
	TDEC(T_ZC_Chk_Max);									//	Zero Crossing Interrupt Check용 카운터
	TDEC(T_ZC_Chk_Min);
	/*------------------------------------------------*/
	if(f_Zerocross == 1){		
		f_Zerocross = 0;
	}
	//if((f_Zerocross == 0)&&(f_LevelSS == 1)){
	if(f_Zerocross == 0){
		Power_Cnt++;

		if(Power_Cnt > Power_Cnt_Time) {								
			if(Power_Cnt > NoPower_Time){							
				f_No_Power = 1;
				Backup_Port[0] = P0;
				Backup_Port[1] = P1;
				Backup_Port[2] = P2;
				Backup_Port[3] = P3;
				Backup_Port[4] = P4;
				Backup_Port[5] = P5;
				Backup_Port[6] = P6;
				Backup_Port[7] = P7;
				Backup_Port[8] = P12;
				Backup_Port[9] = P13;
				Backup_Port[10] = P14;
				Eeprom_Control();
				Initial_Port();
				SetData[Z_eep_block_10] = D_RfModuleID[0];
				SetData[Z_eep_block_11] = D_RfModuleID[1];
				SetData[Z_eep_block_12] = D_RfModuleID[2];
				SetData[Z_eep_block_13] = D_RfModuleID[3];
				SetData[Z_eep_block_14] = D_RfModuleID[4];
				S_RF_OnOff = 0;
				PM1 |= 0b01010010;
				P1 |= 0x08;
				PU1 = 0b11011000;
				S_SVBitOff;
				f_HeaterWater = OFF;							//		Heater Off 신호
				f_HeaterSeat = OFF;								//		Heater Off 신호
				f_HeaterDry = OFF;
				S_DryFanOff;
				Backup_Move = F_MoveFlag;
				Backup_Massage = F_MassageFlag;
			
				while(NoPowerCounter <= 50000){
					NoPowerCounter++;
				}
				NoPowerCounter = 0;
			}		
		}
	}else{
		Power_Cnt = 0;
	}
}

/****************************************************************************
*	함수  개요 	:	1ms TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	1ms 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer1ms(void)
{
	/*------------------------------------------------*/
	TDEC(T_FVSpeed);			//	Flow valve
	TDEC(T_NZSpeed);			//	Nozzle 
	TDEC(T_DASpeed);			//   DRY ARM
	Input_AD();
	TDEC(T_WtDeltaT);
	TDEC(T_WtDeltaT_Self);
}

/****************************************************************************
*	함수  개요 	:	10ms TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	10ms 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer10ms(void)
{
	/*------------------------------------------------*/
	
	TDEC(T_BuzzerOnTime);
	TDEC(T_RfRecWaitTime);
	TDEC(T_Adcheck);
	TDEC(T_SeatCheck);
	TDEC(T_FmCheckTimer);
	TDEC(T_FVBrake);
	TDEC(T_NZBrake);
	TDEC(T_DABrake);
	TDEC(T_SolOffWait);		
	TDEC(T_ErrLedDisplay);		//	자가 진단 led 타이머
	TDEC(T_WtOverTempChk);
	TDEC(T_FvMoveTimer);
	TDEC(T_Error_LedOnTime);
	TDEC(T_Error_LedOnTerm);
	
	if(T_WPHTimer) {
		T_WPHTimer--;
		No__WPHTimer = 0;
	}else{
		if(No__WPHTimer !=0xFF){
			No__WPHTimer++;
		}
	}
	
	if(F_Key_Manual_Pair_Flag == 1){
		LED_Status();
	}
	if(!f_Power_On){
		Init_LED_Status();
	}
	if(RF_Pair_Success == 1){
		LED_Status_Pair();
	}
}

/****************************************************************************
*	함수  개요 	:	100ms TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	100ms 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer100ms(void)
{
	/*------------------------------------------------*/
	TDEC(T_OperTime);
	TDEC(T_EepBlock2);
	TDEC(T_EepBlock3);
	TDEC(T_EepBlock4);
	TDEC(T_EepBlock5);
	TDEC(T_EepBlock7);
	TDEC(T_ErrBuzzer);
	TDEC(T_InitBuzzerTimer);
	TDEC(T_FlowValveSelf);
	TDEC(T_FmCheck);	
	TDEC(T_AfterSelfClean);	
	TDEC(T_NozzleResetWait);
	TDEC(T_DryStopDelay);
	TDEC(T_PowerReset);	
	TDEC(T_BuzzerOnOff);
	TDEC(T_WtCheckTime);
	TDEC(SeatLowTempBPTimer);			//	@027	100ms 타이머에 저온방지 타이머(20분) 추가
	TDEC(T_error_Time);
	TDEC(T_Kids_Timer);
}

/****************************************************************************
*	함수  개요 	:	1s TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	1s 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer1s(void)
{
	/*------------------------------------------------*/
	TDEC(T_HardWait);
	TDEC(T_WtHighCutThrow);		
	TDEC(T_Manual_PairingEnable);
	TDEC(T_WtCheckTime_3min);
	#if(Continue_Mode == 1)
		TDEC(T_RestTime);
	#endif
	if(T_Manual_PairingEnable <= 0){
		S_RF_OnOff = 0;
		S_RF_PairOFF;
	}
}

/****************************************************************************
*	함수  개요 	:	10s TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	10s 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer10s(void)
{
	/*------------------------------------------------*/
}

/****************************************************************************
*	함수  개요 	:	1min TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	1min 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer1min(void)
{
	/*------------------------------------------------*/
	TDEC(T_Deodorant_OperTime);
}

/****************************************************************************
*	함수  개요 	:	10min TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	10min 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer10min(void)
{
	/*------------------------------------------------*/
	
}

/****************************************************************************
*	함수  개요 	:	1h TIMER 감산 처리
*----------------------------------------------------------------------------
*	기		능 	:	1h 단위의 TIMER를 감산한다.
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
static void Timer1h(void)
{
	/*------------------------------------------------*/
}

