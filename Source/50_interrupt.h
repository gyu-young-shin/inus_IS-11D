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

#ifdef INTERRUPT_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif


/*==============================================================================
	Macro
==============================================================================*/
#define	ZC_ZeroMax		(63)										//	최소 80Hz	= 1000ms/80Hz/2 = 6.25ms
#define	ZC_ZeroMin		(126)										//	최대 40Hz	= 1000ms/40Hz/2 = 12.5ms
#define ZT_PowerReset	(20)										//	Power Reset Timer

#define Power_Cnt_Time				(100)
#define NoPower_Time				(250)


/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void InterruptInit(void);
EXTERN u8_t ZeroCrossChk(void);

/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t T_ZC_Chk_Max;										//	zero crossing check counter
EXTERN u16_t T_ZC_Chk_Min;										//	zero crossing check counter
EXTERN u8_t C_ZeroErrorCounter;									//	zero crossing 허용 주파수를 벗어난 경우 check counter
EXTERN u8_t F_ZeroCrossErr;										//	zero crossing Error flag
EXTERN BYTE_BIT F_HeaterOper;
	#define	f_HeaterOper				(F_HeaterOper.byte)		// 
	#define f_HeaterWater				(F_HeaterOper.Bit.b0)	//	
	#define	f_HeaterSeat			 	(F_HeaterOper.Bit.b1)	//  
	#define	f_HeaterDry		 			(F_HeaterOper.Bit.b2)	//  
	#define	f_ZeroCrossStability		(F_HeaterOper.Bit.b3)	//  

EXTERN BYTE_BIT F_LinearTransOper;
	#define f_LinearTrans				(F_LinearTransOper.Bit.b0)	//
	#define f_No_Power					(F_LinearTransOper.Bit.b1)	//
	#define f_Zerocross					(F_LinearTransOper.Bit.b2)	//

	
EXTERN u8_t T_PowerReset;										//	Power Reset
EXTERN u8_t Backup_Port[11];					
EXTERN u16_t Power_Cnt;
EXTERN u8_t InPower_Cnt;
EXTERN u8_t Backup_Move;
EXTERN u8_t	Backup_Massage;
EXTERN u16_t NoPowerCounter;

/*===========================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*===========================================================================*/
