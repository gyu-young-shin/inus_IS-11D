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

#ifdef	DEODORANT_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif


/*==============================================================================
	Macro
==============================================================================*/
#define	S_DeodorantFanOn				(P14.6=1)					//	Deodorant Fan On 출력
#define	S_DeodorantFanOff				(P14.6=0)
#define ZT_Deodorant_SSON_OperTime		(20)
#define ZT_Deodorant_SSOFF_OperTime		(1)


/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void Deodorant_Fan_Oper(u8_t speed);								//	Deodorant_Fan 동작 처리
EXTERN void Deodorant_Fan_Control(void);

/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u16_t C_DeodorantPwm10ms;									//	Deodorant_Fan Pwm counter
EXTERN u8_t Deodorant_SSON_Step;
EXTERN u8_t Deodorant_SSOFF_Step;
EXTERN u8_t T_Deodorant_OperTime;


EXTERN BYTE_BIT	F_DeodorantFlag;
	#define f_Deodorant			(F_DeodorantFlag.Bit.b0)			//	

/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/
