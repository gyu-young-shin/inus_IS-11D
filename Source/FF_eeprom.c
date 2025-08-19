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
#define	EEPROM_C
#include "header.h"  						/* for include header file	*/
#include <string.h>


/****************************************************************************
*	함수   개요 	:	EEPROM 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	EEPROM 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Init(void)
{
	u8_t i,p;
	/*------------------------------------------------*/
	switch (M_Program){ 								// 	switch(프로그램모드)
		case 0x00: 										// 	[0x00:HARD안정대기]인 경우
			EEL_init();									//	EEPROM 준비	
			EEL_Read(Z_eep_block_10);					//	(리모콘 ID 호출)
			EEL_Read(Z_eep_block_11);					//	(리모콘 ID 호출)
			EEL_Read(Z_eep_block_12);					//	(리모콘 ID 호출)
			EEL_Read(Z_eep_block_13);					//	(리모콘 ID 호출)
			EEL_Read(Z_eep_block_14);					//	(리모콘 ID 호출)
			
			/*	리모콘 ID 호출 */
			D_RfModuleID[0] = SetData[Z_eep_block_10];
			D_RfModuleID[1] = SetData[Z_eep_block_11];
			D_RfModuleID[2] = SetData[Z_eep_block_12];
			D_RfModuleID[3] = SetData[Z_eep_block_13];
			D_RfModuleID[4] = SetData[Z_eep_block_14];
			M_BuzzerOnOff = 1;								// 부저 온
			break;
			
		case 0x11: 										// 	[0x11:TEST MODE]인 경우

			break;
			
		case 0x22: 										// 	[0x22:MAIN]인 경우	
			NOP();NOP();NOP();NOP();NOP();				//	외부 lib 호출시 delay
			for(i=1;i<16;i++) EEL_Read(i);				//	Eeprom READ

			if(f_Factory_Default){
				M_EcoMode = 0;									// 절전 off
				M_BuzzerOnOff = 1;								// 부저 온
				D_RxWtTemSetVal = 0;							// 온수온도 설정 off
				D_RxSeatTempSetVal = 0;							// 변좌온도 설정 off
				D_RxRearNzVal = 2;								// 세정 노즐 포지션 2
				D_RxRearFvVal = 2;								// 세정 수압  2
				D_RxFrontFvVal_Backup = 2;
				D_RxRearFvVal_Backup = 2;
				D_RxWideRearFvVal_Backup = 2;
				D_RxKidsFvVal_Backup = 0;
				D_RxFrontNzVal = 2;								// 비데 노즐 포지션 2
				D_RxFrontFvVal = 2;								// 비데 수압  2
				D_RxWideRearNzVal = 2;							// 와이드 세정 노즐 포지션 2
				D_RxWideRearFvVal = 2;							// 와이드 세정 수압 2
				D_RxKidsNzVal = 4;								// 어린이 세정 노즐 포지션 4			
				D_RxKidsFvVal = 0;								// 어린이 세정 수압 1
				D_RxDryTempVal = 2;								// 건조 온도 2
				f_Factory_Default = 0;
			}else{
				/* Buzzer On/Off 호출 */
				//M_BuzzerOnOff = (SetData[Z_eep_block_02]&0x80) >> 7;
				//	절전/일반 Mode
				M_EcoMode = (SetData[Z_eep_block_02]&0x80) >> 7;
				//	변좌 온도 
				D_RxSeatTempSetVal = (SetData[Z_eep_block_02]&0x0C) >> 2;
				///	온수 온도 
				D_RxWtTemSetVal = (SetData[Z_eep_block_02]&0x03);
				/// 세정 정보 호출 
				D_RxRearNzVal = (SetData[Z_eep_block_03]&0x70) >> 4;
				D_RxRearFvVal = SetData[Z_eep_block_03]&0x07;
				// 비데 정보 호출 
				D_RxFrontNzVal = (SetData[Z_eep_block_04]&0x70) >> 4;
				D_RxFrontFvVal = SetData[Z_eep_block_04]&0x07;
				// 와이드 정보 호출 
				D_RxWideRearNzVal = (SetData[Z_eep_block_05]&0x70) >> 4;
				D_RxWideRearFvVal = SetData[Z_eep_block_05]&0x07;
				///* 건조 정보 호출 
				//D_RxDryArmVal = SetData[Z_eep_block_07]&0x07;
				//D_RxDryTempVal = (SetData[Z_eep_block_07]&0xF0) >> 4;
			}
			break;
		default: 										// 	상기 이외
			break;
	}
}

