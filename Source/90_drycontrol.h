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


#ifdef DRYCONTROL_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif


/*==============================================================================
	Macro
==============================================================================*/
#define Z_DAMin				(1000)
#define Z_DAMax				(1950)
//#define Z_DAMax				(1700)
//#define Z_DryArmRevise		(20)
#define Z_DryArmRevise		(30)
#define Z_DryArmHome		(Z_DAMin - Z_DryArmRevise)
#define Z_DryWaterOut		(1200)
/*-----------DRY Fan-----------*/
#define	S_DryFanOn				(P5.4=1)								//	Dry Fan On 출력
#define	S_DryFanOff				(P5.4=0)								//	Dry Fan Off 출력
											 /*정지, 1단,2단,3단,4단,5단*/
								/* 	   Soft =  1단, 2단,3단,4단,5단		*/
								/*	   turbo = 1단,    2단, 3단,4단,5단	*/
static const u8_t 				DT_DYFan[] = {50,100};					//	Fan Pwm 제어 Duty
/*----------DRY Heater---------*/
#define S_DryTracON				(P0.0=1)								//	Dry heater ON
#define S_DryTracOFF			(P0.0=0)								//	Dyr heater OFF
								/*		Soft = 1단, 2단,3단,4단,5단		*/
								/*	Turbo:  	1단,2단,3단,4단,5단	*/
								//                7W, 60W, 87W, 100W, 114W
static const u8_t 				DT_DYHeat_Turbo[] = { 0,  4,  6,  7,  9,  11};//	
								//                4W, 45W, 72W, 85W, 98W
static const u8_t 				DT_DYHeat_Soft[] = { 0,  3,  5,  6,  7,  8};//	


/*-------DRY Arm Step Motor----*/
#define	S_DryPort				(P5)									// Dry Arm Step-Motor Control Port
static const u8_t 				DRYPhaseDB[] = {0b00001100, 0b00000110, 0b00000011, 0b00001001}; 	// IW990 DIRECT
//static const u8_t 				DRYPhaseDB[] = {0b00001001, 0b00000011, 0b00000110, 0b00001100}; 	// IW990 DIRECT
//static const u8_t 				DRYPhaseDB[] = {0b11000000, 0b01100000, 0b00110000, 0b10010000}; // IW990
static const u16_t				DryLocation[] = {1000,1200,1400,1600,Z_DAMax};
																		//	Dry Arm 위치
#define	Z_DryOperationTime		(180)									//	Dry 동작시간(180/1sec)
#define ZC_DaBackLash			(15)

#define ZT_DryStopDelay			(60)
/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void DryInit(void);									//	Dry 초기화
EXTERN u8_t Dry_Reset(void);								//	Dry Arm Reset
EXTERN void DryFan_Oper(u8_t speed);						//	Dry Fan 동작 처리
EXTERN u8_t DryArm_Set(u16_t cnt);							//	Dry Arm Motor 동작 설정
EXTERN u8_t DryArm_Move(u8_t speed);						//	Dry Arm Motor Move 처리
EXTERN void DryHeaterControl(void);							//	Dry Heater 제어

/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t M_DAResetStep;									//	Dry Arm 초기화 step
EXTERN u16_t C_DAPosition;									//	Dry Arm 목표 위치
EXTERN u16_t C_DAMove;										//	Dry Arm 이동 거리
EXTERN u8_t T_DASpeed;										//	Dry Arm 속도


EXTERN u8_t C_DryTracTotal;									//	DryHeater ON/OFF 총 counter
EXTERN u8_t C_DryTracOntime;								//	건조 heater On동작
EXTERN u8_t C_DryOn;										//	Dry Fan Pwm 1주기 timer
EXTERN u16_t C_DryPwm10ms;									//	Dry Fan Pwm counter

EXTERN u8_t T_DABrake;										// 	Dry Motor Break Timer
EXTERN u8_t M_DABrakeStep;									// 	Dry Motor Break 처리 Step

EXTERN u8_t M_DaRpmStep;									//	Dry Motor Rpm 조절 step
EXTERN u8_t C_DaRpmCounter;									//	Dry Motor 움직인 Step 계산 Counter
EXTERN u8_t C_DaBackLash;									//	Dry Motor backlash counter
EXTERN u8_t f_DaBackLashOper;

EXTERN u8_t T_DryStopDelay;									//	건조 정지 지연 타이머

EXTERN BYTE_BIT F_Dry_Operflag;
	#define f_Dry_Oper	 	 (F_Dry_Operflag.Bit.b0)		//	

/*===========================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*===========================================================================*/
