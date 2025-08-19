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

#pragma section @@CODEL subCODEL
/*========================================================================*/
/*		include file                                                      */
/*========================================================================*/
#define		BUZZER_C
#include	"header.h"


/****************************************************************************
*	함수  개요 	:	Buzzer 관련 변수 및 Register 초기화
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void ToneGen_Init(void)
{
	/*------------------------------------------------*/
	switch (M_Program){ 								// 	switch(프로그램모드)
		case 0x00: 										// 	[0x00:HARD안정대기]인 경우
			ToneStep = 0x00;							//	Buzzer 출력 처리 step 초기화
			ToneStep_Sub1 = 0;							//	Buzzer 단음 연속 출력 처리 step 초기화
			BUZZER_OFF;									//	Buzzer OFF
			T_BuzzerOnTime = 0;							//	Buzzer 동작 Timer 초기화
			M_BuzzerOnOff = 1;
			break;
		case 0x11: 										// 	[0x11:TEST MODE]인 경우
			break;
		case 0x22: 										// 	[0x22:MAIN]인 경우
			break;
		default: 										// 	상기 이외
			break;
	}
}

/****************************************************************************
*	함수  개요 	:	Buzzer 출력
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void ToneGen(void)
{
	/*------------------------------------------------*/
	if(M_BuzzerOnOff == 0){					//	Buzzer Off모드인 경우
		return;
	}
	switch(ToneStep){
		case 0x01:					//	Buzzer "단" 음 처리 step
			T_BuzzerOnTime = ZT_BuzzerOnTime;	//	Buzzer 동작 시간 100ms
			BUZZER_ON;				//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x02:					//	Buzzer "장" 음 처리 step
			T_BuzzerOnTime = ZT_BuzzerOffTime;	//	Buzzer 동작 시간 300ms
			BUZZER_ON;				//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x03:					//	Buzzer "물채우기" 음 처리 Step
			T_BuzzerOnTime = ZT_BuzzerWtFillTime;	//	Buzzer 동작 시간 200ms
			BUZZER_ON;				//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x04:					//	Buzzer "Steam" 음 처리
			T_BuzzerOnTime = 40;			//	Buzzer 동작 시간 400ms
			BUZZER_ON;				//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x05:					//	Buzzer "단"음 연속 처리 step
			switch(ToneStep_Sub1){
				case 0x00:			//	Buzzer ON Step
					T_BuzzerOnTime = ZT_BuzzerOnTime;	//	Buzzer 동작 시간 100ms
					BUZZER_ON;		//	4KHz
					ToneStep_Sub1 = 0x01;
					break;
				case 0x01:			//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){	//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;	//	Off 대기 시간 50ms
						BUZZER_OFF;		//	Buzzer OFF
						ToneStep_Sub1 = 0x02;
					}
					break;
				case 0x02:			//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){	//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;		//	4KHz
						ToneStep_Sub1 = 0x03;
					}
					break;
				case 0x03:			//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){	//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;	//	Off 대기 시간 50ms
						BUZZER_OFF;		//	Buzzer OFF
						ToneStep_Sub1 = 0x04;
					}
					break;
				case 0x04:			//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){	//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;		//	4KHz
						ToneStep_Sub1 = 0x05;
					}
					break;
				case 0x05:			//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){	//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;	//	Off 대기 시간 50ms
						BUZZER_OFF;		//	Buzzer OFF
						ToneStep_Sub1 = 0x06;
					}
					break;
				case 0x06:				//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){	//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;		//	4KHz
						ToneStep_Sub1 = 0x00;
						ToneStep = 0xFE;
					}
					break;
				default:				//	상기 이외
					T_BuzzerOnTime = 0;
					BUZZER_OFF;			//	Buzzer OFF
					ToneStep_Sub1 = 0x00;
					ToneStep = 0xFE;
					break;
				}
			break;
		case 0xFE:						//	Buzzer 종료 Step
			if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
				BUZZER_OFF;				//	Buzzer OFF
				
				if(M_BuzzerOnOff == 2){
					M_BuzzerOnOff = 0;
				}
			}
			break;
		default:
			T_BuzzerOnTime = 0;
			BUZZER_OFF;					//	Buzzer OFF
			ToneStep = 0xFE;
			break;
	}
}
/*void ToneGen(void)
{
	
	if(M_BuzzerOnOff == 0){								//	Buzzer Off모드인 경우
		return;
	}
	switch(ToneStep){
		case 0x01:										//	Buzzer "단" 음 처리 step
			T_BuzzerOnTime = ZT_BuzzerOnTime;			//	Buzzer 동작 시간 100ms
			BUZZER_ON;									//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x02:										//	Buzzer "장" 음 처리 step
			T_BuzzerOnTime = ZT_BuzzerOffTime;			//	Buzzer 동작 시간 300ms
			BUZZER_ON;									//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x03:										//	Buzzer "물채우기" 음 처리 Step
			T_BuzzerOnTime = ZT_BuzzerWtFillTime;		//	Buzzer 동작 시간 200ms
			BUZZER_ON;									//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x04:										//	Buzzer "Steam" 음 처리
			T_BuzzerOnTime = 40;						//	Buzzer 동작 시간 400ms
			BUZZER_ON;									//	4KHz
			ToneStep = 0xFE;
			break;
		case 0x05:										//	Buzzer "단"음 4번
			switch(ToneStep_Sub1){
				case 0x00:								//	Buzzer ON Step
					T_BuzzerOnTime = ZT_BuzzerOnTime;	//	Buzzer 동작 시간 100ms
					BUZZER_ON;							//	4KHz
					ToneStep_Sub1 = 0x01;
					break;
				case 0x01:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub1 = 0x02;
					}
					break;
				case 0x02:								//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;						//	4KHz
						ToneStep_Sub1 = 0x03;
					}
					break;
				case 0x03:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub1 = 0x04;
					}
					break;
				case 0x04:								//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;						//	4KHz
						ToneStep_Sub1 = 0x05;
					}
					break;
				case 0x05:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub1 = 0x06;
					}
					break;
				case 0x06:								//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;						//	4KHz
						ToneStep_Sub1 = 0x00;
						ToneStep = 0xFE;
					}
					break;
				default:								//	상기 이외
					T_BuzzerOnTime = 0;
					BUZZER_OFF;							//	Buzzer OFF
					ToneStep_Sub1 = 0x00;
					ToneStep = 0xFE;
					break;
				}
			break;

		case 0x06:										//	Buzzer "단"음 2번
			switch(ToneStep_Sub2){
				case 0x00:								//	Buzzer ON Step
					T_BuzzerOnTime = ZT_BuzzerOnTime;	//	Buzzer 동작 시간 100ms
					BUZZER_ON;							//	4KHz
					ToneStep_Sub2 = 0x01;
					break;
				case 0x01:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub2 = 0x02;
					}
					break;
				case 0x02:								//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;						//	4KHz
						ToneStep_Sub2 = 0x03;
					}
					break;
				case 0x03:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub2 = 0x00;
						ToneStep = 0xFE;
					}
					break;
				default:								//	상기 이외
					T_BuzzerOnTime = 0;
					BUZZER_OFF;							//	Buzzer OFF
					ToneStep_Sub2 = 0x00;
					ToneStep = 0xFE;
					break;
				}
			break;

		case 0x07:										//	Buzzer "단"음 3번 
			switch(ToneStep_Sub3){
				case 0x00:								//	Buzzer ON Step
					T_BuzzerOnTime = ZT_BuzzerOnTime;	//	Buzzer 동작 시간 100ms
					BUZZER_ON;							//	4KHz
					ToneStep_Sub3 = 0x01;
					break;
				case 0x01:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub3 = 0x02;
					}
					break;
				case 0x02:								//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;						//	4KHz
						ToneStep_Sub3 = 0x03;
					}
					break;
				case 0x03:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub3 = 0x04;
					}
					break;
				case 0x04:								//	Buzzer ON Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = ZT_BuzzerOnTime;//	Buzzer 동작 시간 100ms
						BUZZER_ON;						//	4KHz
						ToneStep_Sub3 = 0x05;
					}
					break;
				case 0x05:								//	Buzzer OFF Step
					if(T_BuzzerOnTime <= 0){			//	Buzzer 동작 시간이 종료되면
						T_BuzzerOnTime = 5;				//	Off 대기 시간 50ms
						BUZZER_OFF;						//	Buzzer OFF
						ToneStep_Sub3 = 0x00;
						ToneStep = 0xFE;
					}
					break;
				default:								//	상기 이외
					T_BuzzerOnTime = 0;
					BUZZER_OFF;							//	Buzzer OFF
					ToneStep_Sub3 = 0x00;
					ToneStep = 0xFE;
					break;
				}
			break;
			
		case 0xFE:										//	Buzzer 종료 Step
			if(T_BuzzerOnTime <= 0){					//	Buzzer 동작 시간이 종료되면
				BUZZER_OFF;								//	Buzzer OFF
				
				if(M_BuzzerOnOff == 2){
					M_BuzzerOnOff = 0;
				}
			}
			break;
		default:
			T_BuzzerOnTime = 0;
			BUZZER_OFF;									//	Buzzer OFF
			ToneStep = 0xFE;
			break;
	}
}
*/