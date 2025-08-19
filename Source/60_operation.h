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


#ifdef	OPERATION_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif
/*==============================================================================
	COMPILE OPTION
==============================================================================*/

//0:일반모드 1:연속동작 모드 (세정(무브/마사지) -> 비데(무브/마사지) -> 와이드(무브/마사지) -> 건조 -> 휴지 1min)
#define Continue_Mode 			0 
#define Dry_Mode 				0  //	0 : 터보 모드 only , 1 : 일반 / 터보 모드 변경 가능
#define Nozzle_Clean_Mode 		0  //	0 : 시간제한 없음 , 1 : 3분후 정지

/*==============================================================================
	Macro
==============================================================================*/
#define ZT_SelfClnWait		(40)								//	self cleanning 동작 시간 4.0초
#if(Continue_Mode == 1)

	#define ZT_RearOperTime		(600)							//	세정 동작 시간 60 초
	#define ZT_FrontOperTime	(600)							//	비데 동작 시간 60 초
	#define ZT_WideRearOperTime	(600)							//	와이드 동작 시간 60 초
#else
	#define ZT_RearOperTime		(1200)							//	세정 동작 시간 90 초
	#define ZT_FrontOperTime	(1200)							//	비데 동작 시간 90 초
	#define ZT_WideRearOperTime	(1200)							//	와이드 동작 시간 90 초

#endif

#define ZT_AutoOperTime		(3000)

#if(Continue_Mode == 1)
	#define ZT_RestTime (60)
	#define ZT_DryOperTime		(600)							//	건조 동작 시간 60 초
#else
	#define ZT_DryOperTime		(1800)							//	건조 동작 시간 180 초
#endif

#define ZT_NzAutoOperTime	(300)							//	자동 Nozzle 동작 시간 30 초
#define ZT_NzManuOperTime	(1800)							//	수동 Nozzle 동작 시간 180 초
#define ZT_KidsROperTime	(1200)							//	어린이 세정 동작 시간 120 초
#define ZT_KidsDOperTime	(1800)							//	어린이 건조 동작 시간 180 초
#define ZT_SolOffWait		(30)							//	SolValve Off 대기 시간
#define ZT_SolOffWait_2		(40)

#define ZT_WtHighCutThrow	(30)							//	온도 과승으로 물 버림 허용 시간
#define ZT_BuzzerOnOff		(20)
#define ZT_Kids_Timer		(6000)

enum{
	Z_REAR = 1,
	Z_WIDEREAR,
	Z_FRONT,
	Z_AUTO,
	Z_KIDS,
	Z_DRY,
	Z_AUTOFLUSH,
	Z_NACLEAR,
	Z_NMCLEAR,
};

enum{
	Z_SC_MainOperStep00=0,								// 0+1
	Z_SC_MainOperStep10,								// 2+1
	Z_SC_MainOperStep20,								// 3+1
	Z_SC_MainOperStep30,								// 4+1
	Z_SC_MainOperStep40,								// 5+1
	Z_SC_MainOperStep50,								// 6+1
	Z_SC_MainOperStep60,								// 7+1
	//Z_SC_MainOperStep70,								// 8+1
	Z_SC_MainOperStep80,								// 9+1
	Z_SC_MainOperStep90,								// 10+1
	//Z_SC_MainOperStepA0,								// 11+1
};

/*==============================================================================
	Function Definition
==============================================================================*/
EXTERN void OperationInit(void);
EXTERN void Operation_Control(void);
EXTERN void SC_MainOperStep00(void);
EXTERN void SC_MainOperStep05(void);
EXTERN void SC_MainOperStep10(void);
EXTERN void SC_MainOperStep20(void);
EXTERN void SC_MainOperStep30(void);
EXTERN void SC_MainOperStep40(void);
EXTERN void SC_MainOperStep50(void);
EXTERN void SC_MainOperStep60(void);
//EXTERN void SC_MainOperStep70(void);
EXTERN void SC_MainOperStep80(void);
EXTERN void SC_MainOperStep90(void);
//EXTERN void SC_MainOperStepA0(void);

