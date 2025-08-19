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

#pragma interrupt INTSR2	Uart2_Rx	//수신 인터럽트
#pragma interrupt INTST2	Uart2_Tx	//송신 인터럽트


/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		RFMODULE_C
#include	"header.h"


#define UART2_Rx_Enable()		{			\
									SRIF2 = 0;	/*	clear INTSR0 interrupt flag			*/\
									SRMK2 = 0;	/*	enable INTSR0 interrupt				*/\
								}
#define UART2_Rx_Disable()		{			\
									SRIF2 = 1;	/*	clear INTSR0 interrupt flag			*/\
									SRMK2 = 1;	/*	disable INTSR0 interrupt			*/\
								}
#define UART2_Tx_Enable()		{			\
									STIF2 = 1;	/*	clear INTST0 interrupt flag			*/\
									STMK2 = 0;	/*	enable INTST0 interrupt				*/\
								}
#define UART2_Tx_Disable()		{			\
									STIF2 = 0;	/*	clear INTST0 interrupt flag			*/\
									STMK2 = 1;	/*	disable INTST0 interrupt			*/\
								}

/****************************************************************************
*	함수  개요 	:	RF UART SETTING 초기화
*----------------------------------------------------------------------------
*	기		능 	:	SFR 및 변수 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void RfInit(void)
{
	/*------------------------------------------------*/	
	/* TX 설정 */
	SMR10 = 0x0022U;							//	bit15 (CKS0) = 0 : operation clock CK00
	                                            //	bit2/1 (MD002/001) = 0/1 : uart mode
	                                            //	bit0 (MD000) = 0 : transfer end interrupt
	SCR10 = 0x8097U;							//	bit15 (TXE00) = 1 : tx enabled
												//	bit9/8 (PTC001/000) = 0/0 : no parity
												//	bit7 (DIR00) = 1 : lsb first
												//	bit5/4 (SLC001/000) = 0/1 : 1 stop bit
												//	bit1/0 (DLS001/000) = 1/1 : 8bit data			
//	SDR10 = 0x3200U;							// 	1MHz/50+2 = 19230
	SDR10 = 0x6600U;							// 	1MHz/102+2 = 9600
	SIR10 = 0x0007U;							//	bit2 = 1 : framing error flag clear
												//	bit1 = 1 : parity error flag clear
												//	bit0 = 1 : overrun error flag clear
	/* RX 설정 */
	SMR11 = 0x0122U;							//	bit15 (CKS11) = 0 : operation clock CK00
												//	bit 8 (STS11) = 1 : Valid edge of the RxDq pin
	                                            //	bit2/1 (MD102/101) = 0/1 : uart mode
                                                //	bit0 (MD100) = 0 : transfer end interrupt
	SCR11 = 0x4097U;							//	bit14 (TXE00) = 1 : rx enabled
	                                            //	bit9/8 (PTC001/000) = 0/0 : no parity
	                                            //	bit7 (DIR00) = 1 : lsb first
	                                            //	bit5/4 (SLC001/000) = 0/1 : 1 stop bit
	                                            //	bit1/0 (DLS001/000) = 1/1 : 8bit data
//	SDR11 = 0x3200U;							//  1MHz/50+2 = 19230
	SDR11 = 0x6600U;							//  1MHz/102+2 = 9600
	SIR11 = 0x0007U;							//	bit2 = 1 : framing error flag clear
												//	bit1 = 1 : parity error flag clear
												//	bit0 = 1 : overrun error flag clear
	NFEN1 |= 0x10U;								//	Noise filter ON
	SO1 |= 0x0001U;								//  output level normal
	SOE1 |= 0x0001U;							//  enable UART2 output
	SS1 |= 0x0003U;								//  enable UART2 receive and transmit
}
/****************************************************************************
*	함수  개요 	:	RF 송신 interrupt
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
__interrupt void Uart2_Tx(void)
{
	/*------------------------------------------------*/
	if(f_ISDS_TxInit){
		TXD2 = BO_RfTraData[C_RfTxCount];					//	Data 송신
		C_RfTxCount++;										//	송신 Counter 증가
		if(C_RfTxCount >= RFTxInitPacketLength){				//	13Byte 초과면
			C_RfTxCount = 0;								//	Counter 초기화
			f_Tra_End = 1;									//	송신 완료 Flag set
			f_ISDS_TxInit = 0;
			UART2_Tx_Disable();								//	송신 Interrupt Disable
		}
	}else{
		TXD2 = BO_RfTraData[C_RfTxCount];					//	Data 송신
		C_RfTxCount++;										//	송신 Counter 증가
		if(C_RfTxCount >= RFTxPacketLength){				//	13Byte 초과면
			C_RfTxCount = 0;								//	Counter 초기화
			f_Tra_End = 1;									//	송신 완료 Flag set
			UART2_Tx_Disable();								//	송신 Interrupt Disable
		}
	}
}

