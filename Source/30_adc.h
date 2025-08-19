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

#ifdef	ADC_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif


/*==============================================================================
	Macro
==============================================================================*/
#define ZT_Adcheck				(10U)						//	ad conversion check timer
#define ZC_Adc					(8U)						//	adc 6? ??
#define ZC_ChIndex				(3U)						//	adc conversion channel ?
#define Z_AdcMax				(980U)						//	adc conversion ?? max ?
#define Z_AdcMin				(71U)						//	adc conversion ?? min ?

/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void AD_Init(void);									//	ADC ???
EXTERN void Input_AD(void);									//	ADC ??
EXTERN void	Load_Temperature(void);							//	ADC ?? ??
EXTERN void Change_Temp0(u16_t thdata, u16_t *ptr);			//	Seat ADC ?? ??
EXTERN void Change_Temp1(u16_t thdata, u16_t *ptr);			//	WaterOut ADC ?? ??
EXTERN void Change_Temp2(u16_t thdata, u16_t *ptr);			//	Waterin ADC ?? ??


/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN 	u16_t	D_NowAdc[3];								//	ad ??? ?? ??
EXTERN	u16_t	D_SumAdc[3];								//	? ad channel? ?? ad ???	
EXTERN	u16_t 	D_AdcAve[3];								//	? ad channel? ?? ?? ???
EXTERN 	u8_t 	C_ChIndex;									//	ADC Channel Counter
EXTERN	u8_t	C_AdcRepeat;								//	ad ?? ?? counter
EXTERN	u8_t	T_Adcheck;									//	ad check timer


EXTERN u16_t		D_T_TempSensor[3];
	#define D_SeatNowTemp 		(D_T_TempSensor[0])			//	?? ?? ???
	#define D_WaterOutTemp		(D_T_TempSensor[1])			//	?? ?? ???D_WaterOutTemp
	#define D_WaterInTemp		(D_T_TempSensor[2])			//	?? ?? ??? 
	
EXTERN BYTE_BIT	F_AdcFlag;
	#define f_AdcConComple			(F_AdcFlag.Bit.b0)		//	ADC ??? ?? flag

const static u8_t DT_AdcChannel[3]={0x00,0x01,0x02};		//	ADC conversion channel
/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/