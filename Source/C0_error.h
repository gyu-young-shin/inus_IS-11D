/*******************************************************************************
* Copyright(C) 2010, 2011 Renesas Electronics Corporation
********************************************************************************
**	SYSTEM?		:	IS-11D_Project
**	???		:	IS-11D_Project
**	???		:	The inus
**	Device		:	R5F100LE, ROM:64K, RAM:4KB, Dataflash: 4KB
**	Compiler	:	CA78K0R V1.71
**	kick up		:	2021. 12. 01 (?)
*******************************************************************************/
#ifdef	ERROR_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

#define Z_ERRORCNT		(11)						//	Error 갯수
////////////////////////		ErrorCode		///////////////////////////////////
#define WATERTANK_OUTLET_TEMPSENSOR_OPEN 	0x30	//	온수 출수 온도 센서 단선
#define WATERTANK_OUTLET_TEMPSENSOR_OVER	0x31	//	온수 출수 온도 센서 과승
#define WATERTANK_OUTLET_TEMPSENSOR_SHORT	0x32	//	온수 출수 온도 센서 단락
#define WATERTANK_INLET_TEMPSENSOR_OPEN		0x40	//	온수 입수 온도 센서 단선
#define WATERTANK_INLET_TEMPSENSOR_OVER		0x41	//	온수 입수 온도 센서 과승
#define WATERTANK_INLET_TEMPSENSOR_SHORT	0x42	//	온수 입수 온도 센서 단락(
#define SEAT_TEMPSENSOR_OPEN				0x20	//	변좌 온도 센서 단선
#define SEAT_TEMPSENSOR_OVER				0x21	//	변좌 온도 센서 과승
#define SEAT_TEMPSENSOR_SHORT				0x22	//	변좌 온도 센서 단락
#define ZEROCROSS_ERROR						0x10	//	Zero Cross Error
#define WATERLEVEL_LOW_ERROR				0x60	//	단수

#define ZT_error_Time (20)

EXTERN void Error_Control(void);				//	Error 제어 함수(Main loop에서 호출)
EXTERN u8_t SC_error10(void);					//	10 	: zero cross error		
EXTERN u8_t SC_error20(void);                   //	20	: 변좌 온도 센서 단선		
EXTERN u8_t SC_error21(void);                   //	21	: 변좌 온도 센서 과승		
EXTERN u8_t SC_error22(void);                   //	22	: 변좌 온도 센서 단락		
EXTERN u8_t SC_error30(void);                   //	30	: 온수 온도(출수) 센서 단선	
EXTERN u8_t SC_error31(void);                   //	31	: 온수 온도(출수) 센서 과승	
EXTERN u8_t SC_error32(void);                   //	32	: 온수 온도(출수) 센서 단락	
EXTERN u8_t SC_error40(void);                   //	40	: 온수 온도(입수) 센서 단선	
EXTERN u8_t SC_error41(void);                   //	41	: 온수 온도(입수) 센서 과승	
EXTERN u8_t SC_error42(void);                   //	42	: 온수 온도(입수) 센서 단락	
EXTERN u8_t SC_error60(void);                   //	60	: 비데 내부 수위센서 검지	

EXTERN u8_t D_ErrorCode;						//	error code
EXTERN u8_t Error_Led_Clear_Cnt;
EXTERN u8_t T_ErrBuzzer;						//	Error Buzzer timer
EXTERN u16_t T_ErrLedDisplay;					//	Error시 Led 점멸 timer
EXTERN u8_t F_WtNotCheckStatus;
EXTERN u8_t F_WtNotChecking;					//	수류 미검지 flag
EXTERN u8_t T_error_Time;
EXTERN u8_t Temp_Out_err;
/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/