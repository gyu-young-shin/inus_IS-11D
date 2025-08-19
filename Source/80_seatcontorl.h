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

#ifdef	SEATCONTROL_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

/*==============================================================================
	Macro
==============================================================================*/
enum{
	Z_SC_StOperStep00,										//	0 	: 초기화기화
	Z_SC_StOperStep10,										//	1	: Seat Heater 대기원OFF
	Z_SC_StOperStep20,										//	2	: Seat Heaer Off원ON
	Z_SC_StOperStep30,										//	3	: Seat Heater On러
	Z_SC_StOperStep40,										//	4	: Seat Heater Error전ON중
};

#define S_SeatTracON					(P0.1 = 1)			//	변좌 히터 ON
#define S_SeatTracOFF					(P0.1 = 0)			//	변좌 히터 OFF
#define S_SeatSensor					(P0.4)				//	SeatSensor	입력

#define ZT_SeatCheck					(20)
#define ZT_SSON_Time					(10)
//2019.12.02 CS팀에서 자동물 내림 대기시간 변경 요청 3초->6초 
#define ZT_SSOFF_Time					(6)
//#define ZT_SSOFF_Time					(3)

/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void SeatControl(void);
EXTERN void Befor_SeatOperStep(u8_t step);
EXTERN void SeatHeaterOutput(void);							//	Seat Heater 출력
EXTERN void Seat_OnOff_Check(void);							//	착좌 ON/OFf check
EXTERN void SeatTempControl(void);

/*==============================================================================
	Variable Definition
==============================================================================*/
typedef struct{
	u16_t Backup; 											/* Seat 온도 Backup 					*/
	u8_t cnt; 												/* Seat 온도 동일한 경우 측정 count 	*/
}SEATTEMP;

EXTERN u8_t D_StOper;
EXTERN SEATTEMP D_SeatTemp;
EXTERN u16_t D_SeatSetTemp;									//	변좌 설정 온도
EXTERN u8_t D_RxSeatTempSetVal;								//	수신 받은 시트 설정 값
EXTERN float C_SeatTracTotal;								//
EXTERN float C_SHPwm;										//	변좌 heater 동작 퍼센트( ex 20 = 20% 동작)
EXTERN u8_t F_SeatPwmSet;
EXTERN u8_t T_SeatCheck;									//	착좌 센서 ON/OFF 확정 Timer
EXTERN u8_t F_SeatTempControl;								//	Seat On/Off 제어 flag


EXTERN itti3_t	BI_SeatInput;								//	착좌 센서 노이즈 제거 확정 값
EXTERN BYTE_BIT DI_SeatLevel;
	#define	f_LevelSS			 		(DI_SeatLevel.Bit.b0)	//  Seat Sensor
EXTERN BYTE_BIT DI_SeatOnEdge;
	#define	f_OnEdgeSS		 			(DI_SeatOnEdge.Bit.b0)	//  
EXTERN BYTE_BIT DI_SeatOffEdge;
	#define	f_KeyOffEdgeSS			 	(DI_SeatOffEdge.Bit.b0)	//  

const static u16_t DT_SsSetTemp[5]={0 , 355, 385, 423, 295};//	시트 설정 온도

EXTERN u16_t	SeatLowTempBPTimer;		//	@027	저온 화상 방지 타이머 변수
#define 	SeatHeaterOffTime		(12000)	//	@027	저온 화상 방지 타임 20분 (100ms * 12000 = 1200sec(20분))

EXTERN u8_t T_SSON_Time;
EXTERN u8_t T_SSOFF_Time;
EXTERN u8_t SSON_Step;
EXTERN u8_t SSOFF_Step;

EXTERN BYTE_BIT F_SSON_Oper_Flag;
	#define f_SSON							(F_SSON_Oper_Flag.Bit.b0)	//  촥좌 온 플래그 (자동 물내림 용 )
	#define	f_SSON_Detection			 	(F_SSON_Oper_Flag.Bit.b1)	// 착좌 온 지연 감지 플래그 (자동물내림용))
	#define	f_SSOFF_Detection			 	(F_SSON_Oper_Flag.Bit.b2)	// 착좌 오프 지연 감지 플래그 (자동물내림용))


/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/
