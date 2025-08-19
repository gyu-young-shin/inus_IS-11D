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

/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		DEODORANT_C
#include	"header.h"

/****************************************************************************
*	함수  개요 	:	Deodorant Fan PWM 제어
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Deodorant_Fan_Oper(u8_t speed)
{
	/*------------------------------------------------*/
	(C_DeodorantPwm10ms <= 0) ? C_DeodorantPwm10ms = 100 : C_DeodorantPwm10ms--;
	
	(speed > C_DeodorantPwm10ms) ? S_DeodorantFanOn : S_DeodorantFanOff;
}

/****************************************************************************
*	함수  개요 	:	Deodorant Control
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Deodorant_Fan_Control(void)
{
	if(f_Deodorant){
		
		if(f_SSON){								//	착좌 ON인 경우
			Deodorant_SSOFF_Step = 0x00;
			switch(Deodorant_SSON_Step)
			{
				case 0x00 : 
					T_Deodorant_OperTime = ZT_Deodorant_SSON_OperTime;				// 착좌온 최대 20분 동작 
					Deodorant_SSON_Step = 0x01;
					break;

				case 0x01 :
					Deodorant_Fan_Oper(100);
					if(T_Deodorant_OperTime <= 0){
						Deodorant_Fan_Oper(0);
						f_Deodorant = 0;
						Deodorant_SSON_Step = 0x00;
					}
					break;

				default :
					Deodorant_SSON_Step = 0x00;
					break;
			}
		}
		else{
			Deodorant_SSON_Step = 0x00;
			switch(Deodorant_SSOFF_Step)
			{
				case 0x00 : 
					T_Deodorant_OperTime = ZT_Deodorant_SSOFF_OperTime;				// 착좌 오프후 1분 동작 
					Deodorant_SSOFF_Step = 0x01;
					break;

				case 0x01 :
					Deodorant_Fan_Oper(100);
					if(T_Deodorant_OperTime <= 0){
						Deodorant_Fan_Oper(0);	
						f_Deodorant = 0;
						Deodorant_SSOFF_Step = 0x00;
					}
					break;

				default :
					Deodorant_SSOFF_Step = 0x00;
					break;
			}
		}
	}
}