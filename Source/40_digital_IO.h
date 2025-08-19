/*******************************************************************************
* Copyright(C) 2010, 2011 Renesas Electronics Corporation
********************************************************************************
**	SYSTEM?		:	IS-11D_Project
**	???			:	IS-11D_Project
**	???			:	The inus
**	Device		:	R5F100LE, ROM:64K, RAM:4KB, Dataflash: 4KB
**	Compiler	:	CA78K0R V1.71
**	kick up		:	2021. 12. 01 (?)
*******************************************************************************/
#ifdef	DIGITALIO_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

/*==============================================================================
	Macro
==============================================================================*/

#define ZT_Manual_PairingEnable		(30)			// 30SEC

#define ZT_Error_LedOnTime			(25)			//250msec
#define ZT_Error_LedOnTerm			(25)		    //250msec  

/*==============================================================================
	LED Definition
==============================================================================*/

#define S_LED_SEG1					(P4.2)
#define S_LED_SEG2					(P4.3)

#define S_LED_COM1					(P4.1)
#define S_LED_COM2					(P12.0)

#define LED_COM(a,b)				{	S_LED_COM1 = a;	/* COM 0 ON/OFF */\
										S_LED_COM2 = b;	/* COM 1 ON/OFF */\
									}
#define LED_SEG(a,b)				{	S_LED_SEG1 = a;	/* SEG 0 ON/OFF */\
										S_LED_SEG2 = b;	/* SEG 1 ON/OFF */\
									}
/*
#define S_Stop_LED()				{	f_Led1 = 0;f_Led2 = 0;f_Led3 = 0;f_Led4 = 0;f_Led5 = 1;f_Led6 = 0;	}			// 
#define S_Front_LED()				{	f_Led1 = 1;f_Led2 = 0;f_Led3 = 0;f_Led4 = 0;f_Led5 = 0;f_Led6 = 0;	}		//
#define S_Rear_LED()				{	f_Led1 = 0;f_Led2 = 0;f_Led3 = 0;f_Led4 = 1;f_Led5 = 0;f_Led6 = 0;	}		// 
#define ALL_LED_OFF()				{	f_Led1 = 0;f_Led2 = 0;f_Led3 = 0;f_Led4 = 0;f_Led5 = 0;f_Led6 = 0;	}		// 
*/
#define S_Stop_LED()				{	f_Led5 = 1; f_Led6 = 0;	}			// 
#define S_Stop_LED_OFF()			{	f_Led5 = 0; f_Led6 = 0;	}	
#define S_Front_LED()				{	f_Led1 = 1; f_Led2 = 0;	}		//
#define S_Front_LED_OFF()			{	f_Led1 = 0; f_Led2 = 0;	}		//
#define S_Rear_LED()				{	f_Led3 = 0; f_Led4 = 1;	}		// 
#define S_Rear_LED_OFF()			{	f_Led3 = 0; f_Led4 = 0;	}		// 
#define ALL_LED_OFF()				{	f_Led1 = 0; f_Led2 = 0;f_Led3 = 0;f_Led4 = 0;f_Led5 = 0;f_Led6 = 0;	}		// 

#define S_Toggle_Stop_LED()			{	f_Led5 ^= 1; f_Led6 = 0;	}
#define S_Toggle_Front_LED()		{	f_Led1 ^= 1; f_Led2 = 0;	}
#define S_Toggle_Rear_LED()			{	f_Led3 = 0; f_Led4 ^= 1;	}	

#define LED_FLASH_NORMAL			20
#define LED_FLASH_NORMAL1			100
#define LED_FLASH_NORMAL2			50

////////////////////////////////////////////////////////////////////////////////
/*==============================================================================
	SIDE SWITCH Definition
==============================================================================*/
#define KeyChatteringTime			(3)

#define S_StopKey					0x05
#define S_RearKey					0x01
#define S_FrontKey					0x06
#define S_RearLongKey				(S_RearKey | KEY_REPEAT)  
#define S_DrainKey					(S_RearKey) 
#define S_ManualPairingKey			(S_StopKey | KEY_REPEAT) 

#define ALL_KEY						(S_StopKey | S_RearKey | S_FrontKey)
#define KEY_REPEAT					0x80

/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void DigitalIOInit(void);									//	Digital IO?
EXTERN void SideKeyScan(void);
EXTERN void SideKey_Status(u8_t Key);
EXTERN void Manual_Pair_Oper(void);
EXTERN void LED_Status(void);
EXTERN void Init_LED_Status(void);
EXTERN void LED_Status_Pair(void);
EXTERN void LED_Display(void);
EXTERN void Error_Code_LED_BlinkCnt();
EXTERN u8_t Error_LED_Out(u8_t ErrMode);

/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t Switch;
EXTERN u8_t Led_Blk;
EXTERN u8_t DrainKeyCount;
EXTERN u8_t ledStatusCount;
EXTERN u8_t ledStatusCount1;
EXTERN u8_t ledStatusCount2;
EXTERN u8_t C_PairLEDCnt;
EXTERN u8_t Error_Led_Step;
EXTERN u8_t Manual_Pairing_Step;
EXTERN u8_t T_Error_LedOnTime;
EXTERN u8_t T_Error_LedOnTerm;
EXTERN u8_t T_Manual_PairingEnable;									//	MANUAL PAIRING TIMER
EXTERN u8_t M_WtOutputMode;											//  DRAIN MODE
EXTERN u8_t F_WtOutputLongflag;
EXTERN u8_t Stop_Buzcnt;

EXTERN u16_t KeyPressTime;
EXTERN u8_t KeyScanTime;
EXTERN u8_t KeyStep;
EXTERN u8_t KeyScan[2];
EXTERN u8_t KeyScanBack[2];
EXTERN u8_t D_LedStep;

EXTERN BYTE_BIT F_KeyFlag;
	#define	F_KeyFlagAll				(F_KeyFlag.byte)			// 
	#define F_Key_Manual_Pair_Flag		(F_KeyFlag.Bit.b0)			// 
	#define F_BuzzerOnOffFlag			(F_KeyFlag.Bit.b1)			// 
	#define KeyPress					(F_KeyFlag.Bit.b2)			//

EXTERN WORD	F_LedFlag;											//	LED 
	#define F_LEDFlagAll			(F_LedFlag.word)
	#define	f_Led1					(F_LedFlag.Bit.b0)			//	WASH LED
	#define	f_Led2					(F_LedFlag.Bit.b1)			//	
	#define	f_Led3					(F_LedFlag.Bit.b2)			//	
	#define	f_Led4					(F_LedFlag.Bit.b3)			//	BIDET LED
	#define	f_Led5					(F_LedFlag.Bit.b4)			//	STOP LED
	#define	f_Led6					(F_LedFlag.Bit.b5)			//	
	

EXTERN u8_t C_ErrBlkCnt;
EXTERN u8_t C_LEDCnt;											//
/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/