/****************************************************************************
*	함수  개요 	:	RF 수신 interrupt
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
__interrupt void Uart2_Rx(void)
{
	u8_t data = 0;
	/*------------------------------------------------*/
	if((SSR11 & 0x0007U) != 0){							//	error 발생한 경우
		data = RXD2;									//	serial data register read
		data = (u8_t)(SSR11 & 0x0067U);					//	serial status register 01 read
		SIR11 = 0x0007U;								//	serial flag clear trigger register 01 set
		C_RfDataCount = 0;
		return;											//	return
	}

	data = RXD2;										//	수신 data read
	
	BI_RfRecData[C_RfDataCount] = data;					// 	수신data buffer에 격납
	
	switch(BI_RfRecData[0]){							//	STX(첫번째 Data) Check
		case RFM_Intial_Check_6B:							//	Rf Modeul Init
		case ModeConvertRX_5B:								//	Mode ConvertRx ?
		case RFData_Receive_BB:							//	Rf Data 수신
		case RFData_Receive_B0:
		case Pairing_Success_B3:							//	Rf Pairing 성공
		case Pairing_Fail_B2:								//	Rf Pairing 실패
		case Remocon_ID_Save_5A:							//	Rf ID 저장
			f_Rec_Start = 1;
			break;
		default:										//	미정의된 Data가 수신되면
			C_RfDataCount = 0;							//	Counter 초기화
			return;										//	return
			break;
	}
	
	C_RfDataCount++;									//	Index Counter 증가
	T_RfRecWaitTime = ZT_RfRecWaitTime;					//	Rf 수신 대기 tiemr 200ms 설정

	if(f_ISDS_RxInit){
		if((C_RfDataCount >= RFRxInitPacketLength)				//	Data length = 13byte
			||(T_RfRecWaitTime <= 0)){						//	or STX 수신 후 200ms 경과된 경우
			f_Rec_End = 1;									//	수신 인터럽트 종료 flag set
			C_RfDataCount = 0;								//	Index Counter 초기화
			UART2_Rx_Disable();								//	수신 인터럽트 Disable
		}	
	}else{
		if((C_RfDataCount >= RFRxPacketLength)				//	Data length = 13byte
			||(T_RfRecWaitTime <= 0)){						//	or STX 수신 후 200ms 경과된 경우
			f_Rec_End = 1;									//	수신 인터럽트 종료 flag set
			C_RfDataCount = 0;								//	Index Counter 초기화
			UART2_Rx_Disable();								//	수신 인터럽트 Disable
		}
	}
}

/****************************************************************************
*	함수  개요 	:	RF 송수신 상태천이
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void RFControl(void)
{
	typedef struct{
		void 	(*exe)(void);							//	이행 조건 함수
	}UARTSEQUENCE;
	
	static const UARTSEQUENCE DT_M_RF_SEQUENCE[] = {
		{M_RF_Uart2_00},								// RF 초기화
		{M_RF_Uart2_10},								// RF 수신 대기
		{M_RF_Uart2_20},								// RF 수신 Data 분석 송신 Data 생성
		{M_RF_Uart2_30},								// RF 송신 완료
	};
	/*------------------------------------------------*/
	DT_M_RF_SEQUENCE[D_Rf_Step].exe();					//	각 Step 호출
}
//
/****************************************************************************
*	함수  개요 	:	RF 각 STEP 초기화
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void RfSet(u8_t step)
{
	u8_t i;
	/*------------------------------------------------*/
	D_Rf_Step = step;
	
	switch(step){
		case Z_M_RF_UART2_00:							//	[00] Rf 초기화
														//	Sfr Refresh
			break;
		case Z_M_RF_UART2_10:							//	[10]step
			for(i=0;i<RFRxPacketLength;i++){			//	수신 buffer 초기화
				BI_RfRecData[i] = 0;					//	수신 buffer 초기화
			}
			f_Rec_Start = 0;
			f_Rec_End = 0;
			f_Tra_End = 0;
			UART2_Rx_Enable();
			break;
		case Z_M_RF_UART2_30:							//	[30]step
			UART2_Tx_Enable();							//	송신 Interrupt Enable
			break;
		default:
			UART2_Rx_Disable();
			UART2_Tx_Disable();							//	송신 Interrupt Disable
			break;
	}
}

/****************************************************************************
*	함수  개요 	:	RF 초기화
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void M_RF_Uart2_00(void)
{
	/*------------------------------------------------*/
	RfSet(Z_M_RF_UART2_10);								//	[10] 수신대기로 이행
}

/****************************************************************************
*	함수  개요 	:	RF 수신 대기
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void M_RF_Uart2_10(void)
{
	u8_t i;
	/*------------------------------------------------*/
	if(f_Rec_End == 1){										//	Data 수신 완료된 경우
		for(i=0;i<RFRxPacketLength;i++){
			DI_RfRecData[i] = BI_RfRecData[i];				//	Interrupt에서 저장된 Data 확정 Buffer로 저장
		}

		if(BI_RfRecData[0] == RFM_Intial_Check_6B){			//  처음 커맨드 8바이트 (1~7)
			D_RxCheckSum = (DI_RfRecData[1]^DI_RfRecData[2]^DI_RfRecData[3]^DI_RfRecData[4]^DI_RfRecData[5]
					^DI_RfRecData[6]^DI_RfRecData[7]);
		}else{												//  M-poject mode 확인후 12바이트 체크섬 ()
			D_RxCheckSum = (DI_RfRecData[1]^DI_RfRecData[2]^DI_RfRecData[3]^DI_RfRecData[4]^DI_RfRecData[5]
					^DI_RfRecData[6]^DI_RfRecData[7]^DI_RfRecData[8]^DI_RfRecData[9]^DI_RfRecData[10]^DI_RfRecData[11]);
		}
															//	수신된 Data CheckSum 계산		
		if(BI_RfRecData[0] == RFM_Intial_Check_6B){
			if(D_RxCheckSum != DI_RfRecData[8]){			//	수신된 Data CheckSum이 다른 경우
				RfSet(Z_M_RF_UART2_10);						//	[10] RF 수신 대기 이행
			}else{
				RfSet(Z_M_RF_UART2_20);						//	[20] 수신 Data 분석 송신 Data 생성 이행
			}
		}else{
			if(D_RxCheckSum != DI_RfRecData[12]){			//	수신된 Data CheckSum이 다른 경우
				RfSet(Z_M_RF_UART2_10);						//	[10] RF 수신 대기 이행
			}else{
				RfSet(Z_M_RF_UART2_20);						//	[20] 수신 Data 분석 송신 Data 생성 이행
			}
		}
		
	}else if(f_Rec_Start == 1){
		if(T_RfRecWaitTime <= 0){
			RfSet(Z_M_RF_UART2_10);						//	[10] Rf 초기화
		}
	}else{	}
}

