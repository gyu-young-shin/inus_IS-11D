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
#define		INITIAL_C
#include	"header.h"



/****************************************************************************
*	함수   개요 	:	2.MCU 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	MCU 초기화 및 Clock 설정
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Reset_Init(void)
{
	u16_t i;
	/*------------------------------------------------*/
	/* Clock Setting */
//	CMC = 0x53U;										//	bit7/6 (EXCLK/OSCSEL) = 0/1		: Crystal/ceramic resonator connection
	CMC = 0x03U;										//	bit7/6 (EXCLK/OSCSEL) = 0/1		: Crystal/ceramic resonator connection
														//	bit5/4 (EXCLKS/OSCSELS) = 0/1	: Crystal/ceramic resonator connection
														//	bit2 (AMPHS1/AMPHS0) = 0/1		: Normal oscillation
														//	bit0 (AMPH) = 1					: 10MHz ＜ fx ＜ 20MHz
	OSTS = 0x05U;										//	bit2/1/0 (OSC2/1/0) = 1/0/1		: Oscillation stabilization time = 2^15/fx = 2.048ms
	MSTOP = 0U;											//	CSC bit7 = 0	: X1 oscillator operating

	for(i=0;i<2000;i++){								//	Clock 안정화
		NOP();
	}

	MCM0 = 0U;											//	CKC bit4 = 1 : high-speed on-chip oscillator clock(fIH)
	XTSTOP = 1U;										//	CSC bit6 = 1 : XT1 oscillator stopped
	OSMC = 0x90U;         			 					//	Stops supply of subsystem clock / Low-speed on-chip oscillator clock
	CSS = 0U;											//	CKC bit6 = 0 : select main system clock (fmain)
	HIOSTOP = 0U;										//	CSC bit0 = 1 : high-speed on-chip osc operating

	PER0 = 0x00U;										//	peripheral enable register 0 clear
	/*************************************
		port 관련 setting
		- port mode registers
		- port registers
		- pull-up resistor option registers
	*************************************/
	PIOR = 0x00U;
	
	Set_PortMode();										//	2-1.port mode register 입출력 설정
	Initial_Port();										//	2-2.port의 초기화	

	/*************************************
		interrupt 관련 초기 disable
		- mask flag registers
		- request flag registers
		- priority specification flag registers
	*************************************/
	IF0L = 0x00U;										//	interrupt mask flag registers set
	IF0H = 0x00U;
	IF1L = 0x00U;
	IF1H = 0x00U;
	IF2L = 0x00U;
	IF2H = 0x00U;
	     
	MK0L = 0xffU;										//	interrupt request flag registers clear
	MK0H = 0xffU;
	MK1L = 0xffU;
	MK1H = 0xffU;
	MK2L = 0xffU;
	MK2H = 0xffU;
	     
	PR00L = 0xffU;										//	interrupt priority flag registers set
	PR10L = 0xffU;
	PR00H = 0xffU;
	PR10H = 0xffU;
	PR01L = 0xffU;
	PR11L = 0xffU;
	PR01H = 0xffU;
	PR11H = 0xffU;
	PR02L = 0xffU;
	PR12L = 0xffU;
	PR02H = 0xffU;
	PR12H = 0xffU;

	/*************************************
		unit clock 관련 set
	*************************************/
	TAU0EN = 1U;										//	timer- 	PER0 bit0 = 1 : enabled timer array unit 0 input clock
	SAU0EN = 1U;										//	WFM    	PER0 bit2 = 1 : enabled serial array unit 0 input clock
	SAU1EN = 1U;										//	RF- 	PER0 bit3 = 1 : enabled serial array unit 1 input clock
	ADCEN = 1U;											//	adc-   PER0 bit5 = 1 : enabled ad converter input clock
	
	TPS0 = 0x0005U;										//	timer clock select register 0 set
														//	bit3~0 (PRS003~000) = 0101 : fclk/2^5 = 16MH / 32 = 0.5MHz
	SPS0 = 0x0044U;													
	//SPS0 = 0x0004U;										//	serial clock select register 0 set
														//	bit3/2/1/0 (PRS003/002/001/000) = 0100 : fclk/2^4 = 16MH / 16 = 1MHz
	SPS1 = 0x0044U;										//	serial clock select register 0 set
														//	bit3/2/1/0 (PRS003/002/001/000) = 0100 : fclk/2^4 = 16MH / 16 = 1MHz
	TT0 = 0x0affU;										//	unit 0 all channel stop	
	
	/*--------------------------------------------------*/
	/*	Watchdog timer control register					*/
	/*--------------------------------------------------*/
	WDTE = 0xAC;										//	watchdog timer reset
	
	/*--------------------------------------------------*/
	/*	Ram control register							*/
	/*--------------------------------------------------*/
	IAWCTL = 0x00U;										//	Disabled. RAM can be written to.
	RPERDIS = 1;										//	Disable parity error resets.
}

