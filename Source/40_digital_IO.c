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


/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		DIGITALIO_C
#include	"header.h"


/****************************************************************************
*	함수   개요 	:	DigitalIO 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	Digital Input,Output 제어 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void DigitalIOInit(void)
{
	/************************************************/
	switch (M_Program){								//	switch(프로그램 모드)
		case 0x00:									//	[0x00:초기화 설정]
			ledStatusCount = 0;
			ledStatusCount1 = 0;
			break;
		case 0x11:									//	[0x11:검사]
			break;
		case 0x22:									//	[0x22:MAIN]
			
			break;
		default:									//	상기 이외 then
			break;
	}
}

/****************************************************************************
*	함수  개요 	:	
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
/*PM  : [0=Output 		/ 1=input] 	*/
/*PU  : [0=not pull-up 	/ 1=pull-up]*/
/*PMC : [0=Digital 		/ 1=Analog] */
void SideKeyScan(void)
{
	switch (KeyStep++){
		case 0:					// SW1,SW3 Scan
			KeyScan[0]=(P4>>2)&0b00000011;
			break;
	
		case 1:
			PM12=(PM12&0b11111110)|0b00000000;	  	   // P12.0 OUTPUT MODE 
			PM4=(PM4&0b00000001)|0b00000001;	  	   // P4.1 OUTPUT MODE / P4.2 OUTPUT MODE / P4.3 OUTPUT MODE	
			P4|=0b0000000;             				   // 
			break;

		case 20:
			LED_COM(0,0);
			LED_SEG(~f_Led1,~f_Led2);					//	비데 LED (F_LED1 = 1; / F_LED2 = 0;)
			LED_COM(0,1);								//	Port P4.1 OFF / P12.0 ON
			break;
			
		case 40:
			LED_COM(0,0);
			LED_SEG(~f_Led3,~f_Led4);					//  세정 LED (F_LED3 = 0; / F_LED4 = 1;)
			LED_COM(0,1);								//	Port P4.1 OFF / P12.0 OFF
			break;
			
		case 60:	
			LED_COM(0,0);
			LED_SEG(~f_Led5,~f_Led6);					//  정지 LED (F_LED5 = 1; / F_LED6 = 0;)
			LED_COM(1,0);								//	Port P4.1 ON / P12.0 OFF
			break;
			
		case 84:		        // LED OFF
			PM4.3 = 1;
			P12&=0b11111110;                       		// P12.0 LOW
			P4=P4&0b11111100;              				// P4.1 LOW / P4.2 HIGH / P4.3 HIGH
			break;

		case 85:			// SW2 Scan Setting
			PM12=(PM12&0b11111110)|0b11111110;          // P12.0 OUTPUT MODE
			P12&=0b11111110;            				// P12.0 LOW
			PM4=PM4&0b00001111;            				// P4.1 INPUT MODE / P4.2 INPUT MODE / P4.3 INPUT MODE
			PU4=(PU4&0b11110001)|0b00001000;            // P4.3 PULL UP
			P4=(P4&0b00000001)|0b00001110;              // P4.1 / P4.2 / P4.3 HIGH
			break;
			
		case 87:			// Key Data Process
			KeyScan[0]|=((P4>>1)&0b00000100);
			if(KeyScan[0]!=KeyScanBack[0]){
				KeyScanBack[0]=KeyScan[0];
				KeyScanTime=0;
			}else{
				if(KeyScanTime!=0xFF){
					if(++KeyScanTime == (KeyChatteringTime*4)){
						KeyScan[1]=(KeyScan[0]^0xFF)&0x07;
						if(KeyScan[1]){
							KeyPress=ON;
							KeyScan[1]|=0x80;
							SideKey_Status(KeyScan[0]);
						}else{
							KeyPress=OFF;
						}
					}
				}
			}
			if(KeyPress) {
				if(KeyPressTime!=0xFFFF) {
					KeyPressTime++;
				}
				if(f_LevelSS == 0){
					if(KeyPressTime == 555){	// 5000 / 9 = 555 (Key scan 주기 9ms)
						if((KeyScan[0] == 0x01)&&(KeyScan[1] == 0x86)){		// 세정 롱키 5초 눌리면 
							SideKey_Status(S_RearLongKey);
						}
						if((KeyScan[0] == 0x05)&&(KeyScan[1] == 0x82)){		// 정지  롱키 5초 눌리면 
							SideKey_Status(S_ManualPairingKey);
							ToneStep = Z_Buzzer_Mode1;						//	Buzzer "단"음
						}
					}
				}
			}else{
				KeyPressTime=0;
			}
			break;
		
		case 88: 		// SW1,SW3 Scan setting
			PM12=PM12&0b11111111;        			  // P12.0 INPUT MODE
			PU12=(PU12&0b11111110)|0b00000001;        // P12.0 PULL UP DISABLE
			PM4=(PM4&0b11110001)|0b00001100;      	  // P4.1 OUTPUT MODE / P4.2 INPUT MODE / P4.3 INPUT MODE
			PU4=(PU4&0b11110001)|0b00001100;          // P4.2 PULL UP / P4.3 PULL UP
			P4=(P4&0b11110001)|0b00001100;            // P4.2 HIGH / P4.3 HIGH
			break;
			
		case 89:
			KeyStep=0;
			break;
	}
}

