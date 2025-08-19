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
#ifdef	INITIAL_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif


/*==============================================================================
	Constant Definition
==============================================================================*/
#define ZT_HardWait				(60)				//	Hardware 초기화 동작 시간 (60s)
#define ZT_InitBuzzerTimer		(20)				//	초기화중 Buzzer 출력 하는 시간(2s)
/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void Reset_Init(void);						//	2.MCU 초기화
EXTERN void Set_PortMode(void);						//	2-1.Port mode Register의 설정
EXTERN void Initial_Port(void);						//	2-2.Port의 출력 초기화
EXTERN void Hardwait_Set(void);						//	3.Hardware 초기화 진입 전 설정
EXTERN void Function_Init(void);					//	3-1.각 부하별 기능 초기화 설정
EXTERN void HardWaitLoop(void);						//	4.Hardware 초기화 처리 함수

/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t T_HardWait;								//	Hardware 초기화 처리 시간 타이머
EXTERN u8_t T_InitBuzzerTimer;						//	초기화중 Buzzer 출력 타이머
EXTERN BYTE_BIT F_InitFlag;							//	초기화 Flag
	#define f_InitflagAll				(F_InitFlag.byte)
	#define f_FvCheck2					(F_InitFlag.Bit.b6)
	#define f_FvCheck					(F_InitFlag.Bit.b5)
	#define f_FvComplete				(F_InitFlag.Bit.b4)
	#define f_AFComplete				(F_InitFlag.Bit.b3)
	#define f_Power_On					(F_InitFlag.Bit.b2)
	#define f_InitCompletePresure		(F_InitFlag.Bit.b1)
	#define f_NzComplete				(F_InitFlag.Bit.b0)
	
//EXTERN u8_t f_WtPumpMode;							//	Water Pump(Steam용) 제어 모드



/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/