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

#ifdef	FLOWVALVE_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

/*==============================================================================
	Constant Definition
==============================================================================*/
#define Z_MotorBrake			(10)						//	100ms
#define ZC_FvBackLash			(20)
#define ZC_FVSPEED				(2)
/*--------- FLOW VALVE ---------*/
#define	S_FVPort_7				(P7)						//	Flow Valve 제어 Port
#define	Z_FVMin					(3245)						// 	Flow Valve 원점
#define Z_FVMax					(1000)						// 	Flow Valve Max
#define ZC_Self					(1620)						// 	강제세척홀로 Self Cleanning
#define ZC_Rear_3_5				(1950)						//	세정 셀프크리닝용 세정 3.5단
#define ZC_Front_3_5			(1290)						//	비데 세정 셀프크리닝용 비데 3.5단
#define ZC_Rear_0_5				(1800)						//	세정 셀프크리닝용 세정 3.5단
#define ZC_Front_0_5			(1410)						//	비데 세정 셀프크리닝용 비데 3.5단


						
/*
	#define ZC_Rear_1				(1810)//(1800)				//	세정 1단
	#define ZC_Rear_2				(1865)//(1865)				//	세정 2단
	#define ZC_Rear_3				(1920)//(1920)				//	세정 3단
	#define ZC_Rear_4				(1980)						//	세정 4단
	#define ZC_Rear_5				(2090)						//	세정 5단
	

	#define ZC_Front_1				(1370)//(1410)				//	비데 1단
	#define ZC_Front_2				(1350)//(1360)				//	비데 2단
	#define ZC_Front_3				(1320)//(1320)				//	비데 3단
	#define ZC_Front_4				(1260)						//	비데 4단
	#define ZC_Front_5				(1230)						//	비데 5단

	#define ZC_WideRear_1			(2450)//(2423)//				//	와이드 세정 1단
	#define ZC_WideRear_2			(2500)//(2490)				//	와이드 세정 2단
	#define ZC_WideRear_3			(2600)						//	와이드 세정 3단
	#define ZC_WideRear_4			(2650)						//	와이드 세정 4단
	#define ZC_WideRear_5			(2780)						//	와이드 세정 5단
*/
/* ps1차
	#define ZC_Rear_1				(1850)//(1800)				//	세정 1단
	#define ZC_Rear_2				(1900)//(1865)				//	세정 2단
	#define ZC_Rear_3				(1960)//(1920)				//	세정 3단
	#define ZC_Rear_4				(2020)						//	세정 4단
	#define ZC_Rear_5				(2100)						//	세정 5단
	

	#define ZC_Front_1				(1400)//(1410)				//	비데 1단
	#define ZC_Front_2				(1380)//(1360)				//	비데 2단
	#define ZC_Front_3				(1350)//(1320)				//	비데 3단
	#define ZC_Front_4				(1290)						//	비데 4단
	#define ZC_Front_5				(1250)						//	비데 5단

	#define ZC_WideRear_1			(2470)//(2423)//				//	와이드 세정 1단
	#define ZC_WideRear_2			(2520)//(2490)				//	와이드 세정 2단
	#define ZC_WideRear_3			(2620)						//	와이드 세정 3단
	#define ZC_WideRear_4			(2670)						//	와이드 세정 4단
	#define ZC_WideRear_5			(2800)						//	와이드 세정 5단
*/	

	#define ZC_Rear_1				(1870)//(1800)				//	세정 1단
	#define ZC_Rear_2				(1920)//(1865)				//	세정 2단
	#define ZC_Rear_3				(1980)//(1920)				//	세정 3단
	#define ZC_Rear_4				(2040)						//	세정 4단
	#define ZC_Rear_5				(2120)						//	세정 5단
	#define ZC_Rear_6				(2190)						//	파워 세정 6단

	#define ZC_Front_1				(1380)//(1410)				//	비데 1단
	#define ZC_Front_2				(1360)//(1360)				//	비데 2단
	#define ZC_Front_3				(1330)//(1320)				//	비데 3단
	#define ZC_Front_4				(1270)						//	비데 4단
	#define ZC_Front_5				(1230)						//	비데 5단

	#define ZC_WideRear_1			(2490)//(2423)//				//	와이드 세정 1단
	#define ZC_WideRear_2			(2540)//(2490)				//	와이드 세정 2단
	#define ZC_WideRear_3			(2640)						//	와이드 세정 3단
	#define ZC_WideRear_4			(2690)						//	와이드 세정 4단
	#define ZC_WideRear_5			(2820)						//	와이드 세정 5단