/****************************************************************************
*	함수  개요 	:	RF 수신 Data 분석 송신 Data 생성
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void M_RF_Uart2_20(void)
{
	u8_t data = 0;
	u8_t flag = 0;
	/*------------------------------------------------*/
	switch(BI_RfRecData[0]){							//	STX(첫번째 Data) Check
		case RFM_Intial_Check_6B:							//	Rf Modeul Init
			if((DI_RfRecData[6] == 0xA0)&&(DI_RfRecData[7] == 0xA5)){
				BO_RfTraData[0] = 0xAA;
				BO_RfTraData[1] = DI_RfRecData[1];
				BO_RfTraData[2] = DI_RfRecData[2];
				BO_RfTraData[3] = DI_RfRecData[3];
				BO_RfTraData[4] = DI_RfRecData[4];
				BO_RfTraData[5] = DI_RfRecData[5];	
				BO_RfTraData[6] = 0xA0;
				BO_RfTraData[7] = 0xA5;	
				f_Init_Command_End = 1;
				flag = 1;									//	remocon에 Data 송신
				f_ISDS_RxInit = 0;							// 
				f_ISDS_TxInit = 1;
			}
			break;
		
		case ModeConvertRX_5B: 
			if((DI_RfRecData[6] == 0xA0)&&(DI_RfRecData[7] == 0xA5)){
				BO_RfTraData[0] = 0x5B;			
				BO_RfTraData[1] = D_RfModuleID[0] = SetData[10];	
				BO_RfTraData[2] = D_RfModuleID[1] = SetData[11];
				BO_RfTraData[3] = D_RfModuleID[2] = SetData[12];	
				BO_RfTraData[4] = D_RfModuleID[3] = SetData[13];	
				BO_RfTraData[5] = D_RfModuleID[4] = SetData[14];
				BO_RfTraData[6] = 0xA0;		
				BO_RfTraData[7] = 0xA5;		
				BO_RfTraData[8] = 0xAA;
				BO_RfTraData[9] = 0x00;		
				BO_RfTraData[10] = 0x00;	
				BO_RfTraData[11] = 0x03;					//	IS-11D 리모컨
				flag = 1;									//	remocon에 Data 송신
			}
			break;
			
		case RFData_Receive_BB:								//	Rf Data 수신 
				BO_RfTraData[0] = 0xB0;						//
				BO_RfTraData[1] = D_RfModuleID[0];
				BO_RfTraData[2] = D_RfModuleID[1];
				BO_RfTraData[3] = D_RfModuleID[2];
				BO_RfTraData[4] = D_RfModuleID[3];
				BO_RfTraData[5] = D_RfModuleID[4];
				BO_RfTraData[6] = 0xA0;		
				BO_RfTraData[7] = 0xA5;		
				BO_RfTraData[8] = 0xAA;
				BO_RfTraData[9] = 0x00;		
				BO_RfTraData[10] = 0x00;	
				BO_RfTraData[11] = 0x00;
				flag = 1;									//	remocon에 Data 송신
				break;	

		case RFData_Receive_B0:
		
			D_RFRxBuff[0] = DI_RfRecData[6];				// 온수/변좌/절전 데이타
			KeyCode[0] = DI_RfRecData[7];
			KeyCode[1] = DI_RfRecData[8];
			
			if(f_LevelSS == 1){
				if(BeforeullHigh_Flag){
					if(D_PowerRearKey){
						FullHigh_Flag = 0;
						BeforeullHigh_Flag = 0;
					}
				}
			}
			
			if((f_LevelSS == 1)||(T_Kids_Timer != 0)||(f_Kids_oper == 1)){	
				if(D_RearKey || D_FrontKey || D_WideRearKey || D_KidsKey){
					if(FullHigh_Flag){	// 파워세정중에 
						Move_Cnt = 1;
						FullHigh_Flag = 0;
					}else if((D_KidsKey) && (Move_Cnt >= 2)){
						Move_Cnt = 2;
					}else{
						if(F_Remote_OperStop){
							Move_Cnt = 1;
							F_Remote_OperStop = 0;
						}else{
							Move_Cnt++;
						}
					}
				}
			}
			KeyIP();
			break;
			
		case Pairing_Success_B3:							//	Rf Pairing 성공
			ToneStep = Z_Buzzer_Mode4;
			T_Manual_PairingEnable = 0;
			F_Key_Manual_Pair_Flag = 0;
			S_RF_PairOFF;									//	수동 페어링 pin high
			RF_Pair_Success = 1;
			Manual_Pairing_Step = 0x00;
			NOP();
			break;
			
		case Pairing_Fail_B2:								//	Rf Pairing 실패
			NOP();
			break;
			
		case Remocon_ID_Save_5A:						//	Rf ID 저장
			D_RfModuleID[0] = DI_RfRecData[1];				//	ID 저장
			D_RfModuleID[1] = DI_RfRecData[2];
			D_RfModuleID[2] = DI_RfRecData[3];
			D_RfModuleID[3] = DI_RfRecData[4];
			D_RfModuleID[4] = DI_RfRecData[5];
			break;
			
		default:										//	미정의된 Data가 수신되면
			C_RfDataCount = 0;							//	Counter 초기화
			return;										//	return
			break;
	}

	if(flag == 1){
		if(f_Init_Command_End){
			BO_RfTraData[8] = BO_RfTraData[0]^BO_RfTraData[1]^BO_RfTraData[2]^BO_RfTraData[3]^BO_RfTraData[4]^BO_RfTraData[5]^BO_RfTraData[6]
						   ^BO_RfTraData[7];
			f_Init_Command_End = 0;
		}else{
			BO_RfTraData[12] = BO_RfTraData[1]^BO_RfTraData[2]^BO_RfTraData[3]^BO_RfTraData[4]^BO_RfTraData[5]^BO_RfTraData[6]
						   ^BO_RfTraData[7]^BO_RfTraData[8]^BO_RfTraData[9]^BO_RfTraData[10]^BO_RfTraData[11];
		}
														//	checksum
		TXD2 = BO_RfTraData[C_RfTxCount++];				//	Tx interrupt 개시
		RfSet(Z_M_RF_UART2_30);							//	송신 완료 대기 step 이행
	}else{
		RfSet(Z_M_RF_UART2_10);							//	수신 대기 step 이행
	}
}

