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
#define		DRYCONTROL_C
#include	"header.h"



/****************************************************************************
*	함수   개요 	:	dry 초기화
*----------------------------------------------------------------------------
*	기	    능 	:	건조 초기화
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void DryInit(void)
{
	/************************************************/
	switch (M_Program){								//	switch(프로그램 모드)
		case 0x00:									//	[0x00:초기화 설정]
			M_DAResetStep = 0x00;
			S_DryFanOff;							//	Dry Fan Stop
			C_DryPwm10ms = 0;						//	Dry PWM counter clr
			C_DAPosition = 0;
			C_DAMove = 0;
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
*	함수  개요 	:	Dry Arm 원점 check
*----------------------------------------------------------------------------
*	기		능 	:	Dry Arm 원점 
					*Dry Arm 최대 전진 시 빠지는 위험이 있어 후진으로만 원점을 맞춤
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t Dry_Reset(void)
{
	u8_t ret = 0;
	/*------------------------------------------------*/
	switch(M_DAResetStep){
		case 0x00:
			C_DAMove = Z_DAMin;							//	Nozzle 현재 위치 원점 값으로 설정
			M_DAResetStep = 0x10;						//	다음 step
			break;
		case 0x10:
//			C_DAMove = Z_DAMax;							//	Dry Arm 최대 값 설정
			if(DryArm_Set(Z_DAMax) == 1){				//	Nozzle 최대 전진 완료 하면
				M_DAResetStep = 0x20;					//	다음 step
			}
			break;
		case 0x20:
			if(DryArm_Set(Z_DryArmHome) == 1){			//	Nozzle 최대 후진 완료 하면
				C_DAPosition = Z_DAMin;
		 		C_DAMove = Z_DAMin;
				M_DAResetStep = 0xFE;					//	다음 step
			}
			break;
		case 0xFE:										//	Nozzle 원점 setting 완료
			ret = 1;
			break;
		default:
			M_DAResetStep = 0x00;						//	상기 이외
			break;
	}
	return(ret);
}

/****************************************************************************
*	함수  개요 	:	Dry Arm Motor 위치 설정
*----------------------------------------------------------------------------
*	기		능 	:	Dry Arm Motor 위치 설정
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t DryArm_Set(u16_t cnt)
{
	u8_t ret=0;
	/*------------------------------------------------*/	
	C_DAPosition = cnt;									//	목표 Position 설정
	
	if(DryArm_Move(2) == 1){							//	목표 Position에 도착 하면
		ret = 1;										//	return 1
	}

	return(ret);										//	return
}

/****************************************************************************
*	함수  개요 	:	Dry Arm Motor 제어
*----------------------------------------------------------------------------
*	기		능 	:	Dry Arm Motor 제어
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
u8_t DryArm_Move(u8_t speed)
{
	u8_t ret=0;
	/*------------------------------------------------*/
	if(T_DASpeed > 0){
		return(ret);	
	}
	/*------- Motor 초기 속도 조절 --------*/
	switch(M_DaRpmStep){
		case 0x00:										//	Motor 초기 동작 RPM 설정(20step)
			T_DASpeed = 3;								//	4ms 마다 
			if(C_DaRpmCounter < 8){						//	초기 8Count 이하면 는 5ms 마다 Motor 출력
				C_DaRpmCounter++;						//	Counter 증가
			}else{										//	20 Counter 이상이면
				C_DaRpmCounter = 0;						//
				M_DaRpmStep = 0x01;						//	다음 step
			}
			
			break;
		case 0x01:										//	Motor 중반 동작 RPM 설정(20step)
			T_DASpeed = 3;								//	3ms
			if(C_DaRpmCounter < 8){						//	8Count 이하면 는 3ms 마다 Motor 출력
				C_DaRpmCounter++;						//	Counter 증가
			}else{										//	20 Counter 이상이면
				C_DaRpmCounter = 0;						//
				M_DaRpmStep = 0x02;						//	다음 step
			}
			break;
		case 0x02:										//	Motor 초기 동작 RPM 설정
			T_DASpeed = speed;							//	설정값
			break;
		default:
			T_DASpeed = speed;							//	설정값
			break;
	}
	T_DASpeed = speed;									//	설정값
	/*----------- Motor 출력 ------------*/
	if(C_DAPosition > C_DAMove){						// 	목표 Counter보다 현재 Counter가 작으면
		C_DAMove++;										//	증가
		f_DaBackLashOper = 1;
	}else if(C_DAPosition < C_DAMove){					//	목표 Counter보다 현재 Counter가 크면
		C_DAMove--;										//	감소
		f_DaBackLashOper = 2;
	}else if(C_DAPosition == C_DAMove){					//	목표 Counter와 현재 Counter가 같으면
		switch(M_DABrakeStep){
			case 0x00:
				if(f_DaBackLashOper == 1){
					if(C_DaBackLash < ZC_DaBackLash){
						C_DaBackLash++;
					}else{
						M_DABrakeStep = 0x01;			//	다음 step
					}
				}else if(f_DaBackLashOper == 2){
					if(C_DaBackLash != 0){
						C_DaBackLash--;
					}else{
						M_DABrakeStep = 0x01;			//	다음 step
					}
				}else{
					M_DABrakeStep = 0x01;				//	다음 step
				}
				break;
			case 0x01:									//	break timer 설정
				T_DABrake = Z_MotorBrake;
				M_DABrakeStep = 0x02;					//	다음 step
				break;
			case 0x02:
				if(T_DABrake <= 0){						//	break timer 경과되면
					M_DABrakeStep = 0xFE;				//	다음 step
				}
				break;
			case 0xFE:
				M_DaRpmStep = 0;						//	Motor 초기 속도 조절 step 초기화
				ret = 1;								//	return = 1
				S_DryPort &= 0xF0;						//	이동 완료 되었으면 port low 출력
				M_DABrakeStep = 0x00;
				f_DaBackLashOper = 0;
				break;
			default:
				break;
		}
	}else{	}
	
	/* Port에 따라 변경 해야함 */	
	if(f_DaBackLashOper != 0){
		S_DryPort = ((S_DryPort & 0xF0)|(DRYPhaseDB[(C_DAMove&0x03)] & 0x0F));
	}
	return(ret);										//	return
}

/****************************************************************************
*	함수  개요 	:	Dry Fan PWM 제어
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void DryFan_Oper(u8_t speed)
{
	/*------------------------------------------------*/
	(C_DryPwm10ms <= 0) ? C_DryPwm10ms = 100 : C_DryPwm10ms--;
	
	(speed > C_DryPwm10ms) ? S_DryFanOn : S_DryFanOff;
}

/****************************************************************************
*	함수  개요 	:	Dry Heater 출력
*----------------------------------------------------------------------------
*	기		능 	:	Dry Heater 출력
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void DryHeaterControl(void)
{
	/*------------------------------------------------*/
	if(f_HeaterDry == ON){								//	Heater On인 경우
#if(Dry_Mode == 0)	// 일반 
		if(D_RxDryFanVal == 0){                         //	
			C_DryTracOntime = DT_DYHeat_Turbo[D_RxDryTempVal];
		}
#endif
#if(Dry_Mode == 1)	// 일반 / 터보 모드 변경 가능
		if(D_RxDryFanVal == 0){                               //soft인경우 
			C_DryTracOntime = DT_DYHeat_Soft[D_RxDryTempVal];
		}else{											      //turbo인경우 
			C_DryTracOntime = DT_DYHeat_Turbo[D_RxDryTempVal];
		}
#endif
	}else{												//	Heater Off인 경우
		C_DryTracOntime = 0;							
	}	
}