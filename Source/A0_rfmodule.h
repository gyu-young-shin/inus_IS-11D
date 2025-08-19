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

#ifdef	RFMODULE_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

enum{
	 Z_M_RF_UART2_00,							//	(0)
	 Z_M_RF_UART2_10,							//	(1)
	 Z_M_RF_UART2_20,							//	(2)
	 Z_M_RF_UART2_30,							//	(3)
};

		
#define	RFRxPacketLength					(13)
#define RFRxInitPacketLength				(9)
#define	RFTxPacketLength					(13)
#define	RFTxInitPacketLength				(9)
#define RFM_Intial_Check_6B					(0x6B)
#define	ModeConvertRX_5B					(0x5B)
#define RFData_Receive_BB					(0xBB)
#define RFData_Receive_B0					(0xB0)
#define Pairing_Success_B3					(0xB3)
#define Pairing_Fail_B2						(0xB2)
#define Remocon_ID_Save_5A					(0x5A)
#define ZT_RfRecWaitTime					20

#define S_RF_Pair							(P1.5)
#define S_RF_PairON							(P1.5 = 0)
#define S_RF_PairOFF						(P1.5 = 1)
#define S_RF_OnOff							(P5.5)

EXTERN void RfInit(void);						//	Rf Sfr 설정
EXTERN void RFControl(void);					//	Rf 호출
EXTERN void RfSet(u8_t step);
EXTERN void KeyIP(void);
EXTERN void M_RF_Uart2_00(void);				// RF 초기화
EXTERN void M_RF_Uart2_10(void);                // RF 수신 대기
EXTERN void M_RF_Uart2_20(void);                // RF 수신 Data 분석 송신 Data 생성
EXTERN void M_RF_Uart2_30(void);                // RF 송신 완료
EXTERN void SubKey(void);						//	전,후,강,약 키처리


EXTERN u8_t D_Rf_Step;							//	Rf 제어 처리 step
EXTERN u8_t BI_RfRecData[13];					//	Rx 인터럽트 buffer
EXTERN u8_t DI_RfRecData[13];					//	Rx 확정 Data
EXTERN u8_t BO_RfTraData[13];					//	Tx 인터럽트 buffer
EXTERN u8_t D_RfModuleID[5];					//	수신된 Rf ID 저장 buff
EXTERN u8_t T_RfRecWaitTime;					//	Rf 수신 대기 Timer
EXTERN u8_t C_RfDataCount;
EXTERN u8_t C_RfTxCount;
EXTERN u8_t D_RxCheckSum;
EXTERN u8_t RfInitErrCount;						// rf init error count
EXTERN BYTE_BIT	RfFlag;							//	Rf flag
	#define f_Rec_Start		(RfFlag.Bit.b0)		//	Rx 수신 시작
	#define f_Rec_End		(RfFlag.Bit.b1)		//	Rx 수신 완료
	#define f_Tra_End		(RfFlag.Bit.b2)		//	Tx 완료
	#define f_User1_Oper	(RfFlag.Bit.b3)		//	user1
	#define f_User2_Oper	(RfFlag.Bit.b4)		//	user2
	#define f_Init_Command_End	(RfFlag.Bit.b5)		//
	#define RF_Pair_Success	(RfFlag.Bit.b6)
	
EXTERN BYTE_BIT	ISDS_RFFlag;					//	Rf flag
	#define f_ISDS_RxInit		(ISDS_RFFlag.Bit.b0)		//	9byte Rx 수신 시작
	#define f_ISDS_TxInit		(ISDS_RFFlag.Bit.b1)		//	9byte Tx 수신 시작
	
EXTERN u8_t D_RxRearNzVal;						//	수신 받은 세정 노즐 위치 값
EXTERN u8_t D_RxRearFvVal;						//	수신 받은 세정 Flow valve 위치 값
EXTERN u8_t BD_RxRearFvVal;						//	수신 받은 세정 Flow valve 위치 값
EXTERN u8_t D_RxRearFvVal_Backup;				//	수신 받은 세정 Flow valve 위치 값 백업 (파워세정시)
EXTERN u8_t D_RxFrontFvVal_Backup;
EXTERN u8_t D_RxWideRearFvVal_Backup;
EXTERN u8_t D_RxKidsFvVal_Backup;
EXTERN u8_t D_RxFrontNzVal;						//	수신 받은 비데 노즐 위치 값
EXTERN u8_t D_RxFrontFvVal;						//	수신 받은 비데 Flow valve 위치 값
EXTERN u8_t BD_RxFrontFvVal;					//	수신 받은 비데 Flow valve 위치 값
EXTERN u8_t D_RxDryArmVal;						//	수신 받은 Dry Arm 위치 값
EXTERN u8_t D_RxDryTempVal;						//	수신 받은 Dry 온도 값
EXTERN u8_t D_RxDryFanVal;						//	수신 받은 Dry Fan 값
EXTERN u8_t D_RxWideRearFvVal;					//	수신 받은 Wide 세정 Flow valve 위치 값
EXTERN u8_t BD_RxWideRearFvVal;					//	수신 받은 Wide 세정 Flow valve 위치 값
EXTERN u8_t D_RxWideRearNzVal;					//	수신 받은 Wide 세정 노즐 위치 값
EXTERN u8_t D_RxSoftRearFvVal;					//	수신 받은 Soft 세정 Flow valve 위치 값
EXTERN u8_t D_RxSoftRearNzVal;					//	수신 받은 Soft 세정 노즐 위치 값
EXTERN u8_t D_RxPowerRearFvVal;						//	수신 받은 파워 세정 Flow valve 위치 값

