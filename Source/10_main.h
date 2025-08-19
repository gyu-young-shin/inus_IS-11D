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

#ifdef	MAIN_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif



/*==============================================================================
	Constant Definition
==============================================================================*/
#define		PS_1			0

/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void LoopLoop(void);							//	Endless Loop
EXTERN void MainLoop_Set(void);						//	Main Loop 처리 설정
EXTERN void MainLoop(void);							//	Main Loop
EXTERN void PowerReset(void);						//	MCU Reset

/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t M_Program;								//	프로그램 모드
EXTERN u8_t MainTimerCount;                      

/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/