/****************************************************************************
*	함수  개요 	:	RF 송신완료
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void M_RF_Uart2_30(void)
{
	/*------------------------------------------------*/
	if(f_Tra_End == 1){									//	송신 완료되면
		RfSet(Z_M_RF_UART2_10);							//	수신 대기 Step으로 이행
	}
}

/****************************************************************************
*	함수  개요 	:	수신 Data 처리
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void KeyIP(void)
{
	u8_t data = 0;
	
/* 절전 상태 Check */
	data = (D_RFRxBuff[0]&0x80) >> 7;					//	절전 Mode 여부 Check
	if(data == 1)	M_EcoMode = 1;						//	절전 Mode인 경우
	//else if(data == 2)	M_EcoMode = 2;					//	슈퍼 절전 Mode인 경우
	else			M_EcoMode = 0;						//	절전 Mode가 아닌 경우
	
/* 정지 KEY */
	if(D_StopKey == 1){									//	Remocon에서 [정지] Key가 눌린 경우
		if(M_Program != 0x22){							//	제품 초기화 중일때
			f_InitCompletePresure = 1;					//	초기화 강제 완료
		}else{
			if(M_OPStep > Z_SC_MainOperStep00){			//	[정지] 상태가 아니고,
				f_StopKey = 1;							//	정지 flag set
				F_Remote_OperStop = 1;
				Move_Cnt = 0;							//	무브 카운트 클리어 
				FullHigh_Flag = OFF;					//	파워세정 off
				f_Kids_oper = 0;
				D_RxKidsFvVal_Backup = D_RxKidsFvVal = 0;							//  1단 수압
				D_RxKidsNzVal = 4;							//  5단 노즐
				BeforeullHigh_Flag = 0;
#if(Continue_Mode == 1)
				f_Continue = 0;
				f_Cycle_End = 0;
				M_CertiOperStep = 0x00;
#endif
				
				if(F_Stop == 0){
					ToneStep = Z_Buzzer_Mode2;			//	Buzzer "장"음
					F_Stop = 1;
				}
				
				B_OperModeBefore = 0x00;				//	사전 동작 buffer clr
				D_RxRearFvVal = D_RxRearFvVal_Backup;
				D_RxSeatTempSetVal = (D_RFRxBuff[0]&0x0C)>>2;
				D_RxWtTemSetVal = (D_RFRxBuff[0]&0x03);
			}
		}

/* 절전 KEY */
	}else if(D_EcoKey == 1){							//	Remocon에서 [절전] Key가 눌린 경우
		f_EcoKey = 1;
		F_Stop = 0;
		if((D_RFRxBuff[0]&0x80) == 0x00){				//	Normal
			M_EcoMode = 0;
			ToneStep = Z_Buzzer_Mode2;					//	Buzzer "장"음
		}else if((D_RFRxBuff[0]&0x80) == 0x80){			//	Save
			M_EcoMode = 1;
			ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단"음
		}else{	}
		
/* 세정 KEY */
	}else if(D_RearKey == 1){							//	Remocon에서 [세정] Key가 눌린 경우
		if(f_LevelSS == 1){								//	착좌 ON이고 물내림 동작중이 아니면 
			if(F_WtNotCheckStatus == 0){
				f_RearKey = 1;
				F_Stop = 0;
				FullHigh_Flag = OFF;						//	파워세정 off
				if((B_OperModeBefore == Z_WIDEREAR) || (B_OperModeBefore == Z_FRONT) || (B_OperModeBefore == Z_KIDS)){	
					Move_Cnt = 1;
				}
				if(BeforeullHigh_Flag){
					Move_Cnt = 2;
					BeforeullHigh_Flag = 0;
				}
		#if(Continue_Mode == 1)
				f_Continue = 1;
				M_CertiOperStep = 0x00;
				f_Cycle_End = 0;
				Continue_step = 1;
				T_RestTime = 0;
		#endif		
				if(Move_Cnt == 2){
					F_MoveFlag = 1;
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단" 음
				}else if(Move_Cnt == 3){
					Move_Cnt = 1;
					F_MoveFlag = 0;
					if(F_Remote_OperStop == 1){             // 정지키 안눌르고 동작시간 다되어 종료 된경우 이후 동작 부저 단음 
						ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단 " 음
						F_Remote_OperStop = 0;
					}else{
						ToneStep = Z_Buzzer_Mode2;				//	Buzzer "장" 음
					}
				}else{
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단" 음
				}
				
				if(B_OperModeBefore != Z_REAR){				//	바로 이전 리모콘 조작 모드가 세정이 아닌 경우
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
				}		
				B_OperModeBefore = Z_REAR;					//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer
		#if(Continue_Mode == 0)			
				if(M_EcoMode == 1){							//	절전모드이면 
					D_RxRearFvVal = 1;						//  수압 2단
				}else{
					D_RxRearFvVal = D_RxRearFvVal_Backup;
				}
				D_RxRearNzVal = D_RxRearNzVal;
				D_RxSeatTempSetVal = (D_RFRxBuff[0]&0x0C)>>2;
				D_RxWtTemSetVal = (D_RFRxBuff[0]&0x03);
		#endif
			}else{
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
				T_WtCheckTime_3min = ZT_WtCheckTime_3min;	//	수류 미검지 타이머 set
				S_SVBitOn;							//	Sol Valve On
				Move_Cnt = 0;	
			}
		}
/* 비데 KEY */
	}else if(D_FrontKey == 1){							//	Remocon에서 [비데] Key가 눌린 경우
		if(f_LevelSS == 1){								//	착좌 ON이고 물내림 동작중이 아니면 
			if(F_WtNotCheckStatus == 0){
				f_FrontKey = 1;
				F_Stop = 0;
				FullHigh_Flag = OFF;						//	파워세정 off
				if((B_OperModeBefore == Z_REAR) || (B_OperModeBefore == Z_WIDEREAR) || (B_OperModeBefore == Z_KIDS)){	
					Move_Cnt = 1;
				}
				if(Move_Cnt == 2){
					F_MoveFlag = 1;
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단" 음
				}else if(Move_Cnt == 3){
					Move_Cnt = 1;
					F_MoveFlag = 0;
					if(F_Remote_OperStop == 1){             // 정지키 안눌르고 동작시간 다되어 종료 된경우 이후 동작 부저 단음 
						ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단 " 음
						F_Remote_OperStop = 0;
					}else{
						ToneStep = Z_Buzzer_Mode2;				//	Buzzer "장" 음
					}
				}else{
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단" 음
				}

				if(B_OperModeBefore != Z_FRONT){			//	바로 이전 리모콘 조작 모드가 세정이 아닌 경우
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
				}
				
				B_OperModeBefore = Z_FRONT;					//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer
	#if(Continue_Mode == 0)			
				if(M_EcoMode == 1){							//	절전모드이면 
					D_RxFrontFvVal = 1;						//	수압 2단
				}else{
					D_RxFrontFvVal = D_RxFrontFvVal_Backup;
				}
				D_RxFrontNzVal = D_RxFrontNzVal;
				D_RxSeatTempSetVal = (D_RFRxBuff[0]&0x0C)>>2;
				D_RxWtTemSetVal = (D_RFRxBuff[0]&0x03);
	#endif
		}else{
			ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
			T_WtCheckTime_3min = ZT_WtCheckTime_3min;	//	수류 미검지 타이머 set
			S_SVBitOn;							//	Sol Valve On
			Move_Cnt = 0;	
		}
	}
		
/* 와이드 세정 KEY */
	}else if(D_WideRearKey == 1){						//	Remocon에서 [와이드 세정] Key가 눌린 경우
		if(M_Program != 0x22){							//	제품 초기화 중일때
			if(++DrainKeyCount == 3){					//  와이드 세정 버튼 3번 눌리면 
				M_WtOutputMode = 1;						//	잔수모드, 배수제거 모드 set
				f_Factory_Default = 1;				//   공장 초기화 플래그 
				ToneStep = Z_Buzzer_Mode4;				//	Buzzer "단"음
				DrainKeyCount = 0;
			}
		}else{
			if(f_LevelSS == 1){							//	착좌 ON이고 물내림 동작중이 아니면 
				f_WideRearKey = 1;
				F_Stop = 0;
				FullHigh_Flag = OFF;						//	파워세정 off
				if((B_OperModeBefore == Z_REAR) || (B_OperModeBefore == Z_FRONT) || (B_OperModeBefore == Z_KIDS)){	
					Move_Cnt = 1;
				}
				if(Move_Cnt == 2){
					F_MoveFlag = 1;
					ToneStep = Z_Buzzer_Mode1;			//	Buzzer "단" 음
				}else if(Move_Cnt == 3){
					Move_Cnt = 1;
					F_MoveFlag = 0;
					if(F_Remote_OperStop == 1){         // 정지키 안눌르고 동작시간 다되어 종료 된경우 이후 동작 부저 단음 
						ToneStep = Z_Buzzer_Mode1;		//	Buzzer "단 " 음
						F_Remote_OperStop = 0;
					}else{
						ToneStep = Z_Buzzer_Mode2;		//	Buzzer "장" 음
					}
				}else{
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단" 음
				}

				if(B_OperModeBefore != Z_WIDEREAR){		//	바로 이전 리모콘 조작 모드가 와이드 세정이 아닌 경우
					ToneStep = Z_Buzzer_Mode1;			//	Buzzer "단"음
				}
				
				B_OperModeBefore = Z_WIDEREAR;			//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer
#if(Continue_Mode == 0)		
				if(M_EcoMode == 1){						//	절전모드이면 
					D_RxWideRearFvVal = 1;				//	수압2단 
				}else{
					D_RxWideRearFvVal = D_RxWideRearFvVal_Backup;
				}
				D_RxWideRearNzVal = D_RxWideRearNzVal;
				D_RxSeatTempSetVal = (D_RFRxBuff[0]&0x0C)>>2;
				D_RxWtTemSetVal = (D_RFRxBuff[0]&0x03);
#endif
			}
		}
/* 파워 세정  KEY */
	}else if(D_PowerRearKey == 1){						//  파워 세정키가 눌리면 
		if(f_LevelSS == 1){								//  착좌 온이면 
			f_RearKey = 1;
			F_Stop = 0;
			Move_Cnt = 1;								//  파워세정 동작중 세정 버튼 눌릴시 무브 진행 위해
			F_Remote_OperStop = 0;
			if(FullHigh_Flag){							//  파워세정 중이면 
				FullHigh_Flag = OFF;					//	파워세정 off
				D_RxRearFvVal = D_RxRearFvVal_Backup;	//  기존 세정 수압 설정으로 복귀 
				BeforeullHigh_Flag = 1;
				ToneStep = Z_Buzzer_Mode2;				//	Buzzer "장" 음
			}
			else{										//  파워 세정중이 아니면 
				FullHigh_Flag = ON;						//  파워세정 플래그 온  
				D_RxPowerRearFvVal = 5;					//	파워 세정 수압 설정  6단 
				D_RxRearFvVal_Backup = D_RxRearFvVal;	//	이전 세정 수압 백업 
				D_RxRearFvVal = D_RxPowerRearFvVal;		//  파워 세정
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
			}
			B_OperModeBefore = Z_REAR;					//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer	
			D_RxRearNzVal = D_RxRearNzVal;
			D_RxSeatTempSetVal = (D_RFRxBuff[0]&0x0C)>>2;
			D_RxWtTemSetVal = (D_RFRxBuff[0]&0x03);
		}
/* 자동(Auto) KEY */
	}else if(D_AutoKey == 1){
		if(f_LevelSS == 1){											//	착좌 ON이고 물내림 동작중이 아니면 
			if(((M_AutoOperMode == 0) && (B_OperModeBefore != Z_AUTO))||(B_OperModeBefore == Z_FRONT)){		//	@002: 자동 동작 상태가 아닌 경우
				ToneStep = Z_Buzzer_Mode1;							//	Buzzer "단"음
				f_AutoKey = 1;										//	Auto Key
				
				if(B_OperModeBefore == Z_WIDEREAR){
					F_MoveFlag = 0;	
				}
				B_OperModeBefore = Z_AUTO;							//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer
				F_Stop = 0;
			}
		}
	}