#define ZT_FlowValveSelf		(30)							//	Flow Valve 초기화 시간
#define ZT_FmCheck				(10)							//	Flow Valve 초기화시 체크 타이머 1초
/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void FlowValve_Init(void);							//	Flow Valve 변수 및 Register 초기화 처리 함수
EXTERN u8_t FlowValve_Reset(void);							//	Flow Valve 초기화 함수
EXTERN u8_t FlowValve_Move(u8_t speed);						// 	Flow Valve 동작 처리 함수
u8_t FlowValve_Set(u16_t cnt , u8_t speed);
EXTERN void MassageFun(u8_t type);							//	Massage 기능 처리 함수
EXTERN void Auto_FlowValveControl(void);					//	자동 동작중 Flow valve 제어
EXTERN u8_t FV_Reset(void);									//	Flow Vavle 동작중 Reset 처리 함수
/*==============================================================================
	Variable Definition
==============================================================================*/
const static u8_t 			FVPhaseDB[] = {0b10010000, 0b11000000, 0b01100000, 0b00110000}; 	//
											// 셀프		1단			2단			3단			4단			5단			파워세정 
const static u16_t			DT_FVRLocation[]={ZC_Self, ZC_Rear_1,  ZC_Rear_2,  ZC_Rear_3,  ZC_Rear_4,  ZC_Rear_5, ZC_Rear_6	};
const static u16_t			DT_FVFLocation[]={ZC_Self, ZC_Front_1, ZC_Front_2, ZC_Front_3, ZC_Front_4, ZC_Front_5	};
const static u16_t			DT_FVWLocation[]={ZC_Self, ZC_WideRear_1, ZC_WideRear_2, ZC_WideRear_3, ZC_WideRear_4, ZC_WideRear_5	};

EXTERN u8_t T_FlowValveSelf;
EXTERN u8_t T_FVBrake;								// 	Flow Valve Motor Break Timer
EXTERN u8_t M_FVBrakeStep;							// 	Flow Valve Motor Break 처리 Step
EXTERN u8_t M_FVInitStep;							//	flow valve 초기화 step
EXTERN u16_t C_FVMove;								//	flow valve 움직이는 카운터
EXTERN u16_t C_FVPosition;							//	flow valve 좌표
EXTERN u8_t T_FVSpeed;								//	flow valve 속도 Timer
EXTERN u8_t M_FvRpmStep;							//	flow valve Rpm 조절 step 
EXTERN u8_t C_FvRpmCounter;                         //	flow valve 움직인 Step 계산 Counter
EXTERN u8_t C_FvBackLash;							//	flow valve motor backlash counter
EXTERN u8_t f_FvBackLashOper;
EXTERN u8_t B_FlowValveBuff;
EXTERN u8_t C_FlowValveResetCount;					//	flow valve reset을 하기 위한 동착 횟수 카운터 변수
EXTERN u8_t M_FVResetStep;
EXTERN u8_t T_FmCheck;
EXTERN u8_t F_CompulsionStop;
EXTERN u8_t M_FVBusy;

EXTERN BYTE_BIT F_FV_Directionflag;
	#define FVCCW_Flag  	 (F_FV_Directionflag.Bit.b0)		//	
	#define FVCW_Flag	 	 (F_FV_Directionflag.Bit.b1)		//	

/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/
