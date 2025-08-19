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
#define		ADC_C
#include	"header.h"
#include	"_thdata.h"

/****************************************************************************
*	함수   개요 	:	ADC 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	ADC 제어 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void AD_Init(void)
{
	/*------------------------------------------------*/
	switch (M_Program){ 								// 	switch(프로그램모드)
		case 0x00: 										// 	[0x00:HARD안정대기]인 경우
			ADPC = 0x04U;								//	bit3~bit0 (ADPC3/2/1/0) = 0/1/1/0
														//		: ANI0~ANI4 analog input
			ADM0 = 0x0DU;								//	bit7 (ADCS) = 0 : stops conversion operation
														//	bit6 (ADMD) = 0 : select mode
														//	bit5~1 (FR2/FR1/FR0/LV1/LV0) = 0/0/1/1/0
														//		: conversion time = 1216/fclk = 76us
														//		  at software trigger mode
														//	bit0 (ADCE) = 1 : enables ad voltage comparator operation
			ADM1 = 0x20U;								//	bit7/6 (ADTM1/0) = 0/x : software trigger mode
														//	bit5 (ADSCM) = 1 : one-shot conversion mode
														//	bit1/0(ADTRS1/ADTRS0): Not Used
			ADM2 = 0x00U;								//	bit7/6 (ADREFP1/ADREFP0) = 0/0 : supplied from AVDD
														//	bit5 (ADREFM) = 0 : supplied from AVSS
														//	bit3 (ADRCK) = 0 ADLL <= ADCR <= ADUL
														//	bit2 (AWC) = 0 : Do not use the SNOOZE mode function
														//	bit0 (ADTYP) = 0 : 10bit resolution
			ADUL = 0xffU;								//	comparison upper limit segging register max set
			ADLL = 0x00U;								//	comparison lower limit segging register min set

			ADS = DT_AdcChannel[1];						//	ANI0(입수온도 conversion)
			ADCS = 1;									//	enables conversion operation
			
			f_AdcConComple = 0;							//	ADC conversion 완료 flag
			C_ChIndex = 0;								//	ADC Conversion Channel Index 초기화
			T_Adcheck = ZT_Adcheck;						//	ad check timer set(2s)
			break;
		case 0x11: 										// 	[0x11:TEST MODE]인 경우
			break;
		case 0x22: 										// 	[0x22:MAIN]인 경우
			break;
		default: 										// 	상기 이외
			break;
	}
}

/*******************************************************************************
*	함수  개요 	:	ADC 입력 처리
--------------------------------------------------------------------------------
*	기		능 	:	8회 평균 처리 [1ms마다 sampling]
--------------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Input_AD(void)
{
	u8_t i;
	/*------------------------------------------------*/
	if (ADIF == 0){										//	adc interrupt 요구 없는 경우
		if(T_Adcheck == 0){								//	2초 동안 ADC conversion이 없는 경우
			LoopLoop();									//	MCU Reset
		}
		return;											//	return
	}
	T_Adcheck = ZT_Adcheck;								//	ADC check timer set(2s)

	ADCS = 0;											//	stops conversion operation
	
	/*if(C_ChIndex == 3){								//	Seat / ac voltage ADC 
		D_NowAdc[C_ChIndex] = (ADCR >> 8);				//	현재 ad 대한 결과치(8bit)
	}else{												//	water in / water out  ADC 
		D_NowAdc[C_ChIndex] = (ADCR >> 6);				//	현재 ad 대한 결과치(10bit)
	}*/
	D_NowAdc[C_ChIndex] = (ADCR >> 6);					//	현재 ad 대한 결과치(10bit)
	D_SumAdc[C_ChIndex] += D_NowAdc[C_ChIndex];

	/*	ad 관련 sfr resetting	*/
	C_ChIndex++;										//	channel index 증가
	
	if(C_ChIndex >= ZC_ChIndex){						//	channel index 최대(5회)가 넘은 경우
		C_ChIndex = 0;									//	channel index 0번으로 set
		
		C_AdcRepeat++;									//	ad 입력 가산 counter 증가
		
		if(C_AdcRepeat >= ZC_Adc){						//	ad 입력이  max(8회)치 이상인 경우
			C_AdcRepeat = 0;							//	ad 입력 가산 초기화
			
			for(i=0; i<ZC_ChIndex; i++){							//	5회 for문
				D_AdcAve[i] = (u16_t)(D_SumAdc[i]/ZC_Adc);			//	각 channel에 대한 평균치 격납
				D_SumAdc[i] = 0;						//	각 channel에 대한 합산치 초기화
			}
			f_AdcConComple = 1;							//	ADC 평균화 완료 flag set			
		}
	}
	
	ADS = DT_AdcChannel[C_ChIndex];						//	ad channel 입력
	ADCS = 1;											//	enables conversion operation
}