#if(Continue_Mode == 1)
EXTERN void CertiOperStep(void);
#endif

EXTERN u8_t AfterSelfCln(void);
EXTERN u8_t KeyScanService(void);
EXTERN u8_t Massage_Move_Control(u8_t Mode, u8_t Nozzle, u16_t Timer);			
/*==============================================================================
	Variable Definition
==============================================================================*/
EXTERN u8_t M_OPStep;								//	동작 스탭
EXTERN u8_t M_SelClrStep_10;						//00 	: 정지(대기)
EXTERN u8_t M_SelClrStep_20;						//10	: 세정(Rear)
EXTERN u8_t M_SelClrStep_30;						//20	: 와이드 세정(Wide 세정)
EXTERN u8_t M_SelClrStep_40;						//30	: 비데(Front)
EXTERN u8_t M_SelClrStep_50;						//40	: 자동(Auto)
EXTERN u8_t M_SelClrStep_60;						//50	: 어린이(KIDS)
EXTERN u8_t M_SelClrStep_70;						//60	: 건조(Dry)
EXTERN u8_t M_SelClrStep_80;						//70	: 자동 물내림 (AutoFlush)
EXTERN u8_t M_SelClrStep_90;						//80	: Nozzle 자동 청소
//EXTERN u8_t M_SelClrStep_A0;						//80	: Nozzle 자동 청소
EXTERN u8_t M_BeforeSelfcln;						//	동작 전 self cleaning 처리 변수
EXTERN u8_t M_AfterSelfcln;							//	동작 후 self cleaning 처리 변수
EXTERN u8_t M_EcoMode;								// 	절전 모드 
EXTERN u8_t M_AutoOperMode;							//	자동 동작중 처리할 모드
EXTERN u8_t M_AFOnOFFMode;							// 	자동물내림 온오프 


EXTERN BYTE_BIT OperFlag;
	#define F_OperFlag		(OperFlag.byte)			//	동작 신호 flag
	#define F_MoveFlag		(OperFlag.Bit.b0)		//	Move 신호 flag
	#define F_MassageFlag	(OperFlag.Bit.b1)		//	Massage 신호 flag
	#define F_MoveBusy		(OperFlag.Bit.b2)		//	Move 완료 신호 flag
	#define F_MassageBusy	(OperFlag.Bit.b3)		//	Massage 완료 신호 flag

EXTERN BYTE_BIT OperFlag1;
	#define FullHigh_Flag	(OperFlag1.Bit.b0)		//	파워 세정 동작  flag
	#define BeforeullHigh_Flag	(OperFlag1.Bit.b1)		//	파워 세정 동작  flag
	

EXTERN WORD F_KeyData_1;							//	착좌 ON 일때만 동작
	#define f_StopKey		(F_KeyData_1.Bit.b0)	//	정지 Key
//	#define f_EcoKey		(F_KeyData_1.Bit.b1)	//	절전 Key
	#define f_RearKey		(F_KeyData_1.Bit.b2)	//	세정 Key
	#define f_SoftRearKey	(F_KeyData_1.Bit.b3)	//	소프트 세정 Key
	#define f_FrontKey		(F_KeyData_1.Bit.b4)	//	비데 Key
	#define f_WideRearKey	(F_KeyData_1.Bit.b5)	//	와이드 세정 Key
	#define f_KidsKey		(F_KeyData_1.Bit.b6)	//	어린이 Key
	#define f_DryKey		(F_KeyData_1.Bit.b7)	//	건조 Key
	#define f_MassageKey	(F_KeyData_1.Bit.b8)	//	마사지 Key
	#define f_MoveKey		(F_KeyData_1.Bit.b9)	//	무브 Key
	#define f_HighKey		(F_KeyData_1.Bit.b10)	//	수압 강 Key
	#define f_LowKey		(F_KeyData_1.Bit.b11)	//	수압 약 Key
	#define f_NZFKey		(F_KeyData_1.Bit.b12)	//	노즐 전진 Key
	#define f_NZRKey		(F_KeyData_1.Bit.b13)	//	노즐 후진 Key
	#define f_AirPumpKey	(F_KeyData_1.Bit.b14)	//	Air Pump Key
	#define f_AutoKey		(F_KeyData_1.Bit.b15)	//	자동 Key