/* 어린이 KEY */
else if(D_KidsKey == 1){								//	Remocon에서 [어린이] Key가 눌린 경우
		if((f_LevelSS == 1)||(T_Kids_Timer != 0)||(f_Kids_oper == 1)){	
			
				f_KidsKey = 1;								//	어린이 Key On으로 인식
				f_Kids_oper = 1;
				if(f_Kids_Masking_Move){
					F_MoveFlag = 0;								//  Move인 경우 flag set
					f_Kids_Masking_Move = 0;
				}else{
					F_MoveFlag = 1;								//  Move인 경우 flag set
				}
				F_Stop = 0;
				if((M_OPStep == Z_SC_MainOperStep50)&&(M_SelClrStep_50 <= 0x03)){		//	어린이 동작 중
					
					if(Move_Cnt == 2){
						Move_Cnt = 0;
						F_MoveFlag = 0;
						if(F_Remote_OperStop == 1){             		// 정지키 안눌르고 동작시간 다되어 종료 된경우 이후 동작 부저 단음 
							ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단 " 음
							F_Remote_OperStop = 0;
						}else{
							ToneStep = Z_Buzzer_Mode2;					//	Buzzer "장" 음
						}
					}else if(Move_Cnt == 1){
						F_MoveFlag = 1;
						ToneStep = Z_Buzzer_Mode1;						//	Buzzer "단" 음
					}else{}
					return;
				}
				
				if(M_SelClrStep_50 >= 0x03){						//  어린이 건조모드중 어린이 키 눌리면 재실행 하기 위함
					F_OperFlag = 0;									//	Massage, Move 동작 flag set
					M_SelClrStep_50 = 0x06;							//	세정 종료 스탭 이행
					M_BeforeSelfcln = 0x00;							//	동작전 self cleanning step 초기화
					f_StopKey = 1;									//	정지 flag set
					Move_Cnt = 0;									//	무브 카운트 클리어
					f_Kids_Again = 1;
				}
					
				ToneStep = Z_Buzzer_Mode1;
				B_OperModeBefore = Z_KIDS;					//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer
				D_RxKidsFvVal = D_RxKidsFvVal_Backup;							//  1단 수압
				D_RxKidsNzVal = D_RxKidsNzVal;							//  5단 노즐
				D_RxSeatTempSetVal = (D_RFRxBuff[0]&0x0C)>>2;
				D_RxWtTemSetVal = (D_RFRxBuff[0]&0x03);
			
		}
/* 건조 KEY */
	}else if(D_DryKey == 1){								//	Remocon에서 [건조] Key가 눌린 경우
		if(f_LevelSS == 1){									//	착좌 ON인 경우
			if(M_SelClrStep_50 <= 0x03){					//  어린이 모드 건조 동작중이 아니면 건조 동작 어린이 건조 동작시 건조 유지하기 위해

				f_DryKey = 1;								//	건조 Key On으로 인식
				F_Stop = 0;
				if((B_OperModeBefore == Z_REAR) || (B_OperModeBefore == Z_WIDEREAR) 
				   ||(B_OperModeBefore == Z_FRONT) || (B_OperModeBefore == Z_KIDS)){	
					Move_Cnt = 0;
				}
	#if(Continue_Mode == 0)	
				D_RxDryTempVal = (D_RFRxBuff[0]&0x07);		//	@001: Dry 온도(Turbo/Normal 구분 없음 Only Turbo 동작 적용)
				//D_RxDryFanVal = (D_RFRxBuff[1]&0x80)>>7;	//	Fan 회전수(0:Normal,1:Turbo)
				D_RxDryArmVal = 4;							//	건조 Nozzle 위치고정
	#endif
	#if(Dry_Mode == 0)	// 터보 only
				D_RxDryFanVal = 1;			
	#endif
	#if (Dry_Mode == 1)	// 일반 / 터보 모드 
				if(D_RxDryFanVal == 0){
					ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단"음
					D_RxDryFanVal = 1;
				}else{
					if(f_DryTurboOper == 1){
						ToneStep = Z_Buzzer_Mode2;				//	Buzzer "장" 음
						D_RxDryFanVal = 0;
					}
				}
	#endif
				if(B_OperModeBefore != Z_DRY){				//	바로 이전 리모콘 조작 모드가 드라이  아닌 경우
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
				}
				B_OperModeBefore = Z_DRY;					//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer
			}
		}
/* 노즐청소  KEY */
	}else if(D_NAClearKey == 1){
		if(f_LevelSS == 0){								//	착좌 OFF인 경우
			f_NAClearKey = 1;							//	수동 Nozzle 청소
			ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단"음
			B_OperModeBefore = Z_NACLEAR;
		}
/* 변좌 온도 KEY */
	}else if(D_STKey == 1){								//	Remocon에서 [변좌 온도] Key가 눌린 경우
		if(((D_ErrorCode < 0x20)||(D_ErrorCode > 0x22))){	
			D_RxSeatTempSetVal = (D_RFRxBuff[0]&0x0C)>>2;
			if(D_RxSeatTempSetVal == 0){				//	변좌 온도 OFF 일때
				ToneStep = Z_Buzzer_Mode2;				//	Buzzer OFF
			}else{										//	변좌 온도 ON 일때
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer ON
			}
		}
/* 온수 온도 KEY */
	}else if(D_WTKey == 1){								//	Remocon에서 [온수 온도] Key가 눌린 경우
		if((D_AdcAve[2] < 1000)&&(D_WaterOutTemp < 450)&&(D_AdcAve[2] > 50)
			&&(D_AdcAve[1] < 1000)&&(D_WaterInTemp < 450)&&(D_AdcAve[1] > 50)&&(F_WtNotCheckStatus == 0)){
			D_RxWtTemSetVal = (D_RFRxBuff[0]&0x03);
			if(D_RxWtTemSetVal == 0){					//	온수 온도 OFF 일때
				ToneStep = Z_Buzzer_Mode2;				//	Buzzer OFF
			}else{										//	온수 온도 ON 일때
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer ON
			}
		}
/* 마사지 KEY */
	}else if(D_MassageKey == 1){						//	Remocon에서 [마사지] Key가 눌린 경우
		if((f_LevelSS == 1)||(f_Kids_oper == 1)){							//	착좌 ON인 경우
			if((M_SelClrStep_10 == 0x01)||(M_SelClrStep_20 == 0x01)||(M_SelClrStep_30 == 0x01)||(M_SelClrStep_40 == 0x01)
			||(M_SelClrStep_50 == 0x01)){
				F_Stop = 0;
				if((B_OperModeBefore != Z_DRY)){			//if((B_OperModeBefore >= 0x01)&&(B_OperModeBefore <= 0x05))
															//	세정, 비데, 와이드 세정, 어린이 동작시에만 Massage Key가 적용됨
					if(F_MassageFlag){
						F_MassageFlag = OFF;
						ToneStep = Z_Buzzer_Mode2;			//	Buzzer OFF
					}else{
						F_MassageFlag = ON;
						ToneStep = Z_Buzzer_Mode1;			//	Buzzer ON
					}
				}
			}
		}
	}