/****************************************************************************
*	함수   개요 	:	EEPROM 제어
*----------------------------------------------------------------------------
*	기	    능 	:	EEPROM 제어
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Control(void)
{
	/*------------------------------------------------*/
	if(M_Program == 0x22 ){								//	MCU 초기화가 완료된 경우
		Eeprom_Block2();								//	EEprom Block 2 처리
		Eeprom_Block3();								//	EEprom Block 3 처리
		Eeprom_Block4();								//	EEprom Block 4 처리
		Eeprom_Block5();								//	EEprom Block 4 처리
		Eeprom_Block7();								//	EEprom Block 7 처리
		Eeprom_Block10_14();								//	EEprom Block 7 처리
	}
}

/****************************************************************************
*	함수   개요 	:	Block 1 제어(미사용)
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					---- ----
					  |    └ RID[b3~b0]
					  └----- PID[b7~b4]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block1(void)
{
	/*------------------------------------------------*/
}

/****************************************************************************
*	함수   개요 	:	Block 2 제어
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					---- ----
					|||| | |
					|||| | └ 온수 설정[b1~b0]
					|||| |
					|||| └-- 변좌 설정[b3~b2]
					|||└---- 일반 [b4]
					||└----- 절전[b5]
					|└------ 슈퍼 절전[b6]
					└------- 부저 온오프[b7]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block2(void)
{
	u8_t data = 0;
	u8_t data1 = 0;
	u8_t data2 = 0;
	u8_t data3 = 0;
	u8_t data4 = 0;
	
	/*------------------------------------------------*/
	data1 = D_RxWtTemSetVal&0x03;						//	온수 온도
	data2 = (D_RxSeatTempSetVal&0x03)<<2;				//	변좌 온도
	data3 = (M_EcoMode&0x01)<<7;						//	절전 여부
	//data4 = (M_BuzzerOnOff & 0x01) << 7;				//  부저 온오프 
	data = (data1 | data2 | data3);
	
	if((SetData[Z_eep_block_02] != data)&&(T_EepBlock2 <= 0)){
		EEL_Write(Z_eep_block_02, data);				//	Block 02에 현재 값  write
		EEL_Read(Z_eep_block_02);						//	Block 02 Read
		if(f_No_Power == 0){
			T_EepBlock2 = 30;
		}else{
			T_EepBlock2 = 0;
		}
	}
}

/****************************************************************************
*	함수   개요 	:	Block 3 제어
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					 ---  ---
					 |    └ 수압세기(세정)[b2~b0]
					 └----- 노즐위치(세정)[b6~b4]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block3(void)
{
	u8_t data = 0;
	/*------------------------------------------------*/
	data = ((D_RxRearNzVal & 0x07) << 4) | (D_RxRearFvVal & 0x07);
	
	if((SetData[Z_eep_block_03] != data)&&(T_EepBlock3 <= 0)){
														// 	Eeprom에 저장된 값과 현재 값이 다르고, Timer가 경과된 경우
		EEL_Write(Z_eep_block_03, data);				//	Block 03에 현재 값  write
		EEL_Read(Z_eep_block_03);						//	Block 03 Read
		if(f_No_Power == 0){
			T_EepBlock3 = 30;
		}else{
			T_EepBlock3 = 0;
		}
	}
}

/****************************************************************************
*	함수   개요 	:	Block 4 제어
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					 ---  ---
					 |    └ 수압세기(비데)[b2~b0]
					 └----- 노즐위치(비데)[b6~b4]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block4(void)
{
	u8_t data = 0;
	/*------------------------------------------------*/
	data = ((D_RxFrontNzVal & 0x07) << 4) | (D_RxFrontFvVal & 0x07);
	
	if((SetData[Z_eep_block_04] != data)&&(T_EepBlock4 <= 0)){
														// 	Eeprom에 저장된 값과 현재 값이 다르고, Timer가 경과된 경우
		EEL_Write(Z_eep_block_04, data);				//	Block 04에 현재 값  write
		EEL_Read(Z_eep_block_04);						//	Block 04 Read
		
		if(f_No_Power == 0){
			T_EepBlock4 = 30;
		}else{
			T_EepBlock4 = 0;
		}
	}
}