EXTERN u8_t D_RxKidsNzVal;						//	수신 받은 어린이 노즐 위치 값
EXTERN u8_t D_RxKidsFvVal;						//	수신 받은 어린이 Flow valve 위치 값
EXTERN u8_t BD_RxKidsFvVal;						//	수신 받은 어린이 Flow valve 위치 값
EXTERN u8_t D_RFRxBuff[4];						//	Rf Data
EXTERN u8_t KeyCode[2];							//	Rf Key Data
EXTERN u8_t Move_Cnt;
/************************************MAIN_KEY*******************************************************/

	#define D_StopKey				(KeyCode[0]==0x10)&&(KeyCode[1]==0x00)	// Stop Key
	#define D_RearKey				(KeyCode[0]==0x01)&&(KeyCode[1]==0x00)	// Rear Key
	#define D_WideRearKey			(KeyCode[0]==0x00)&&(KeyCode[1]==0x04)	// Wide Rear Key
	#define D_FrontKey				(KeyCode[0]==0x02)&&(KeyCode[1]==0x00)	// Front Key
	#define D_PowerRearKey			(KeyCode[0]==0x00)&&(KeyCode[1]==0x02)	// Power Rear Key
	#define D_KidsKey 				(KeyCode[0]==0x00)&&(KeyCode[1]==0x08)	// 어린이 Key
/**************************************************************************************************/	
/************************************SUB_KEY*******************************************************/
	
	#define D_EcoKey				(KeyCode[0]==0x80)&&(KeyCode[1]==0x00)	// 절전 Key
	#define D_STKey					(KeyCode[0]==0x00)&&(KeyCode[1]==0x20)	// 변좌 온도 Key
	#define D_WTKey					(KeyCode[0]==0x00)&&(KeyCode[1]==0x10)	// 온수 온도 Key
	#define D_MassageKey			(KeyCode[0]==0x00)&&(KeyCode[1]==0x01)	// Massage key
	#define D_HighKey 				(KeyCode[0]==0x08)&&(KeyCode[1]==0x00)	// 수압강 Key
	#define D_LowKey				(KeyCode[0]==0x20)&&(KeyCode[1]==0x00)	// 수압 약 Key
	#define D_NZFKey				(KeyCode[0]==0x04)&&(KeyCode[1]==0x00)	// 노즐 전 Key
	#define D_NZRKey				(KeyCode[0]==0x40)&&(KeyCode[1]==0x00)	// 노즐 후 Key
/************************************ 미사용 *******************************************************/	
	#define D_DryKey				(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// 건조 Key
	#define D_NAClearKey			(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// 자동 노즐 청소 Key
	#define D_NMClearKey			(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// 수동 노즐 청소 Key
	
	#define D_AFSmallKey			(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// Auto Flushing '소' Key
	#define D_AFBigKey				(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// Auto Flushing '대' Key
	#define D_User1SetKey			(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// 사용자 1 설정 Key Test
	#define D_User2SetKey			(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// 사용자 2 설정 Key Test
	#define	D_AutoKey				(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)	// 자동Key Disable
	#define D_BuzzerKey				(KeyCode[0]==0xFF)&&(KeyCode[1]==0xFF)		//  BUZZER ON/OFF KEY
	#define D_MoveKey				(KeyCode[0]==0x86)&&(KeyCode[1]==0x00)	// Move key

/**************************************************************************************************/	
/************************************SPECIAL_KEY***************************************************/
	//#define D_AFOnOffKey 			(KeyCode[0]==0xC2)&&(KeyCode[1]==0x00)	// Auto Flushing On/Off Key
	#define D_MPairingKey			(KeyCode[0]==0xCB)&&(KeyCode[1]==0xCB)	// 수동 페어링 Key
	
/**************************************************************************************************/

EXTERN u8_t B_OperModeBefore;												// 동작 모드 먼저 저장
/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/