/* 노즐 전 KEY */			
	else if(D_NZFKey == 1){							//	Remocon에서 [노즐 전] Key가 눌린 경우
		if(f_LevelSS == 0){								//	착좌 OFF
			if((M_OPStep != 0x08)&&(!f_Kids_oper)){					//  이전상태가 수동 노즐청소 동작이 아니면 
				f_NMClearKey = 1;						//	수동 Nozzle 청소
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
				B_OperModeBefore = Z_NMCLEAR;
			}
			if(f_Kids_oper){
				SubKey();
			}
		}else{											//	착좌 ON 일때
			SubKey();
		}
/* 노즐 후 KEY */
	}else if(D_NZRKey == 1){							//	Remocon에서 [노즐 후] Key가 눌린 경우								
		if(f_LevelSS == 0){								//	착좌 OFF
			if((M_OPStep != 0x08)&&(!f_Kids_oper)){					//  이전상태가 수동 노즐청소 동작이 아니면 
				f_NMClearKey = 1;						//	수동 Nozzle 청소
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
				B_OperModeBefore = Z_NMCLEAR;
			}
			if(f_Kids_oper){
				SubKey();
			}
		}else{											//	착좌 ON 일때
			SubKey();
		}
/* 수압 강 KEY */
	}else if((D_HighKey == 1) && (!FullHigh_Flag)){		//	파워세정중이 아니고 Remocon에서 [수압 강] Key가 눌린 경우
		SubKey();	
/* 수압 약 KEY */
	}else if((D_LowKey == 1) && (!FullHigh_Flag)){		//	파워세정중이 아니고 Remocon에서 [수압 약] Key가 눌린 경우
		SubKey();
	}/*else if(D_User1SetKey == 1){			/* USER 1 KEY 
		f_User1_Oper = 1;
		F_Stop = 0;
		if(fB_RearMode == 1){
			D_RxRearFvVal = (D_RFRxBuff[0]&0x07);
			D_RxRearNzVal = (D_RFRxBuff[0]&0x70)>>4;
		}else if(fB_FrontMode == 1){
			D_RxFrontFvVal = (D_RFRxBuff[0]&0x07);
			D_RxFrontNzVal = (D_RFRxBuff[0]&0x70)>>4;
		}else if(fB_WideRearMode == 1){
			D_RxWideRearFvVal = (D_RFRxBuff[0]&0x07);
			D_RxWideRearNzVal = (D_RFRxBuff[0]&0x70)>>4;	
		}else{}
		ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단"음
	
	}else if(D_User2SetKey == 1){					/* USER 2 KEY 
		f_User2_Oper = 1;
		F_Stop = 0;
		if(fB_RearMode == 1){
			D_RxRearFvVal = (D_RFRxBuff[0]&0x07);
			D_RxRearNzVal = (D_RFRxBuff[0]&0x70)>>4;
		}else if(fB_FrontMode == 1){
			D_RxFrontFvVal = (D_RFRxBuff[0]&0x07);
			D_RxFrontNzVal = (D_RFRxBuff[0]&0x70)>>4;
		}else if(fB_WideRearMode == 1){
			D_RxWideRearFvVal = (D_RFRxBuff[0]&0x07);
			D_RxWideRearNzVal = (D_RFRxBuff[0]&0x70)>>4;	
		}else{}
		ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단"음
	}*/
	else{}

}