EXTERN WORD F_KeyData_2;						
	#define f_AF_BigKey		(F_KeyData_2.Bit.b0)	//	물내림 대  Key
	#define f_AF_SmallKey	(F_KeyData_2.Bit.b1)	//	물내림 대  Key
	#define f_NAClearKey	(F_KeyData_2.Bit.b2)	//	노즐 자동 청소 Key	
	#define f_NMClearKey	(F_KeyData_2.Bit.b3)	//	노즐 수동 청소 Key
	#define f_STKey			(F_KeyData_2.Bit.b4)	//	변좌 온도 Key
	#define f_WTKey			(F_KeyData_2.Bit.b5)	//	온수 온도 Key
	#define f_EcoKey		(F_KeyData_2.Bit.b6)	//	절전 Key
	#define f_User1Key		(F_KeyData_2.Bit.b7)	//	User1Key
	#define f_User2Key		(F_KeyData_2.Bit.b8)	//	User2Key
	
EXTERN WORD B_KeyBackUp_1;							//	Key 눌림 상태 저장 변수
	#define fB_StopMode		 (B_KeyBackUp_1.Bit.b0)	//	정지 Key
//	#define fB_EcoMode		 (B_KeyBackUp_1.Bit.b1)	//	절전 Key
	#define fB_RearMode		 (B_KeyBackUp_1.Bit.b2)	//	세정 Key
	#define fB_SoftRearMode	 (B_KeyBackUp_1.Bit.b3)	//	소프트 세정 Key
	#define fB_FrontMode	 (B_KeyBackUp_1.Bit.b4)	//	비데 Key
	#define fB_WideRearMode  (B_KeyBackUp_1.Bit.b5)	//	와이드 세정 Key
	#define fB_KidsMode		 (B_KeyBackUp_1.Bit.b6)	//	어린이 Key
	#define fB_DryMode		 (B_KeyBackUp_1.Bit.b7)	//	건조 Key
	#define fB_MassageMode	 (B_KeyBackUp_1.Bit.b8)	//	마사지 Key
	#define fB_MoveMode		 (B_KeyBackUp_1.Bit.b9)	//	무브 Key
	#define fB_HighMode		 (B_KeyBackUp_1.Bit.b10)//	수압 강 Key
	#define fB_LowMode		 (B_KeyBackUp_1.Bit.b11)//	수압 약 Key
	#define fB_NZFMode		 (B_KeyBackUp_1.Bit.b12)//	노즐 전진 Key
	#define fB_NZRMode		 (B_KeyBackUp_1.Bit.b13)//	노즐 후진 Key
	#define fB_AirPumpMode	 (B_KeyBackUp_1.Bit.b14)//	Air Pump Key
	#define fB_AutoMode		 (B_KeyBackUp_1.Bit.b15)//	자동 Key
EXTERN WORD B_KeyBackUp_2;						
	#define fB_AF_BigMode	 (B_KeyBackUp_2.Bit.b0)	//	물내림 대 Key
	#define fB_AF_SmallMode	 (B_KeyBackUp_2.Bit.b1)	//	물내림 대 Key
	#define fB_NAClearMode	 (B_KeyBackUp_2.Bit.b2)	//	노즐 자동 청소 Key	
	#define fB_NMClearMode	 (B_KeyBackUp_2.Bit.b3)	//	노즐 수동 청소 Key
	#define fB_STMode		 (B_KeyBackUp_2.Bit.b4)	//	변좌 온도 Key
	#define fB_WTMode		 (B_KeyBackUp_2.Bit.b5)	//	온수 온도 Key
	#define fB_EcoMode		 (B_KeyBackUp_2.Bit.b6)	//	절전 Key
	#define f_User1Mode		(F_KeyData_2.Bit.b7)	//	User1Key
	#define f_User2Mode		(F_KeyData_2.Bit.b8)	//	User2Key