/*****************************************************************************
*	함수  개요 	:	2-1.Port mode Register의 설정
------------------------------------------------------------------------------
*	기		능 	:	port input/output 설정
*-----------------------------------------------------------------------------
******************************************************************************/
void Set_PortMode(void)											/*PM  : [0=Output 		/ 1=input] 	*/
{																/*PU  : [0=not pull-up 	/ 1=pull-up]*/
																/*PMC : [0=Digital 		/ 1=Analog] */
	/*------------------------------------------------*/
	/*	port0 : X / Solvalve  / WaterPump / 착좌 센서  / WATERIN / WATERIN / SeatHeater / DryHeater	*/
	PM0 = 0b10011100;
	PU0 = 0b00000000;
	PMC0 = 0b00000000;
	/*	port1 : DEBUG_TX / DEBUG_RX / RF_Pair / RF_Rx / RF_Tx / DEBUG_EN / NC / NC  */
	PM1 = 0b01000010;
	PU1 = 0b11000000;
	/*	port2 : LIGHT_BOWL3 / LIGHT_BOWL2 / LIGHT_BOWL1 / NC / TEST  / 온수입수센서 / 온수출수센서 / Seat온도센서	*/
	PM2 = 0b00001111;
	/*	port3 : X / X / X / X / X / X / FlowMeter_Output / FlowMeter_Input	*/
	PM3 = 0b11111101;
	//PU3 = 0b00000011;
	/*	port4 : X / X / X / X / NC / NC / NC / Program-Download	*/
	PM4 = 0b11110001;
	/*	port5 : X / X / RF_OnOff / DryMotor / DAM1 / DAM2 / DAM3 / DAM4	*/
	PM5 = 0b11000000;
	/*	port6 : X / X / X / X / NC / LED3 / LED2 / LED1	*/
	PM6 = 0b11110000;
	/*	port7 : FVM1 / FVM2 / FVM3 / FVM4 / NZM4 / NZM3 / NZM2 / NZM1  */
	PM7 = 0b00000000;
	PU7 = 0b00000000;
	//PU7 = 0b11111111;
	/*	port12 : X / X / X / Key1 / Key2 / Key3 / NC(PULLDOWN) / NC(FlowMeter_Input)	*/
	PM12 = 0b11111110;
	PMC12 = 0b00000000;
	/*	port13 : ZeroCrossing / X / X / X / X / X / X / CHIP_EN */
	//PM13 = 0b00000000;
	/*	port14 : AIRPUMP / DEODORANT / X / X / X / X / Waterheater / BzCK	*/
	PM14 = 0b00111100;
	PMC14 = 0b00000000;
	PU14 = 0b00000000;
}

/*******************************************************************************
*	함수  개요 	:	2-2.Port의 출력 초기화
--------------------------------------------------------------------------------
*	기		능 	:	port의 초기값 write
--------------------------------------------------------------------------------
*******************************************************************************/
void Initial_Port(void)									/* [0=Lo / 1=Hi] */
{
	/*------------------------------------------------*/
	P0 = 0x00;											//	All Low 출력
	P1 = 0x08;											//	All Low 출력
	P2 = 0x00;											//	All Low 출력
	P3 = 0x00;											//	All Low 출력
	P4 = 0x00;											//	All Low 출력
	P5 = 0x20;											//	All Low 출력
	P6 = 0x07;											//	All Low 출력
	P7 = 0x00;											//	All Low 출력
	P12 = 0x00;											//	All Low 출력
	P13 = 0x80;											//	All Low 출력
	P14 = 0x00;											//	All Low 출력
}

/****************************************************************************
*	함수   개요 	:	3.Hardware 초기화 진입 전 설정
*----------------------------------------------------------------------------
*	기	    능 	:	Hardware 초기화 전 함수 처리 시간 설정
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Hardwait_Set(void)
{
	/*------------------------------------------------*/
	M_Program = 0x00;									//	Hardware 초기화 처리 모드 설정
	T_HardWait = ZT_HardWait;							//	Hardware 초기화 처리 시간 180S설정
	Function_Init();									//	3-1.각각의 기능별 Register 초기화 및 변수 초기 설정
}

