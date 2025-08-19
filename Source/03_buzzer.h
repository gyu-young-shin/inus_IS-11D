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
#ifdef	BUZZER_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

/*==============================================================================
	Constant Definition
==============================================================================*/
#define BUZZER_ON				(CKS0|=0x86)				//	0x86: 16MHz / 2^12 = 3906.25Hz  
											//	0x87: 16MHz / 2^13 = 1953.12Hz
#define BUZZER_OFF				(CKS0&=0x7F)				//	
#define ZT_BuzzerOnTime			(10)						//	Buzzer On 시간 100ms
#define ZT_BuzzerOffTime		(30)						//	Buzzer On 시간 300ms
#define ZT_BuzzerWtFillTime		(30)						//	Buzzer On 시간 300ms
#define ZT_BuzzerErrorTime		(50)						//	Buzzer On 시간 500ms
#define Z_Buzzer_Mode1			(0x01)						//	Buzzer "단"음
#define Z_Buzzer_Mode2			(0x03)						//	Buzzer "장"음
//#define Z_Buzzer_Mode3			(0x04)						//	Buzzer "Steam" 동작 음
#define Z_Buzzer_Mode4			(0x05)						//	Buzzer "단"음 연속 4번
#define Z_Buzzer_Mode5			(0x06)						//	Buzzer "단"음 연속 2번
#define Z_Buzzer_Mode6			(0x07)						//	Buzzer "단"음 연속 3번

/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void ToneGen_Init(void);								//	Buzzer 초기화 함수
EXTERN void ToneGen(void);									//	Buzzer 출력 처리 함수

/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t T_BuzzerOnTime;									//	Buzzer 동작 시간
EXTERN u8_t ToneStep;										//	Buzzer 동작 step
EXTERN u8_t ToneStep_Sub1;									//	Buzzer 단음 연속 동작 Step
EXTERN u8_t ToneStep_Sub2;									//	Buzzer 단음 연속 동작 Step
EXTERN u8_t ToneStep_Sub3;									//	Buzzer 단음 연속 동작 Step
EXTERN u8_t M_BuzzerOnOff;									//	Buzzer On Off 상태

/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/