/****************************************************************************
*	함수  개요 	:	강,약, 전, 후 키 처리 
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SubKey(void)
{
	/*------------------------------------------------*/
	if(M_OPStep != Z_SC_MainOperStep00){							// 정지중이 아니면
		if(B_OperModeBefore == Z_REAR){								// 세정 동작중
			if(D_HighKey){
				if(D_RxRearFvVal++ < 4){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxRearFvVal = 4;}	
			}else if(D_LowKey){
				if(D_RxRearFvVal-- > 0){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxRearFvVal = 0;}
			}else if(D_NZFKey){
				if(D_RxRearNzVal++ < 4){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxRearNzVal = 4;}
			}else if(D_NZRKey){
				if(D_RxRearNzVal-- > 0){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxRearNzVal = 0;}
			}else{	}
			D_RxRearFvVal_Backup = D_RxRearFvVal;
		}else if(B_OperModeBefore == Z_KIDS){						// 	어린이 동작중
			if(D_HighKey){
				if(D_RxKidsFvVal++ < 4){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxKidsFvVal = 4;}	
			}else if(D_LowKey){
				if(D_RxKidsFvVal-- > 0){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxKidsFvVal = 0;}	
			}else if(D_NZFKey){
				if(D_RxKidsNzVal++ < 4){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxKidsNzVal = 4;}
			}else if(D_NZRKey){
				if(D_RxKidsNzVal-- > 0){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxKidsNzVal = 0;}
			}else{	}
			D_RxKidsFvVal_Backup = D_RxKidsFvVal;
		}else if(B_OperModeBefore == Z_FRONT){						// 비데 동작중
			if(D_HighKey){
				if(D_RxFrontFvVal++ < 4){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxFrontFvVal = 4;}	
			}else if(D_LowKey){
				if(D_RxFrontFvVal-- > 0){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxFrontFvVal = 0;}	
			}else if(D_NZFKey){
				if(D_RxFrontNzVal++ < 4){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxFrontNzVal = 4;}	
			}else if(D_NZRKey){
				if(D_RxFrontNzVal-- > 0){ToneStep = Z_Buzzer_Mode1;}	//	Buzzer On
				else{D_RxFrontNzVal = 0;}
			}else{	}
			D_RxFrontFvVal_Backup = D_RxFrontFvVal;
		}else if(B_OperModeBefore == Z_WIDEREAR){					// 와이드 세정 동작중
			if(D_HighKey){
				if(D_RxWideRearFvVal++ < 4){ToneStep = Z_Buzzer_Mode1;}//	Buzzer On
				else{D_RxWideRearFvVal = 4;}	
			}else if(D_LowKey){
				if(D_RxWideRearFvVal-- > 0){ToneStep = Z_Buzzer_Mode1;}//	Buzzer On
				else{D_RxWideRearFvVal = 0;}	
			}else if(D_NZFKey){
				if(D_RxWideRearNzVal++ < 4){ToneStep = Z_Buzzer_Mode1;}//	Buzzer On
				else{D_RxWideRearNzVal = 4;}	
			}else if(D_NZRKey){
				if(D_RxWideRearNzVal-- > 0){ToneStep = Z_Buzzer_Mode1;}//	Buzzer On
				else{D_RxWideRearNzVal = 0;}	
			}else{	}
			D_RxWideRearFvVal_Backup = D_RxWideRearFvVal;
		}/*else if(B_OperModeBefore == Z_DRY){						// 건조 동작중
				if(D_HighKey){
					if(D_RxDryTempVal < 4)	ToneStep = Z_Buzzer_Mode1;	//	Buzzer On
					D_RxDryTempVal = D_RFRxBuff[0]&0x07;
				}else if(D_LowKey){
					if(D_RxDryTempVal > 0)	ToneStep = Z_Buzzer_Mode1;	//	Buzzer On
					D_RxDryTempVal = D_RFRxBuff[0]&0x07;	
				}else{	}
		}*/else{	}
	}
}

