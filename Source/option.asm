


;******************************************************************************
;*  Include files
;******************************************************************************

OPT		CSEG	OPT_BYTE
OPTION1:
	DB	6EH		;000C0H	 78H
;	DB	68H		;000C0H	
				;		bit7 (WDTINT) = 0 			: watchdog timer interval interrupt is not used
				;		bit6/5 (WINDOW1/0) = 1/1 	: watchdog timer window open period 100%
				;		bit4 (WDTON) = 1 			: watchdog timer counter operation enabled
				;		bit3/2/1 (WDCS2/1/0) = 1/0/0: watchdog timer overflow time = 2^11/fIL(15k)
				;										= 2048/15kHz = 136.5ms
				;		bit0 (WDSTBYON) = 0 		: watchdog timer counter operation Disable in HALT/STOP mode
	DB	1AH		;000C1H
				;									: Rising edge = 1.77V PowerOn
				;									: Falling edge = 1.63V PowerOff
	DB	0E9H		;000C2H	
				;		bit7/6 (CMODE1/0) = 1/1 	: HS(high speed main) mode (2.4 to 5.5V)
				;		bit5 = 1					: fix = 1
				;		bit4/3/2/1/0 (FRQSEL3/2/1/0) = 0/1/0/0/1 
				;									: frequency of the high-speed on-chip osc = 16MHZ  ->8MHz�� 0EA�� ����
	DB	84H		;000C3H bit7/0 (OCDENSET/OCDERSD) = 1/0 
				;									: Enables on-chip debugging
	END
