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
#ifdef	NOZZLE_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

/*==============================================================================
	Constant Definition
==============================================================================*/
#define Z_NozzleRevise		(0)//(200)							//	Nozzle 위치 보정값
#define Z_NZResetRevise		(200)//(50)							//	Nozzle 초기화 위치 보정값
#define	S_NZPort_7			(P7)							//	Nozzle 출력 Port
#define Z_NZMin				(1000)							//	Nozzle 최소 위치
#define Z_NZMax				(2100)//(1950)							//	Nozzle 최대 위치
#define Z_NozzleHome		(Z_NZMin+Z_NozzleRevise)		//	Nozzle 원점
#define Z_NZResetHome		(Z_NZMin-Z_NZResetRevise)		//	Nozzle 초기화 원점
#define Z_NZSelfclean		(1240)							//	
#define ZC_NzBackLash		(10)							//	Nozzle Backlash값
#define ZC_NZNormalSPEED	(2)								//	Nozzle 일반 이동 speed
#define ZC_NZMoveSPEED		(2)								//	Nozzle Move speed
/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void Nozzle_Init(void);								//	Nozzle 변수 및 Register 초기화 처리 함수					//	
EXTERN u8_t Nozzle_Set(u16_t cnt , u8_t speed);
EXTERN u8_t Nozzle_Move(u8_t speed);						//	
EXTERN u8_t Nozzle_Reset(void);								//	초기화(Nozzle 원점 check)
EXTERN void NZMoveFun(u8_t type);							//	Nozzle Move
EXTERN void Auto_NozzleControl(void);						// 	Auto 동작중 Nozzle 제어
/*==============================================================================
	Variable Definition
==============================================================================*/
const static u8_t			NZPhaseDB[] = {0b00001010, 0b00001100, 0b00000101, 0b00000011};			// Nozzle Step-Motor Control Data
//const static u8_t			NZPhaseDB[] = {0b00000011, 0b00000110, 0b00001100, 0b00001001};			// Nozzle Step-Motor Control Data
											/* 0단, 1단, 2단, 3단, 4단, 5단, 자동청소 */

//const static u16_t			RearLocation[] = {Z_NozzleHome,1350,1430,1510,1590,1670,Z_NZMax};		//	세정 Nozzle 위치
//const static u16_t			FrontLocation[] = {Z_NozzleHome,1350,1430,1510,1590,1670,Z_NZMax};		//	비데 Nozzle 위치
//const static u16_t			WidRearLocation[] = {Z_NozzleHome,1350,1430,1510,1590,1670,Z_NZMax};	//	와이드 세정 Nozzle 위치
const static u16_t			RearLocation[] = {Z_NozzleHome,1510,1590,1670,1750,1830,Z_NZMax};		//	세정 Nozzle 위치
const static u16_t			FrontLocation[] = {Z_NozzleHome,1510,1590,1670,1750,1830,Z_NZMax};		//	비데 Nozzle 위치
const static u16_t			WidRearLocation[] = {Z_NozzleHome,1510,1590,1670,1750,1830,Z_NZMax};	//	와이드 세정 Nozzle 위치
										//	 | 1단 move| 2단 move| 3단 move| 4단 move| 5단 move|
//const static u16_t			RearMLocation[] = {1280,1420,1360,1500,1440,1580,1520,1660,1600,1740};	//	세정 Move nozzle 위치
//const static u16_t			FrontMLocation[] = {1280,1420,1360,1500,1440,1580,1520,1660,1600,1740};	//	비데 Move nozzle 위치
//const static u16_t			WidRearMLocation[] = {1280,1420,1360,1500,1440,1580,1520,1660,1600,1740};//	와이드 세정 Move nozzle 위치
const static u16_t			RearMLocation[] = {1500,1630,1520,1660,1600,1740,1680,1820,1760,1900};	//	세정 Move nozzle 위치
const static u16_t			FrontMLocation[] = {1440,1580,1520,1660,1600,1740,1680,1820,1760,1900};	//	비데 Move nozzle 위치
const static u16_t			WidRearMLocation[] = {1440,1580,1520,1660,1600,1740,1680,1820,1760,1900};//	와이드 세정 Move nozzle 위치



EXTERN u8_t M_NZInitStep;									//	Nozzle 초기화 step
EXTERN u8_t T_NZSpeed;										//	Nozzel 속도 제어 Timer
EXTERN u16_t C_NZMove;										//	Nozzle 움직이는 카운터
EXTERN u16_t C_NZPosition;									//	Nozzle 목표 좌표	
EXTERN u8_t T_NZBrake;										// 	Nozzle Motor Break Timer
EXTERN u8_t M_NZBrakeStep;									// 	Nozzle Motor Break 처리 Step
EXTERN u8_t M_NzRpmStep;									//	Nozzle Rpm 조절 step
EXTERN u8_t C_NzRpmCounter;									//	Nozzle 움직인 Step 계산 Counter
EXTERN u8_t C_NzBackLash;									//	flow valve motor backlash counter
EXTERN u8_t f_NzBackLashOper;
EXTERN u8_t B_NozzleBuff;
EXTERN u8_t T_NozzleResetWait;
EXTERN u8_t M_NozzleBusy;
/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/