/****************************************************************************
*	함수  개요 	:	
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Manual_Pair_Oper(void) 
{
	if(F_Key_Manual_Pair_Flag)
	{
		switch(Manual_Pairing_Step)
		{
			case 0x00 : 
				T_Manual_PairingEnable = ZT_Manual_PairingEnable; 	//
				Manual_Pairing_Step = 0x01;
				break;

			case 0x01 :
					S_RF_OnOff = 0;
					S_RF_PairON;
					Manual_Pairing_Step = 0x02; 
					break;
					
			case 0x02 : 
				if(T_Manual_PairingEnable <= 0){
					F_Key_Manual_Pair_Flag = 0;
					S_RF_OnOff = 0;
					S_RF_PairOFF;
					Manual_Pairing_Step = 0x00; 
				}
				break;

			default : 
				Manual_Pairing_Step = 0x00; 
				break;
		}
	}
}
/****************************************************************************
*	함수  개요 	:	Side Key 입력 처리
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/

void SideKey_Status(u8_t Key)
{
	if(M_Program != 0x22){										//	초기화 동작중인 경우 Key 처리 안함
		if(!f_Power_On){			
			switch(Key)
		 	{
			 	case S_RearKey :
					if(++DrainKeyCount == 3){
						M_WtOutputMode = 1;					//	잔수모드, 배수제거 모드 set
						f_Factory_Default = 1;				//   공장 초기화 플래그 
						M_BuzzerOnOff = 1;					// 부저 온
						ToneStep = Z_Buzzer_Mode4;			//	Buzzer "단"음
						DrainKeyCount = 0;
					}
					break;
					
				case S_StopKey :
					if(M_Program != 0x22){						//	제품 초기화 중일때
						f_InitCompletePresure = 1;				//	초기화 강제 완료
					}
					break;
				default : break;
			 }
		}	
		return;												//
	}
	
	 switch(Key)
	 {	
	 	case S_ManualPairingKey : 
			if(F_Key_Manual_Pair_Flag == 0){
				if(f_LevelSS == 0){
					F_Key_Manual_Pair_Flag = ON;
				}
			}
			break;
			
		case S_StopKey:                                     	// 정지키 이면 
			if(M_OPStep > Z_SC_MainOperStep00){
				f_StopKey = 1;									//	stop Key로 인식
				F_MoveFlag = 0;									//	Move flag clr
				if(Stop_Buzcnt == 0){
					ToneStep = Z_Buzzer_Mode2;					//	Buzzer "장"음
					Stop_Buzcnt++;
				}
			}
#if(Continue_Mode == 1)
				f_Continue = 0;
				f_Cycle_End = 0;
				M_CertiOperStep = 0x00;
#endif
			break;

		case S_RearKey:  
			if(f_LevelSS == 1){		//  착좌 on 이고 물내림 동작중이 아니면 
				if(F_WtNotCheckStatus == 0){
	#if(Continue_Mode == 1)
					f_Continue = 1;
					M_CertiOperStep = 0x00;
					f_Cycle_End = 0;
					Continue_step = 1;
					T_RestTime = 0;
					if(B_OperModeBefore != Z_REAR){					//	바로 이전 리모콘 조작 모드가 세정이 아닌 경우
						ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단"음
					}
					
					B_OperModeBefore = Z_REAR;						//	실제 동작 Mode로 진입 하기전 리모콘 조작시 설정값을 적용하기 위한 Buffer
	#else
					if(F_WtNotChecking){
						T_WtCheckTime_3min = ZT_WtCheckTime_3min;	//	수류 미검지 타이머 set
					}
					if(M_OPStep != Z_SC_MainOperStep10){		//	세정 동작 상태가 아니면
						ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
						f_RearKey = 1;							//	세정 Key flag set
						F_MoveFlag = 0;							//	Move flag clr
					}else{										//	세정인 경우
						if(F_MoveFlag == 1){					//	Move인 경우
							F_MoveFlag = 0;						//	Move flag clr
							ToneStep = Z_Buzzer_Mode2;			//	Buzzer "장"음
						}else{									//	Move가 아닌 경우
							F_MoveFlag = 1;						//	Move flag set
							ToneStep = Z_Buzzer_Mode1;			//	Buzzer "단"음
						}
					}
					D_RxRearFvVal = 2;							//  default 수압 3
					D_RxRearNzVal = 2;							//  default 노즐 3
					S_Front_LED_OFF();
					S_Rear_LED();
	#endif
				}else{
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
					T_WtCheckTime_3min = ZT_WtCheckTime_3min;	//	수류 미검지 타이머 set
					S_SVBitOn;							//	Sol Valve On
					Move_Cnt = 0;							//	무브 카운트 클리어 
				}
			}
			break;

		case S_RearLongKey :
			if(M_BuzzerOnOff){							//	Buzzer On인 경우
				M_BuzzerOnOff = 2;						//	Buzzer Off
				ToneStep = Z_Buzzer_Mode2;				//	Buzzer "장"음
			}else{										//	Buzzer Off인 경우
				M_BuzzerOnOff = 1;						//	Buzzer On
				ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
			}
			break;

		case S_FrontKey:                                    	//  비데키이면 
			if(f_LevelSS == 1){		//  착좌 on 이고 물내림 동작중이 아니면
				if(F_WtNotCheckStatus == 0){
					if(M_OPStep != Z_SC_MainOperStep30){			//	비데 동작 상태가 아니면
						ToneStep = Z_Buzzer_Mode1;					//	Buzzer "단"음
						f_FrontKey = 1;								//	비데 Key flag set
						F_MoveFlag = 0;								//	Move flag clr
					}else{
						if(F_MoveFlag == 1){						//	Move인 경우
							F_MoveFlag = 0;							//	Move flag clr
							ToneStep = Z_Buzzer_Mode2;				//	Buzzer "장"음
						}else{										//	Move가 아닌 경우
							F_MoveFlag = 1;							//	Move flag set
							ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
						}
					}
					D_RxFrontFvVal = 2;								//  default 수압 3
					D_RxFrontNzVal = 2;								//  default 수압 3
					S_Rear_LED_OFF();
					S_Front_LED();
				}else{
					ToneStep = Z_Buzzer_Mode1;				//	Buzzer "단"음
					T_WtCheckTime_3min = ZT_WtCheckTime_3min;	//	수류 미검지 타이머 set
					S_SVBitOn;							//	Sol Valve On
					Move_Cnt = 0;							//	무브 카운트 클리어 
				}
			}
			break;

		default : break;
	 }
}

/****************************************************************************
*	함수  개요 	:	수동 페어링 모드 LED 처리
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void LED_Status(void)
{
	ledStatusCount++;
	if (ledStatusCount >= LED_FLASH_NORMAL)
	{
		ledStatusCount = 0;
		S_Stop_LED_OFF();
		S_Rear_LED_OFF();
		S_Toggle_Front_LED();
	}
}
/****************************************************************************
*	함수  개요 	:	페 어링 완료 LED 처리
*----------------------------------------------------------------------------
*	기		능 	:	3회 블링킹 
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void LED_Status_Pair(void)
{
	if (ledStatusCount2++ >= LED_FLASH_NORMAL2)
	{
		ledStatusCount2 = 0;
		if(C_PairLEDCnt++ <= 6){
			S_Stop_LED_OFF();
			S_Front_LED_OFF();	
			S_Toggle_Rear_LED();
			if(C_PairLEDCnt == 6){
				RF_Pair_Success = 0;
				C_PairLEDCnt = 0;
			}
		}
	}
}
/****************************************************************************
*	함수  개요 	:	INITIAL LED 처리
*----------------------------------------------------------------------------
*	기		능 	:	초기화시 RED LED 점멸
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Init_LED_Status(void)
{
	if(M_Program == 0x00){
		
		ledStatusCount1++;
		if (ledStatusCount1 >= LED_FLASH_NORMAL1)
		{
			ledStatusCount1 = 0;
			S_Toggle_Stop_LED();
		}
	}
}
/****************************************************************************
*	함수  개요 	:	
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void LED_Display()
{
	if(f_Power_On && !D_ErrorCode && !F_Key_Manual_Pair_Flag && !RF_Pair_Success){
		if((M_OPStep == Z_SC_MainOperStep00)||(M_OPStep == Z_SC_MainOperStep60)){//정지 중이거나 건조모드시 에코모드 표시
			if(M_EcoMode == 0){
				S_Front_LED_OFF();
				S_Rear_LED();
			}
			else if(M_EcoMode == 1){
				S_Rear_LED_OFF();
				S_Front_LED();
			}
			else{}
		}
		if((M_OPStep == Z_SC_MainOperStep10)||(M_OPStep == Z_SC_MainOperStep20)||(M_OPStep == Z_SC_MainOperStep40)){
			S_Front_LED_OFF();
			S_Rear_LED();
		}else if(M_OPStep == Z_SC_MainOperStep30){
			S_Rear_LED_OFF();
			S_Front_LED();
		}
		else{}
	}
}
/****************************************************************************
*	함수  개요 	:	Error CODE BLINK CNT 처리
*----------------------------------------------------------------------------
*	기		능 	:	
#define WATERTANK_OUTLET_TEMPSENSOR_OPEN 	0x30	//	온수 출수 온도 센서 단선
#define WATERTANK_OUTLET_TEMPSENSOR_OVER	0x31	//	온수 출수 온도 센서 과승
#define WATERTANK_OUTLET_TEMPSENSOR_SHORT	0x32	//	온수 출수 온도 센서 단락
#define WATERTANK_INLET_TEMPSENSOR_OPEN		0x40	//	온수 입수 온도 센서 단선
#define WATERTANK_INLET_TEMPSENSOR_OVER		0x41	//	온수 입수 온도 센서 과승
#define WATERTANK_INLET_TEMPSENSOR_SHORT	0x42	//	온수 입수 온도 센서 단락
#define SEAT_TEMPSENSOR_OPEN				0x20	//	변좌 온도 센서 단선
#define SEAT_TEMPSENSOR_OVER				0x21	//	변좌 온도 센서 과승
#define SEAT_TEMPSENSOR_SHORT				0x22	//	변좌 온도 센서 단락
#define ZEROCROSS_ERROR						0x10	//	Zero Cross Error
#define WATERLEVEL_LOW_ERROR				0x60	//	단수

*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Error_Code_LED_BlinkCnt()
{
	if(D_ErrorCode == 0){
		if(Error_Led_Clear_Cnt == 1){
			S_Stop_LED_OFF();							// led 이전 상태 클리어 
			S_Rear_LED_OFF();
			S_Front_LED_OFF();
			Error_Led_Clear_Cnt = 0;
		}
		return;
	}
	if((F_Key_Manual_Pair_Flag == 0) && (RF_Pair_Success == 0)){ // 메뉴얼 페어링모드가 아니고 페어링 연결 LED 표시 중이 아니면 
		
		if(D_ErrorCode != 0){								//	Error가 발생한 경우
			switch(D_ErrorCode){						//	점멸 횟수 set
				case WATERTANK_OUTLET_TEMPSENSOR_OPEN	:	if((Error_LED_Out(5)) == 1){}break;//	온수 출수 온도 센서 단선
				case WATERTANK_OUTLET_TEMPSENSOR_OVER	:	if(T_error_Time <= 0){
																if((Error_LED_Out(6)) == 1){}	//	온수 출수 온도 센서 과승
															}break;
				case WATERTANK_OUTLET_TEMPSENSOR_SHORT	:	if((Error_LED_Out(7)) == 1){}break;//	온수 출수 온도 센서 단락
				case WATERTANK_INLET_TEMPSENSOR_OPEN	:	if((Error_LED_Out(5)) == 1){}break;//	온수 입수 온도 센서 단선
				case WATERTANK_INLET_TEMPSENSOR_OVER	:	if((Error_LED_Out(6)) == 1){}break;//	온수 입수 온도 센서 과승
				case WATERTANK_INLET_TEMPSENSOR_SHORT	:	if((Error_LED_Out(7)) == 1){}break;//	온수 입수 온도 센서 단락(
				case SEAT_TEMPSENSOR_OPEN				:	if((Error_LED_Out(2)) == 1){}break;//	변좌 온도 센서 단선
				case SEAT_TEMPSENSOR_OVER				:	if((Error_LED_Out(3)) == 1){}break;//	변좌 온도 센서 과승
				case SEAT_TEMPSENSOR_SHORT				:	if((Error_LED_Out(4)) == 1){}break;//	변좌 온도 센서 단락
				//case ZEROCROSS_ERROR					:	if((Error_LED_Out(8)) == 1){}break; //	Zero Cross Error
				case WATERLEVEL_LOW_ERROR				:	if((Error_LED_Out(1)) == 1){}break; //	단수
				default									:	break;
			}
			Error_Led_Clear_Cnt = 1;
		}
	}
}


/****************************************************************************
*	함수  개요 	:	Error LED 출력 
*----------------------------------------------------------------------------
*	기		능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t Error_LED_Out(u8_t ErrMode) // 
{
	u8_t ret;
	
	if(D_ErrorCode != 0){									//	Error가 발생한 경우
	
		switch(Error_Led_Step)
		{
			case 0x00 :
				S_Stop_LED_OFF();							// led 이전 상태 클리어 
				S_Rear_LED_OFF();
				S_Front_LED_OFF();
				Error_Led_Step = 0x01;
				break;
				
			case 0x01 : 
				T_Error_LedOnTime = ZT_Error_LedOnTime;     			// 250ms
				Led_Blk++;
				Error_Led_Step = 0x02;						//
				break;

			case 0x02 :
				switch(ErrMode)
				{
					case 1 :  	// 단수 에러 - 적색 led 온 / 주황색 / 녹색 번갈아가며 점멸
						S_Stop_LED();
						if(Led_Blk == 1){
							S_Rear_LED(); Error_Led_Step = 3;
						}else{
							S_Front_LED(); Led_Blk = 0; Error_Led_Step = 3;
						}
						break;
						
					case 2 :  	// 변좌 온도 센서 단선 - 적색 / 녹색 동시 점멸
						if(Led_Blk == 1){	
							S_Stop_LED(); S_Front_LED(); Error_Led_Step = 3;
						}else{
							S_Stop_LED_OFF(); S_Front_LED_OFF(); Led_Blk = 0; Error_Led_Step = 3;
						}
						break;
						
					case 3 :  	// 변좌 온도 센서 과승  - 적색 / 주황색 / 녹색 동시 점멸 
						if(Led_Blk == 1){	
							S_Stop_LED(); S_Rear_LED(); S_Front_LED(); Error_Led_Step = 3;
						}else{
							S_Stop_LED_OFF(); S_Rear_LED_OFF(); S_Front_LED_OFF(); Led_Blk = 0; Error_Led_Step = 3;
						}
					    break;
						
					case 4 :	// 변좌 온도 센서 쇼트 - 적색 / 주황색 동시 점멸
						if(Led_Blk == 1){	
							S_Stop_LED(); S_Rear_LED(); Error_Led_Step = 3;
						}else{
							S_Stop_LED_OFF(); S_Rear_LED_OFF(); Led_Blk = 0; Error_Led_Step = 3;
						}
						break;
						 
					case 5 :	// 온수 온도 센서 단선 - 적색 led 온 녹색 점멸
						S_Stop_LED();
						if(Led_Blk == 1){	
							S_Front_LED(); Error_Led_Step = 3;
						}else{
							S_Front_LED_OFF(); Led_Blk = 0; Error_Led_Step = 3;
						}
					 	break;
						
					case 6 :	// 온수 온도 센서 과승 - 적색 led 온 주황색 / 녹색 점멸
						S_Stop_LED();
						if(Led_Blk == 1){	
							S_Rear_LED(); S_Front_LED(); Error_Led_Step = 3;
						}else{
							S_Rear_LED_OFF(); S_Front_LED_OFF(); Led_Blk = 0; Error_Led_Step = 3;
						}
						break;
						
					case 7 :	// 온수 온도 센서 쇼트 - 적색 led 온 주황색 점멸
						S_Stop_LED();
						if(Led_Blk == 1){	
							S_Rear_LED(); Error_Led_Step = 3;
						}else{
							S_Rear_LED_OFF(); Led_Blk = 0; Error_Led_Step = 3;
						}
						break;
				}
			break;

			case 0x03 :	
				if(T_Error_LedOnTime == 0){
					Error_Led_Step = 0x04;
				}
				break;
				
			case 0x04 :
				T_Error_LedOnTerm = ZT_Error_LedOnTerm;     // LED OFF TERM 250ms
				Error_Led_Step = 0x05;
				break;

			case 0x05 : 
				if(T_Error_LedOnTerm == 0){                 // LED OFF TERM시간 경과 되면 
					Error_Led_Step = 0x00;                  // 스텝 초기화 
					ret = 1;                                // RETURN 1
				}
				break;

			default : 	
				Error_Led_Step = 0x00; 
			  	break;
		}
	}
	else{
		Error_Led_Step = 0x00; 
	}
	return(ret);
}