#if(Continue_Mode == 1)

/****************************************************************************
*	함수   개요 	:	0xA0 CERTIFICATE
*----------------------------------------------------------------------------
*	기	    능 	:	연속동작 용 
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void CertiOperStep(void)
{
	/*------------------------------------------------*/
	if(f_Continue == 0){
		return;
	}
	if(f_Continue == 1){	//
		
		switch(M_CertiOperStep){
			case 0x00 : 
				if(Continue_step == 1){
					f_WideRearKey = 0;
					f_FrontKey = 0;	
					f_RearKey = 1;
					F_MoveFlag = 1;
					F_MassageFlag = ON;
					D_RxRearNzVal = 4;
					D_RxRearFvVal = 4;
					M_CertiOperStep = 0x01;
				}
				break;
				
			case 0x01 : 
				if(Continue_step == 2){
					f_WideRearKey = 0;
					f_RearKey = 0;
					f_FrontKey = 1;	
					F_MoveFlag = 1;
					F_MassageFlag = ON;
					D_RxFrontNzVal = 4;
					D_RxFrontFvVal = 4;
					M_CertiOperStep = 0x02;
				}
				break;

			case 0x02 : 
				if(Continue_step == 3){
					f_RearKey = 0;
					f_FrontKey = 0;	
					f_WideRearKey = 1;
					F_MoveFlag = 1;
					F_MassageFlag = ON;
					D_RxWideRearFvVal = 4;
					D_RxWideRearNzVal = 4;
					M_CertiOperStep = 0x03;
				}
				break;
				
			case 0x03 : 
				if(Continue_step == 4){	
					f_WideRearKey = 0;
					f_DryKey = 1;
					D_RxDryFanVal = 1;
					D_RxDryTempVal = 4;
					D_RxDryArmVal = 4;	
					M_CertiOperStep = 0x04;
				}
				break;
				
			case 0x04 : 
				if(f_Cycle_End == 1){
					T_RestTime = ZT_RestTime;
					f_Cycle_End = 0;
					M_CertiOperStep = 0x05;
				}
				break;
				
			case 0x05 : 
				if(T_RestTime <= 0){
					Continue_step = 1;
					M_CertiOperStep = 0x00;
				}
				break;

			default : 
				f_RearKey = 0;
				f_FrontKey = 0;
				f_WideRearKey = 0;
				T_RestTime = 0;
				f_Cycle_End = 0;
				M_CertiOperStep = 0x00;
			break;
		}
	}
}
#endif