/****************************************************************************
*	함수   개요 	:	3-1.각 부하별 기능 초기화 설정
*----------------------------------------------------------------------------
*	기	    능 	:	각 함수의 SFR 및 변수 초기화 설정
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Function_Init(void)
{
	/*------------------------------------------------*/
	Timer_Init();										//	BaseTimer 관련 Register 및 변수 초기 설정
	ToneGen_Init();										//	Buzzer 관련 Register 및 변수 초기 설정
	AD_Init();											//	ADC 관련 Register 및 변수 초기 설정
	DigitalIOInit();									//	InPut,Output 관련 Register 및 변수 초기 설정
	InterruptInit();									//	Interrupt 관련 Register 및 변수 초기 설정
	OperationInit();									//	제어 동작 관련 Register 및 변수 초기 설정
	WaterInit();										//	온수 관련 Register 및 변수 초기 설정
	FlowValve_Init();									//	Flow Vlave 관련 Register 및 변수 초기 설정
	Nozzle_Init();										//	Nozzle 관련 Register 및 변수 초기 설정
	DryInit();											//	건조 관련 Register 및 변수 초기 설정
	RfInit();											//	RF모듈 관련 Register 및 변수 초기 설정
	Eeprom_Init();										//	EEPROM 초기화
}

/****************************************************************************
*	함수   개요 	:	4.Hardware 초기화 처리 함수
*----------------------------------------------------------------------------
*	기	    능 	:	Hardware 초기화 180초 처리
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void HardWaitLoop(void)
{
	/*------------------------------------------------*/	
	SeatLowTempBPTimer = SeatHeaterOffTime;				//	@027	저온 방지 타이머 20분 동작
	f_flag = 0;											//	flag 초기화
	f_InitflagAll = 0;									//	flag 초기화
	f_ISDS_RxInit = 1;
	
	while(T_HardWait != 0){
		S_RF_OnOff = 0;
		if(T_HardWait <= 58){							//	초기화 2초 경과된 경우
			
			if(T_HardWait > 57){
				S_RF_PairON;
				PM1 |= 0b01010010;
				P1 |= 0x08;
				PU1 = 0b11011000;
				T_Manual_PairingEnable = ZT_Manual_PairingEnable; 
			}
		}
		Timer();										//	Timer 동작
		Load_Temperature();								//	ADC -> 온도값으로 변환 동작
		ToneGen();										//	Buzer 출력 Check
		SeatControl();									//	시트 제어
		RFControl();									//	RF 통신 제어
		if(f_LevelSS == 1){
			T_Kids_Timer = ZT_Kids_Timer;
		}else{
			T_Kids_Timer = 0;
		}		
		if((f_flag1 == 1)&&(f_flag2 == 1)&&(f_flag3 == 1)){			//	모든 부하 초기화 완료 및 정산인 경우 (f_flag2 == 1)&&(f_flag3 == 1)
			WtOutputoper();								//	잔수제거, 배수모드 처리 함수
		}
		
		/* 2초 마다 Buzzer 출력 */
		if(T_InitBuzzerTimer <= 0){						//	2초 마다 Buzzer 출력
			T_InitBuzzerTimer = ZT_InitBuzzerTimer;		//	2s timer set
			if(ToneStep == 0xFE){						//	Buzzer 출력이 종료 되었을 경우에만 Buzzer 울림 Set
														//	(Remocon pairing, 초기화 강제 종료등 버튼음과 겹치기 방지)
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer 출력
			}
		}
			
			/* Motor Init */
		if(Dry_Reset()==1)
		{
			f_flag1 = 1;
		}
		
		if(Nozzle_Reset()==1)
		{
			f_flag2 = 1;		//	Nozzle 초기 동작
		}
		if(FlowValve_Reset()==1)	
		{
			f_flag3 = 1;	//	Flow Valve 초기화(Flow meter도 check)
		}

		if(f_flag5 == 0){
			f_flag4 = 1;
			f_flag5 = 1;
		}
		if((f_flag1 == 1)&&(f_flag2 == 1)			//	모든 부하 초기화 완료 및 정산인 경우
			&&(f_flag3 == 1)&&(f_flag4 == 1)&&(M_WtOutputMode == 0)){					//	잔수제거, 배수 모드 종료된 경우 &&(M_WtOutputMode == 0)
			T_HardWait = 0;								//	초기화 타이머 clr(종료)
			ALL_LED_OFF();
		}
				
		WDTE = 0xAC;									//	watchdog timer reset
	}
	
	if((T_HardWait <= 0)&&((f_flag&0x0F)!=0x0F)){		//	1분 경과, 수류 검지 못함
		S_SVBitOff;										//	Sol Valve Off
		F_WtNotChecking = 1;							// 단수 알람 set
		F_WtNotCheckStatus = 1;
		f_Factory_Default = 1;
		ToneStep = Z_Buzzer_Mode5;						//	Buzzer 단음 연속 출력
	}else{
		ToneStep = Z_Buzzer_Mode2;						//	초기화 완료 Buzzer 출력
	}	

	f_flag = 0;											//	flag 초기화
	f_InitflagAll = 0;									//	flag 초기화
	f_Power_On = 1;
}