/*******************************************************************************
*	함수  개요 	:	temperature 변환
--------------------------------------------------------------------------------
*	기		능 	:	
--------------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Load_Temperature(void)
{
	u8_t i;
	/*------------------------------------------------*/
	if(f_AdcConComple == 1){											//	ADC 평균화 완료된 경우
		f_AdcConComple = 0;												//	ADC 평균화 완료 flag clear
	}else{																//	ADC 평균화가 완료되지 않은 경우
		return;															//	return
	}

	for(i=0; i<ZC_ChIndex; i++){										//	ADC channel 수대로 for문
		if(i == 0){
			Change_Temp0(D_AdcAve[0],&D_T_TempSensor[0]);				//	AD→온도 변환 처리(seat)
		}else if(i == 1){
			Change_Temp1(D_AdcAve[1],&D_T_TempSensor[1]);				//	AD→온도 변환 처리(water out)
		}else if(i == 2){
			Change_Temp2(D_AdcAve[2],&D_T_TempSensor[2]);				//	AD→온도 변환 처리(water in)
		}else{}
	}
	//D_T_TempSensor[0] -= 30;											//	시트 센서 실제 온도와 표면 온도 격차
}

/*******************************************************************************
*	함수  개요 	:	seat temperature 변환
--------------------------------------------------------------------------------
*	기		능 	:	thermister ad 입력에 따른 온도 data 변환
--------------------------------------------------------------------------------
*	인		수 	:	10bit ad 결과치
--------------------------------------------------------------------------------
*	반	환	값 	:	온도 변환 buffer pointer
--------------------------------------------------------------------------------
*	주의  사항 	:	-
*""FUNC COMMENT END""*******************************************************/
void Change_Temp0(u16_t thdata, u16_t *ptr)          
{
	u16_t work = 0;
	/*------------------------------------------------*/
	if(thdata < 238){													//	238bit 이하면 온도 센서 error
		thdata = 238;	
	}else if(thdata > 749){												//	749bit 이상이면 온도 센서 error
		thdata = 749;
	}else{	}
	
	work = DT_TemSeatData[thdata-238];									//	온도 변환
 
	*ptr = work;														//	온도data 격납 [1/100:℃]
}
/*******************************************************************************
*	함수  개요 	:	water out temperature 변환
--------------------------------------------------------------------------------
*	기		능 	:	thermister ad 입력에 따른 온도 data 변환
--------------------------------------------------------------------------------
*	인		수 	:	10bit ad 결과치
--------------------------------------------------------------------------------
*	반	환	값 	:	온도 변환 buffer pointer
--------------------------------------------------------------------------------
*	주의  사항 	:	-
*""FUNC COMMENT END""*******************************************************/

void Change_Temp1(u16_t thdata, u16_t *ptr)
{
	u16_t work = 0;
	/*------------------------------------------------*/
	if(thdata < 211){													//	211bit 이하면 온도 센서 error
		thdata = 211;	
	}else if(thdata > 789){												//	789bit 이상이면 온도 센서 error
		thdata = 789;
	}else{	}
	
	work = DT_TemOutData[thdata-211];									//	온도 변환
 
	*ptr = work;														//	온도data 격납 [1/100:℃]
}
/*******************************************************************************
*	함수  개요 		:	water in temperature 변환
--------------------------------------------------------------------------------
*	기		능 	:	thermister ad 입력에 따른 온도 data 변환
--------------------------------------------------------------------------------
*	인		수 	:	10bit ad 결과치
--------------------------------------------------------------------------------
*	반	환	값 	:	온도 변환 buffer pointer
--------------------------------------------------------------------------------
*	주의  사항 	:	-
*""FUNC COMMENT END""*******************************************************/

void Change_Temp2(u16_t thdata, u16_t *ptr)
{
	u16_t work = 0;
	/*------------------------------------------------*/
	if(thdata < 206){													//	206bit 이하면 온도 센서 error
		thdata = 206;	
	}else if(thdata > 721){												//	721bit 이상이면 온도 센서 error
		thdata = 721;
	}else{	}
	
	work = DT_TemInData[thdata-206];									//	온도 변환
 
	*ptr = work;														//	온도data 격납 [1/100:℃]
}


