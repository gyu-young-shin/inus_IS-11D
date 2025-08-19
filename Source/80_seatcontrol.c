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
#define		SEATCONTROL_C
#include	"header.h"



/****************************************************************************
*	함수   개요 	:	Seat 동작 천이
*----------------------------------------------------------------------------
*	기	    능 	:	Seat 제어
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SeatControl(void)
{
	/*------------------------------------------------*/
	SeatTempControl();									//	시트 온도 제어
	Seat_OnOff_Check();									//	착좌 ON/OFF check
}

/****************************************************************************
*	함수  개요 	:	Seat Temp Control
*----------------------------------------------------------------------------
*	기		능 	:	D_SeatNowTemp = 현재 시트 온도
					D_SeatSetTemp = 시트 설정 온도
					C_SHPwm = 가열량
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void SeatTempControl(void)
{
	u16_t data = 0;
	/*------------------------------------------------*/
	if((D_ErrorCode >= 0x20)&&(D_ErrorCode <= 0x22)){	//	시트온도 센서가 단선,단락, 과승 Error인 경우
		f_HeaterSeat = OFF;								//		Heater Off 신호
		return;											//		return;
	}
	
	if((M_EcoMode == 1)&&(f_LevelSS == 0)){				//	절전 모드 and 착좌 OFF시	
		if(D_RxSeatTempSetVal){							//	시트 온도 설정되어 있으면
			D_SeatSetTemp = DT_SsSetTemp[4];			//	시트 설정 온도 25도
		}else{
			D_SeatSetTemp = 0;							//	시트 설정 온도 실온
		}
	}else if((M_EcoMode == 2)&&(f_LevelSS == 0)){		//	슈퍼절전 모드 이면 
		D_SeatSetTemp = 0;								//	시트 설정 온도 실온
	}else{												//	상이 이외
#if(Continue_Mode == 1)
		if(f_LevelSS == 1)								//	@027	착좌 on이고, 저온 방지 타이머가 20분이 지났으면
#else
		if((f_LevelSS == 1) && (!SeatLowTempBPTimer))			//	@027	착좌 on이고, 저온 방지 타이머가 20분이 지났으면
#endif
		{
			D_SeatSetTemp = 0;									//	@027	시트 설정 온도 실온
		}
		else													//	@027	상기 이외이면
		{
			D_SeatSetTemp = DT_SsSetTemp[D_RxSeatTempSetVal];	//	@027	시트 설정 온도
		}
		//D_SeatSetTemp = DT_SsSetTemp[D_RxSeatTempSetVal];//	시트 설정 온도
	}

	if(D_SeatSetTemp <= D_SeatNowTemp){					//	시트 설정 온도가 현재 온도보다 낮으면
		f_HeaterSeat = OFF;								//		Heater Off 신호
		C_SHPwm = 0;
	}else{												//	시트 설정 온도가 현재 온도보다 높으면
		f_HeaterSeat = ON;								//		Heater On 신호
		data = D_SeatSetTemp-D_SeatNowTemp;
		
		if(F_SeatPwmSet != 1){							//	시트 pwm 출력이 1주기가 끝나지 않았으면
			return;										//	 return
		}

		if((data) > 15){
			C_SHPwm = 100;								//	현재온도가 설정온도 보다 2도 이상 낮은 경우
		}else if(data < 10){							//	
			C_SHPwm = 0;
		}
		F_SeatPwmSet = 0;								//
	}
}

/****************************************************************************
*	함수  개요 	:	착좌 ON/OFF Check
*----------------------------------------------------------------------------
*	기		능 	:	200ms x 3회 = 600ms마다 on/off 확정 됨
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void Seat_OnOff_Check(void)
{
	BYTE_BIT work;
	/*------------------------------------------------*/
	if(T_SeatCheck != 0){								//	150ms 미 경과시
		return;											//	return
	}
	T_SeatCheck = ZT_SeatCheck;							//	150ms timer setting
	
	work.byte = 0;
	
	if(S_SeatSensor == 0){								//	Seat Sensor ON인 경우
		work.Bit.b0 = 1;
	}
	
	lib_itti3(&BI_SeatInput, ~work.byte);				/*	Digital 입력 3회 일치 확정 */
	
	DI_SeatLevel.byte = (~BI_SeatInput.Ln & 0x01);		//	레벨 확정값를 취득
	DI_SeatOffEdge.byte = (BI_SeatInput.En & 0x01);		//	OFF 엣지 확정값를 취득
	DI_SeatOnEdge.byte = (BI_SeatInput.OnEn & 0x01);	//	ON 엣지 확정값를 취득
	
	if(M_Program != 0x22){								//	main loop가 아닌 경우
		return;											//	return;
	}
	
	if((f_OnEdgeSS == 1)&&(f_LevelSS == 1)){			//	On edge 검지
		ToneStep = Z_Buzzer_Mode1;						//	Buzzer On
		f_SSON = 1;
		f_Deodorant = 1;
		SeatLowTempBPTimer=SeatHeaterOffTime;		//	@027	저온 방지 타이머 20분 동작
		T_Kids_Timer = ZT_Kids_Timer;
	}else if((f_KeyOffEdgeSS == 1)&&(f_LevelSS == 0)){	//	off edge 검지
		ToneStep = Z_Buzzer_Mode2;						//	Buzzer Off
		f_SSON = 0;
		
	}else{	}	
}