/****************************************************************************
*	함수   개요 	:	Block 5 제어
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					 ---  ---
					 |    └ 수압세기(비데)[b2~b0]
					 └----- 노즐위치(비데)[b6~b4]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block5(void)
{
	/*------------------------------------------------*/
		u8_t data = 0;
	/*------------------------------------------------*/
	data = ((D_RxWideRearNzVal & 0x07) << 4) | (D_RxWideRearFvVal & 0x07);
	
	if((SetData[Z_eep_block_05] != data)&&(T_EepBlock5 <= 0)){
														// 	Eeprom에 저장된 값과 현재 값이 다르고, Timer가 경과된 경우
		EEL_Write(Z_eep_block_05, data);				//	Block 04에 현재 값  write
		EEL_Read(Z_eep_block_05);						//	Block 04 Read
		
		if(f_No_Power == 0){
			T_EepBlock5 = 30;
		}else{
			T_EepBlock5 = 0;
		}
	}
}
/****************************************************************************
*	함수   개요 	:	Block 6 제어(미사용)
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					----
					||└ 탈취 ON/Off[b5](미사용)
					|└- 부저 ON/OFF[b6](미사용)
					└-- 자동물내림  ON/OFF[b7]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block6(void)
{
	
}

/****************************************************************************
*	함수   개요 	:	Block 7 제어
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					----  ---
					||	  └ 건조 ARM 위치[b2~b0]
					|└----- 건조 설정 온도[b6~4]
					└------ 건조 일반/터보[b7]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block7(void)
{
	u8_t data = 0;
	/*------------------------------------------------*/
	data = ((D_RxDryTempVal & 0x0F) << 4) | (D_RxDryArmVal & 0x07);
	
	if((SetData[Z_eep_block_07] != data)&&(T_EepBlock7 <= 0)){
														// 	Eeprom에 저장된 값과 현재 값이 다르고, Timer가 경과된 경우
		EEL_Write(Z_eep_block_07, data);				//	Block 07에 현재 값  write
		EEL_Read(Z_eep_block_07);						//	Block 07 Read
		
		if(f_No_Power == 0){
			T_EepBlock7 = 30;
		}else{
			T_EepBlock7 = 0;
		}
	}
}

/****************************************************************************
*	함수   개요 	:	Block 10~14 제품 ID
*----------------------------------------------------------------------------
*	기	    능 	:	
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block10_14(void)
{
	/*------------------------------------------------*/
	if((SetData[10] != D_RfModuleID[0])||(SetData[11] != D_RfModuleID[1])
	||(SetData[12] != D_RfModuleID[2])||(SetData[13] != D_RfModuleID[3])||(SetData[14] != D_RfModuleID[4])){
														//	EEPROM에 저장된 ID와 수신된 ID가 다른 경우
		EEL_Write(Z_eep_block_10, D_RfModuleID[0]);		//	Remocon ID 0 저장
		EEL_Write(Z_eep_block_11, D_RfModuleID[1]);		//	Remocon ID 1 저장
		EEL_Write(Z_eep_block_12, D_RfModuleID[2]);		//	Remocon ID 2 저장
		EEL_Write(Z_eep_block_13, D_RfModuleID[3]);		//	Remocon ID 3 저장
		EEL_Write(Z_eep_block_14, D_RfModuleID[4]);		//	Remocon ID 4 저장
		
		EEL_Read(Z_eep_block_10);						//	Remocon ID EEprom에서 Read
		EEL_Read(Z_eep_block_11);						//	Remocon ID EEprom에서 Read
		EEL_Read(Z_eep_block_12);						//	Remocon ID EEprom에서 Read
		EEL_Read(Z_eep_block_13);						//	Remocon ID EEprom에서 Read
		EEL_Read(Z_eep_block_14);						//	Remocon ID EEprom에서 Read
	}
}

/****************************************************************************
*	함수   개요 	:	Block 15 제어
*----------------------------------------------------------------------------
*	기	    능 	:	0000 0000 
					└--- 최초 전원 투입 60분 경과 확인 flag[b7]
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Eeprom_Block15(void)
{
	/*------------------------------------------------*/
}