/*------ Solenoid Balve ------*/
#define S_SVBitOn				(P0.6=1)			//	Sol 밸브 On
#define S_SVBitOff				(P0.6=0)			//	Sol 밸브 Off
#define S_SVSTATUS				(P0.6)


EXTERN BYTE_BIT F_NozzleCheck;
	#define f_flag		(F_NozzleCheck.byte)		//	motor 움직임 완료 flag
	#define f_flag1		(F_NozzleCheck.Bit.b0)		//	motor 움직임 완료 flag
	#define f_flag2		(F_NozzleCheck.Bit.b1)		//	motor 움직임 완료 flag
	#define f_flag3		(F_NozzleCheck.Bit.b2)		//	motor 움직임 완료 flag
	#define f_flag4		(F_NozzleCheck.Bit.b3)		//	motor 움직임 완료 flag
	#define f_flag5		(F_NozzleCheck.Bit.b4)		//	motor 움직임 완료 flag
	#define f_flag6		(F_NozzleCheck.Bit.b5)		//	motor 움직임 완료 flag
	#define f_flag7		(F_NozzleCheck.Bit.b6)		//	motor 움직임 완료 flag
	#define f_flag8		(F_NozzleCheck.Bit.b7)		//	motor 움직임 완료 flag

	
EXTERN BYTE_BIT F_CleanningKeyflag;
	#define f_CnKeyall	 (F_CleanningKeyflag.byte)	//	노즐 청소 키 눌림 flag
	#define f_CnKeyAuto	 (F_CleanningKeyflag.Bit.b0)//	노즐 청소 키 눌림 flag
	#define f_CnKeyMoto	 (F_CleanningKeyflag.Bit.b1)//	노즐 청소 키 눌림 flag

EXTERN BYTE_BIT F_StatusFlag;
	#define f_Kids_Again						(F_StatusFlag.Bit.b0)
	#define f_Kids_Masking_Move					(F_StatusFlag.Bit.b1)
	#define f_Kids_oper							(F_StatusFlag.Bit.b2)
////////////////////////////////////////////////////////////////////////////////////////
#if(Continue_Mode == 1)

	EXTERN BYTE_BIT F_Continueflag;
		#define f_Continue	   (F_Continueflag.Bit.b0)		//	
		#define f_Cycle_End 	(F_Continueflag.Bit.b1)
		
	EXTERN u8_t M_CertiOperStep;
	EXTERN u8_t Continue_step;
	EXTERN u8_t	T_RestTime;

#endif
////////////////////////////////////////////////////////////////////////////////////////

EXTERN u16_t T_OperTime;									//	동작 시간 타이머
EXTERN u8_t F_Stop;		
EXTERN u8_t F_Remote_OperStop;	
EXTERN u8_t T_SolOffWait;
EXTERN u8_t T_AfterSelfClean;
EXTERN u8_t T_WtHighCutThrow;
EXTERN u8_t T_BuzzerOnOff;							//	입수 온도 과승시 Buzzer 울림
EXTERN u8_t F_FVResetBusy;
EXTERN s8_t D_SelClrfRevision;						//	self cleaning시 nozzle 위치 보정 값
EXTERN u8_t F_NozzleReset;
EXTERN u8_t F_SelfCleaning_END;
EXTERN u16_t T_WtOverTempChk;
EXTERN u8_t B_WtTracOntime;
EXTERN u8_t B_WtTempRevision;
EXTERN u8_t T_FvMoveTimer;
EXTERN u8_t f_SelfTime;
EXTERN u8_t f_DryTurboOper;
EXTERN u16_t T_Kids_Timer;

/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/
