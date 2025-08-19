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
#define	LIB_C
#include "header.h"  /* for include header file */



/****************************************************************************
*	함수  개요 	:	3회 연속 일치 확정 처리
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void lib_itti3(itti3_t *p, u8_t dt)
{
	/*------------------------------------------------*/
	/* (버퍼내의) 입력치를 갱신 */
	p->C = p->B;
	p->B = p->A;
	p->A = dt;

	/* (버퍼내의) level 확정치 갱신 */
	p->Lo = p->Ln;
	p->Ln = (u8_t)((((u16_t) p->A | p->B | p->C) & p->Lo) | ((u16_t) p->A & p->B & p->C));

	/* (버퍼내의) edge 확정치 갱신 <rising edge = 1> */
	p->En = (u8_t)((u16_t)(~p->Lo) & p->Ln);
	
	p->OnEn = (u8_t)((u16_t)(p->Lo) & (~p->Ln));		//	On dege 검출 위해 추가
}

/****************************************************************************
*	함수  개요 	:	잔수제거 모드
*----------------------------------------------------------------------------
*	기		능 	:	-
*----------------------------------------------------------------------------
*""FUNC COMMENT END""*******************************************************/
void WtOutputoper(void)
{
	/*------------------------------------------------*/
	if(M_WtOutputMode){
		f_HeaterWater = OFF;						//	온수 Heater Off
		
		if(T_OperTime > 0){
			return;
		}

		switch(M_WtOutputMode){
		case 0x01:
			if(FlowValve_Set(ZC_Front_1 , 2) == 1){		//	비데홀로 이동
				f_flag7 = 1;
			}
			if(Nozzle_Set(RearLocation[5] , 2) == 1){	//	노즐 전진 완료
				f_flag8 = 1;
			}
			
			if((f_flag7)&&(f_flag8)){
				f_flag7 = 0; f_flag8 = 0;
				S_SVBitOn;							//	Sol Valve On
				T_OperTime = 50;					//	동작 시간 3초 set
				M_WtOutputMode++;
			}else{
				S_SVBitOff;							//	Sol valve OfF
			}
			break;
		case 0x02:
			if(FlowValve_Set(ZC_Rear_1 , 2) == 1){		//	세정홀로 이동
				S_SVBitOn;							//	Sol Valve On
				T_OperTime = 50;					//	동작 시간 3초 set
				M_WtOutputMode++;
			}else{
				S_SVBitOff;							//	Sol valve Off
			}
			break;
		case 0x03:
			if(FlowValve_Set(ZC_WideRear_1 , 2) == 1){	//	와이드 세정홀로 이동
				S_SVBitOn;							//	Sol Valve On
				T_OperTime = 50;					//	동작 시간 3초 set
				M_WtOutputMode++;
			}else{
				S_SVBitOff;							//	Sol valve Off
			}
			break;
		case 0x04:
			if(FlowValve_Set(ZC_Self , 2) == 1){		//	와이드 세정 잔수 제거
				S_SVBitOn;							//	Sol Valve On
				T_OperTime = 50;
				M_WtOutputMode++;
			}else{
				S_SVBitOff;							//	Sol valve Off
			}
			break;
		case 0x05:
			if(Nozzle_Set(Z_NZMin , 2) == 1){			//	노즐 원점
				f_flag4 = 1;
				M_WtOutputMode = 0x00;
			}else{
				S_SVBitOff;							//	Sol valve Off
			}
			///공장 초기화 
			
			break;
		default:
			break;
		}
	}
}