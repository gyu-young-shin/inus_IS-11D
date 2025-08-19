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
#ifdef	WATERCONTROL_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif


/*==============================================================================
	Macro
==============================================================================*/
enum{
	Z_SC_WtOperStep00,										//	0 	: 초기화기화
	Z_SC_WtOperStep10,										//	1	: Water Heater 대기원OFF
	Z_SC_WtOperStep20,										//	2	: Water Heaer Off원ON
	Z_SC_WtOperStep30,										//	3	: Water Heater On러
	Z_SC_WtOperStep40,										//	4	: Water Heater Error전ON중
};

#define	HeatorCapacity				1.4												// 온수히터용량 1.4kw=1400w
#define	TankCapacity				(102)//88											// 금형수정 완료 나란히 72CC -> 초기 출수 온도상승으로 102cc

#define	HTKCal						(float)(HeatorCapacity*860)	//1204			// 히터의 시간당 KCal(히터의 시간당 발열량)
#define	HTCPMin						(float)((HTKCal/60)*1000)	//20066.666					// 히터의 분당 cal(히터의 분당 발열량)
#define	HTCPSec						(float)(HTCPMin/60)			//334.444				// 히터의 초당 cal(히터의 초당 발열량)
#define	HPTime						(float)(((TankCapacity/HTCPSec)*10)/2)	// Tank의 온도를 0.5℃도올리는데 필요한 가열시간(1=100msec) 
#define	HPSec						(float)((TankCapacity/HTCPSec)*10)		// 탱크의 온도를 1도 올리는데 걸리는 시간 (1 = 100mSec)
#define	HORate						(float)((HTCPMin*10)/100)					// 히터의 분당cal(0.1℃올릴수 있는 발열량)을 100으로 나눈값
#define	HPHOffSet					10													// PreHeat OffSet(목표온도보다 n/10도작게)
#define	WHPDelayTime				150												// PreHeat Delay Time(n*100msec)

#define	HEATRATE					(float)((100/HTCPSec)/10)	//0.03588				// 초당 가열비율 상수 100/초당 발열량
#define	HEATRATEMax					(float)(HEATRATE*0.95)
#define	HEATRATEMin					(float)(HEATRATE*0.8)

#define	HEATRATE_0		(float)(HEATRATE*1)


#define PWM_DUTY				(100)
#define Dt_Self					(0.1)
#define Dt						(0.05)

#define S_WaterTrac				(P14.1)
#define S_WaterTracON			(S_WaterTrac = 1)			//	온수 히터 ON
#define S_WaterTracOFF			(S_WaterTrac = 0)			//	온수 히터 OFF

#define S_FlowMeterIn 			(P3.0)						//	순간 온수 히터 모듈 Flow Meter Port Input
#define S_FlowMeterOut			(P3.1)						//	순간 온수 히터 모듈 Flow meter Prot Output


#define ZT_FmCheckTimer			(50)						//	500ms

#define Z_WtHigh				(3)
#define Z_WtMiddle				(2)
#define Z_WtLow					(1)

#define ZT_WtCheckTime			(50)						//	수류 미검지 타이머
#define ZT_WtCheckTime_3min		(180)						//	수류 미검지 타이머
#define ZDC_FmPulse				(30)
#define ZT_WtDeltaT_Self		(100)////
#define ZT_WtDeltaT				(50)////
/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void WaterInit(void);
EXTERN void WaterTempControl(void);
EXTERN void WaterHeaterControl(void);
EXTERN void PIDControl_OFF(void);
EXTERN void SC_WtOperStep00(void);							//	00 	: 초기화
EXTERN void SC_WtOperStep10(void);                          //	10	: Water Heater 대기
EXTERN void SC_WtOperStep20(void);                          //	20	: Water Heaer Off
EXTERN void SC_WtOperStep30(void);                          //	30	: Water Heater On
EXTERN void SC_WtOperStep40(void);                          //	40	: Water Heater Error
EXTERN void FlowMeter_Check(void);							//	1ms 타이머에서 호출
/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t D_RxWtTemSetVal;								//	온수 설정 온도 단수
EXTERN float WaterHeaterOut;									// 히터 출력 버퍼 
EXTERN u8_t WaterHeaterCount;								// 히터 출력 카운터 
EXTERN float D_WaterHeaterOut;								// 히터 확정 출력 
EXTERN float D_WaterHeaterOnTime;							// 히터 실제 출력 온타임 
EXTERN float WHOOutTemp;
EXTERN float WHPOut;
EXTERN u16_t T_NoHeatLimet;
EXTERN u16_t T_WPHTimer;
EXTERN u16_t No__WPHTimer;


EXTERN float Error;
EXTERN float I_Error;
EXTERN float Kp_Term;
EXTERN float Ki_Term;
EXTERN u16_t T_WtDeltaT;
EXTERN u16_t T_WtDeltaT_Self;
EXTERN float PIDHeaterOut;


//EXTERN float HeatRate;
//EXTERN float HeatRateBack;
//EXTERN float AC_VoltRate;
//EXTERN float VoltRate;
//EXTERN float VoltRateBack;
EXTERN u8_t AC_VoltRate;

EXTERN u16_t WtValuebuf;
EXTERN itti3_t C_FMEdgeCnt;
EXTERN u16_t BC_FmPulse;									//	Flow meter edge buffer counter
EXTERN u16_t DC_FmPulse;									//	Flow meter edge 확정 counter
EXTERN u16_t Flow_Value;
EXTERN u8_t T_FmCheckTimer;

EXTERN BYTE_BIT	F_WHFlag;
	#define f_Speed			(F_WHFlag.Bit.b1)				//
	#define f_PID_Off		(F_WHFlag.Bit.b0)				//
	
				
const static u16_t DT_WtParametor[]={0 ,0  ,0  ,0  ,0  ,0  ,0  ,0  ,0  ,  0,	//10		//	Flow Meter Pulse별 유량 Table
									0  ,0  ,0  ,0  ,0  ,0  ,0  ,0  ,0  ,  0,	//20		// 
									200,205,220,225,235,240,250,255,265,270,	//30		// 
									280,285,290,295,305,310,320,325,330,340,	//40
									345,350,355,360,365,370,380,390,395,400,	//50
									405,410,420,425,430,440,445,455,460,470,    //60
									475,480,485,490,495,500,505,510,520,525,    //70
									535,540,550,560,570,575,585,590,590,595,    //80
									600,605,610,615,620,625,630,635,645,645,    //90
									650,650,650,660,660,660,660,660,660,660,	//100
								  	670,670,670,670,670,670,680,680,680,680,	//120
								};

const static u16_t DT_WtSetTemp[5]={0, 330, 360, 395, 50};

EXTERN u8_t C_WtHighLevel;
EXTERN u8_t C_WtLowLevel;
EXTERN BYTE_BIT C_FmEdge;

EXTERN u8_t FmPulseHighLevel;
EXTERN u8_t FmPulseLowLevel;

EXTERN float D_WtFlow;				//	0.5초 유량
EXTERN u16_t D_WtSetTemp;			//	온수 설정 온도
EXTERN u16_t D_WtSetTempBack;		//	온수 설정 백업 
EXTERN u16_t D_WtSetTempOld;		//	온수 설정 백업 

EXTERN u8_t B_WtTemSetVal;			//	설정 온도 임시 저장 변수
EXTERN u8_t T_WtCheckTime;			//	수류 미검지 타이머
EXTERN u8_t T_WtCheckTime_3min;
EXTERN u16_t D_OperTime;
/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/