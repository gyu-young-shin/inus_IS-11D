; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:30

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\07_deodorant.c -oDefaultBuild -_msgof
;             f -qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSo
;             urce\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\07_deodorant.c
; Asm-file  : DefaultBuild\07_deodorant.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		08CH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 07_deodorant.c
$DGS	MOD_NAM, 07_deodorant,	00H,	0FFFEH,	00H,	077H,	00H,	00H
$DGS	SEC_NAM, @@BITS,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@CNST,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@R_INIT,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@INIT,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@DATA,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@R_INIS,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@INIS,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@DATS,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@CNSTL,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@RLINIT,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@INITL,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@DATAL,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@CALT,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@CODE,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@CODEL,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@BASE,	U,	U,	00H,	078H,	00H,	00H
$DGS	STR_STR, .0fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 01H,		027H
$DGS	BIT_FLD, _b0,		00H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b1,		01H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b2,		02H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b3,		03H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b4,		04H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b5,		05H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b6,		06H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b7,		07H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 013H,		01H
$DGS	STR_STR, .1fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 01H,		02FH
$DGS	BIT_FLD, _lo,		00H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	BIT_FLD, _hi,		04H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 027H,		01H
$DGS	UNI_TAG, .2fake,	00H,	0FFFEH,	09H,	0CH,	01H,	00H
$DGS	AUX_TAG, 01H,		038H
$DGS	MEB_UNI, _byte,		00H,	0FFFFH,	0CH,	0BH,	00H,	00H
$DGS	MEB_UNI, _Bit,		00H,	0FFFFH,	08H,	0BH,	01H,	00H
$DGS	AUX_STR, 013H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	MEB_UNI, _nibble,	00H,	0FFFFH,	08H,	0BH,	01H,	00H
$DGS	AUX_STR, 027H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 02FH,		01H
$DGS	STA_SYM, _D_Stack,	U,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _NZPhaseDB,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	04H,	04H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _RearLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0EH,	07H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _FrontLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0EH,	07H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _WidRearLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0EH,	07H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _RearMLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	014H,	0AH,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _FrontMLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	014H,	0AH,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _WidRearMLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	014H,	0AH,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _FVPhaseDB,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	04H,	04H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_FVRLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0EH,	07H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_FVFLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0CH,	06H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_FVWLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0CH,	06H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_AdcChannel,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	03H,	03H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_WtParametor,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0DCH,	06EH,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_WtSetTemp,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0AH,	05H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_SsSetTemp,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0AH,	05H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_DYFan,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	02H,	02H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_DYHeat_Turbo,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	06H,	06H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_DYHeat_Soft,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	06H,	06H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DRYPhaseDB,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	04H,	04H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DryLocation,	U,	U,	0500EH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0AH,	05H,	00H,	00H,	00H,	00H
$DGS	STA_SYM, _DT_EepBlockInit,	U,	U,	0500CH,	03H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	011H,	011H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _Deodorant_Fan_Oper,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	06AH,	01H,	00H
$DGS	BEG_FUN, ??bf_Deodorant_Fan_Oper,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 019H,		02H,	06AH
$DGS	REG_PAR, _speed,	06H,	0FFFFH,	010CH,	011H,	00H,	00H
$DGS	END_FUN, ??ef_Deodorant_Fan_Oper,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	GLV_SYM, _Deodorant_Fan_Control,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	08CH,	01H,	00H
$DGS	BEG_FUN, ??bf_Deodorant_Fan_Control,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 027H,		00H,	06EH
$DGS	BEG_BLK, ??bb00_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02H,		00H,	070H
$DGS	BEG_BLK, ??bb01_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	072H
$DGS	BEG_BLK, ??bb02_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 07H,		00H,	074H
$DGS	BEG_BLK, ??bb03_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	07CH
$DGS	END_BLK, ??eb03_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 013H
$DGS	END_BLK, ??eb02_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 019H
$DGS	END_BLK, ??eb01_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01AH
$DGS	BEG_BLK, ??bb04_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	07EH
$DGS	BEG_BLK, ??bb05_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01EH,		00H,	080H
$DGS	BEG_BLK, ??bb06_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 026H,		00H,	00H
$DGS	END_BLK, ??eb06_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02AH
$DGS	END_BLK, ??eb05_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 030H
$DGS	END_BLK, ??eb04_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 031H
$DGS	END_BLK, ??eb00_Deodorant_Fan_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 032H
$DGS	END_FUN, ??ef_Deodorant_Fan_Control,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	GLV_SYM, _C_DeodorantPwm10ms,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _Deodorant_SSON_Step,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _Deodorant_SSOFF_Step,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_Deodorant_OperTime,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_DeodorantFlag,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _F_SSON_Oper_Flag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H

	EXTRN	_F_SSON_Oper_Flag
	PUBLIC	_C_DeodorantPwm10ms
	PUBLIC	_Deodorant_SSON_Step
	PUBLIC	_Deodorant_SSOFF_Step
	PUBLIC	_T_Deodorant_OperTime
	PUBLIC	_F_DeodorantFlag
	PUBLIC	_Deodorant_Fan_Oper
	PUBLIC	_Deodorant_Fan_Control
_D_Stack	EQU	0FEF00H

@@BITS	BSEG

@@CNST	CSEG	MIRRORP
_NZPhaseDB:	DB	0AH	; 10
	DB	0CH	; 12
	DB	05H	; 5
	DB	03H	; 3
_RearLocation:	DW	03E8H	; 1000
	DW	05E6H	; 1510
	DW	0636H	; 1590
	DW	0686H	; 1670
	DW	06D6H	; 1750
	DW	0726H	; 1830
	DW	0834H	; 2100
_FrontLocation:	DW	03E8H	; 1000
	DW	05E6H	; 1510
	DW	0636H	; 1590
	DW	0686H	; 1670
	DW	06D6H	; 1750
	DW	0726H	; 1830
	DW	0834H	; 2100
_WidRearLocation:	DW	03E8H	; 1000
	DW	05E6H	; 1510
	DW	0636H	; 1590
	DW	0686H	; 1670
	DW	06D6H	; 1750
	DW	0726H	; 1830
	DW	0834H	; 2100
_RearMLocation:	DW	05DCH	; 1500
	DW	065EH	; 1630
	DW	05F0H	; 1520
	DW	067CH	; 1660
	DW	0640H	; 1600
	DW	06CCH	; 1740
	DW	0690H	; 1680
	DW	071CH	; 1820
	DW	06E0H	; 1760
	DW	076CH	; 1900
_FrontMLocation:	DW	05A0H	; 1440
	DW	062CH	; 1580
	DW	05F0H	; 1520
	DW	067CH	; 1660
	DW	0640H	; 1600
	DW	06CCH	; 1740
	DW	0690H	; 1680
	DW	071CH	; 1820
	DW	06E0H	; 1760
	DW	076CH	; 1900
_WidRearMLocation:	DW	05A0H	; 1440
	DW	062CH	; 1580
	DW	05F0H	; 1520
	DW	067CH	; 1660
	DW	0640H	; 1600
	DW	06CCH	; 1740
	DW	0690H	; 1680
	DW	071CH	; 1820
	DW	06E0H	; 1760
	DW	076CH	; 1900
_FVPhaseDB:	DB	090H	; 144
	DB	0C0H	; 192
	DB	060H	; 96
	DB	030H	; 48
_DT_FVRLocation:	DW	0654H	; 1620
	DW	074EH	; 1870
	DW	0780H	; 1920
	DW	07BCH	; 1980
	DW	07F8H	; 2040
	DW	0848H	; 2120
	DW	088EH	; 2190
_DT_FVFLocation:	DW	0654H	; 1620
	DW	0564H	; 1380
	DW	0550H	; 1360
	DW	0532H	; 1330
	DW	04F6H	; 1270
	DW	04CEH	; 1230
_DT_FVWLocation:	DW	0654H	; 1620
	DW	09BAH	; 2490
	DW	09ECH	; 2540
	DW	0A50H	; 2640
	DW	0A82H	; 2690
	DW	0B04H	; 2820
_DT_AdcChannel:	DB	00H	; 0
	DB	01H	; 1
	DB	02H	; 2
	DB	(1)
_DT_WtParametor:	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	00H	; 0
	DW	0C8H	; 200
	DW	0CDH	; 205
	DW	0DCH	; 220
	DW	0E1H	; 225
	DW	0EBH	; 235
	DW	0F0H	; 240
	DW	0FAH	; 250
	DW	0FFH	; 255
	DW	0109H	; 265
	DW	010EH	; 270
	DW	0118H	; 280
	DW	011DH	; 285
	DW	0122H	; 290
	DW	0127H	; 295
	DW	0131H	; 305
	DW	0136H	; 310
	DW	0140H	; 320
	DW	0145H	; 325
	DW	014AH	; 330
	DW	0154H	; 340
	DW	0159H	; 345
	DW	015EH	; 350
	DW	0163H	; 355
	DW	0168H	; 360
	DW	016DH	; 365
	DW	0172H	; 370
	DW	017CH	; 380
	DW	0186H	; 390
	DW	018BH	; 395
	DW	0190H	; 400
	DW	0195H	; 405
	DW	019AH	; 410
	DW	01A4H	; 420
	DW	01A9H	; 425
	DW	01AEH	; 430
	DW	01B8H	; 440
	DW	01BDH	; 445
	DW	01C7H	; 455
	DW	01CCH	; 460
	DW	01D6H	; 470
	DW	01DBH	; 475
	DW	01E0H	; 480
	DW	01E5H	; 485
	DW	01EAH	; 490
	DW	01EFH	; 495
	DW	01F4H	; 500
	DW	01F9H	; 505
	DW	01FEH	; 510
	DW	0208H	; 520
	DW	020DH	; 525
	DW	0217H	; 535
	DW	021CH	; 540
	DW	0226H	; 550
	DW	0230H	; 560
	DW	023AH	; 570
	DW	023FH	; 575
	DW	0249H	; 585
	DW	024EH	; 590
	DW	024EH	; 590
	DW	0253H	; 595
	DW	0258H	; 600
	DW	025DH	; 605
	DW	0262H	; 610
	DW	0267H	; 615
	DW	026CH	; 620
	DW	0271H	; 625
	DW	0276H	; 630
	DW	027BH	; 635
	DW	0285H	; 645
	DW	0285H	; 645
	DW	028AH	; 650
	DW	028AH	; 650
	DW	028AH	; 650
	DW	0294H	; 660
	DW	0294H	; 660
	DW	0294H	; 660
	DW	0294H	; 660
	DW	0294H	; 660
	DW	0294H	; 660
	DW	0294H	; 660
	DW	029EH	; 670
	DW	029EH	; 670
	DW	029EH	; 670
	DW	029EH	; 670
	DW	029EH	; 670
	DW	029EH	; 670
	DW	02A8H	; 680
	DW	02A8H	; 680
	DW	02A8H	; 680
	DW	02A8H	; 680
_DT_WtSetTemp:	DW	00H	; 0
	DW	014AH	; 330
	DW	0168H	; 360
	DW	018BH	; 395
	DW	032H	; 50
_DT_SsSetTemp:	DW	00H	; 0
	DW	0163H	; 355
	DW	0181H	; 385
	DW	01A7H	; 423
	DW	0127H	; 295
_DT_DYFan:	DB	032H	; 50
	DB	064H	; 100
_DT_DYHeat_Turbo:	DB	00H	; 0
	DB	04H	; 4
	DB	06H	; 6
	DB	07H	; 7
	DB	09H	; 9
	DB	0BH	; 11
_DT_DYHeat_Soft:	DB	00H	; 0
	DB	03H	; 3
	DB	05H	; 5
	DB	06H	; 6
	DB	07H	; 7
	DB	08H	; 8
_DRYPhaseDB:	DB	0CH	; 12
	DB	06H	; 6
	DB	03H	; 3
	DB	09H	; 9
_DryLocation:	DW	03E8H	; 1000
	DW	04B0H	; 1200
	DW	0578H	; 1400
	DW	0640H	; 1600
	DW	079EH	; 1950
_DT_EepBlockInit:	DB	00H	; 0
	DB	00H	; 0
	DB	080H	; 128
	DB	022H	; 34
	DB	022H	; 34
	DB	022H	; 34
	DB	080H	; 128
	DB	035H	; 53
	DB	040H	; 64
	DB	080H	; 128
	DB	00H	; 0
	DB	020H	; 32
	DB	010H	; 16
	DB	08H	; 8
	DB	04H	; 4
	DB	02H	; 2
	DB	02H	; 2
	DB	(1)

@@R_INIT	CSEG	UNIT64KP

@@INIT	DSEG	BASEP

@@DATA	DSEG	BASEP
_C_DeodorantPwm10ms:	DS	(2)
_Deodorant_SSON_Step:	DS	(1)
_Deodorant_SSOFF_Step:	DS	(1)
_T_Deodorant_OperTime:	DS	(1)
_F_DeodorantFlag:	DS	(1)

@@R_INIS	CSEG	UNIT64KP

@@INIS	DSEG	SADDRP

@@DATS	DSEG	SADDRP

@@CNSTL	CSEG	PAGE64KP

@@RLINIT	CSEG	UNIT64KP

@@INITL	DSEG	UNIT64KP

@@DATAL	DSEG	UNIT64KP

@@CALT	CSEG	CALLT0

; line    22
; line    23
; line    24
; line    25
; line    26
; line    27
; line    28
; line    39
; line    52
; line    59
; line    67
; line   101
; line   113
; line   122
; line   130
; line   135
; line   142
; line   143
; line    17
; line    27
; line    28
; line    29
; line    30
; line    31
; line    32
; line    37
; line    38
; line    39
; line    38
; line    39
; line    44
; line    45
; line    46
; line    47
; line    48
; line    49
; line    35
; line    36
; line    37
; line    38
; line    39
; line    40
; line    44
; line    51
; line    52
; line    53
; line    58
; line    59
; line    60
; line    64
; line    65
; line    66
; line    67
; line    68
; line    69
; line    70
; line    71
; line    72
; line    73
; line    74
; line    75
; line    76
; line   102
; line   103
; line   104
; line   105
; line   106
; line   107
; line   108
; line   112
; line   114
; line   115
; line   116
; line   118
; line   119
; line   120
; line   121
; line   122
; line   123
; line   124
; line   125
; line   126
; line   127
; line   128
; line   129
; line   130
; line   131
; line   132
; line   133
; line   134
; line   136
; line    38
; line    39
; line    40
; line    41
; line    44
; line    29
; line    30
; line    31
; line    32
; line    37
; line    38
; line    32
; line    33
; line    38
; line    39
; line    32
; line    33
; line    34
; line    35
; line    36
; line    37
; line    43
; line    44
; line    45
; line    46
; line    47
; line    48
; line    51
; line    56
; line    59
; line    84
; line    85
; line    86
; line    87
; line    88
; line    89
; line    90
; line    91
; line    92
; line    93
; line    98
; line    99
; line   100
; line   101
; line   102
; line   103
; line   104
; line   105
; line   106
; line   107
; line   108
; line   109
; line   110
; line   111
; line   112
; line   114
; line   115
; line   116
; line   117
; line   118
; line   119
; line   121
; line   127
; line   137
; line   138
; line    34
; line    35
; line    40
; line    41
; line    42
; line    43
; line    44
; line    51
; line    57
; line    58
; line    59
; line    60
; line    61
; line    62
; line    63
; line    93
; line    94
; line    95
; line    96
; line    97
; line    98
; line    99
; line   100
; line   101
; line   102
; line   104
; line   105
; line   112
; line   113
; line   114
; line   118
; line   119
; line   120
; line   121
; line   122
; line   123
; line   124
; line   125
; line   126
; line   127
; line   129
; line   130
; line   131
; line   132
; line   133
; line   136
; line   143
; line   148
; line   165
; line   176
; line   193
; line   210
; line   222
; line   227
; line   245
; line   246
; line   247
; line   248
; line   249
; line   250
; line   251
; line   252
; line   253
; line   254
; line   255
; line   256
; line   257
; line   258
; line   259
; line   260
; line   261
; line   262
; line    75
; line    76
; line    77
; line    78
; line    79
; line    80
; line    81
; line    82
; line    83
; line    84
; line    88
; line    89
; line    90
; line    91
; line    92
; line    93
; line    94
; line    95
; line    96
; line    97
; line   100
; line   101
; line   102
; line   103
; line   104
; line   105
; line   106
; line   114
; line   116
; line   117
; line   118
; line   119
; line   120
; line   121
; line   123
; line   128
; line   129
; line   130
; line   131
; line   132
; line   133
; line   134
; line   135
; line   136
; line   137
; line   138
; line   141
; line   143
; line   144
; line   145
; line   147
; line   148
; line   150
; line   151
; line   152
; line   153
; line   155
; line   156
; line   157
; line   158
; line    43
; line    44
; line    45
; line    46
; line    47
; line    55
; line    57
; line    58
; line    59
; line    60
; line    61
; line    62
; line    63
; line    64
; line    65
; line    68
; line    69
; line    71
; line    73
; line    76
; line    78
; line    81
; line    82
; line    83
; line    84
; line    86
; line    37
; line    44
; line    46
; line    51
; line    54
; line    63
; line    64
; line    65
; line    66
; line    67
; line    68
; line    73
; line    74
; line    75
; line    76
; line    79
; line    80
; line    81
; line    82
; line    84
; line    85
; line    87
; line    88
; line    89
; line    90
; line    92
; line    94
; line    45
; line    46
; line    47
; line    48
; line    49
; line    50
; line    51
; line    52
; line    53
; line    56
; line    57
; line    58
; line    59
; line    60
; line    61
; line    62
; line    63
; line    64
; line    65
; line    66
; line    75
; line    79
; line    80
; line    81
; line    82
; line    83
; line    84
; line    85
; line    86
; line    87
; line    88
; line    89
; line    90
; line    91
; line    92
; line    93
; line    94
; line    95
; line    96
; line    97
; line    99
; line   100
; line   101
; line   102
; line   103
; line   104
; line   144
; line    34
; line    35
; line    36
; line    37
; line    38
; line    39
; line    40
; line    41
; line    42
; line    43
; line    44
; line    45
; line    47
; line    48
; line    49
; line    50
; line    51
; line    52
; line    53
; line    54
; line    21
; line    22
; line    23
; line    39
; line    46
; line    63
; line    71
; line    76
; line    77
; line    78
; line   100
; line   121
; line   132
; line   147
; line   177
; line   178
; line   189
; line   198
; line   208
; line   219
; line   229
; line   240
; line   252
; line   263
; line   283
; line   295
; line   309
; line   328
; line   339
; line   352
; line   366
; line   380
; line   391
; line   443
; line   444
; line   445
; line   446
; line   447
; line   448
; line   449
; line   450
; line   451
; line   452
; line   453
; line   454
; line   455
; line   456
; line   457
; line   458
; line   473
; line   476
; line   477
; line   478
; line   479
; line   480
; line   482
; line   483
; line   484
; line   485
; line   486
; line   487
; line   488
; line   489
; line   490
; line   496
; line   498
; line   499
; line   500
; line   501
; line   504
; line   505
; line   506
; line   507
; line   508
; line   509
; line   510
; line    25

@@CODEL	CSEG
_Deodorant_Fan_Oper:
$DGL	1,99
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_Deodorant_Fan_Oper:
; line    27
$DGL	0,3
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_C_DeodorantPwm10ms				;[INF] 3, 1
	bnz	$?L0003						;[INF] 2, 4
	mov	x,#064H	; 100 					;[INF] 2, 1
	movw	!_C_DeodorantPwm10ms,ax				;[INF] 3, 1
	br	$?L0004						;[INF] 2, 3
?L0003:
	decw	!_C_DeodorantPwm10ms				;[INF] 3, 2
?L0004:
; line    29
$DGL	0,5
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,!_C_DeodorantPwm10ms				;[INF] 3, 1
	cmpw	ax,bc						;[INF] 1, 1
	bnc	$?L0005						;[INF] 2, 4
	set1	P14.6						;[INF] 3, 2
	set1	CY						;[INF] 2, 1
	br	$?L0006						;[INF] 2, 3
?L0005:
	clr1	P14.6						;[INF] 3, 2
	clr1	CY						;[INF] 2, 1
?L0006:
; line    30
$DGL	0,6
??ef_Deodorant_Fan_Oper:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Deodorant_Fan_Oper:
; line    39
_Deodorant_Fan_Control:
$DGL	1,106
??bf_Deodorant_Fan_Control:
; line    40
$DGL	0,2
	mov	a,!_F_DeodorantFlag				;[INF] 3, 1
	bf	a.0,$?L0021					;[INF] 3, 5
??bb00_Deodorant_Fan_Control:
; line    42
$DGL	0,4
	mov	a,!_F_SSON_Oper_Flag				;[INF] 3, 1
	bf	a.0,$?L0011					;[INF] 3, 5
??bb01_Deodorant_Fan_Control:
; line    43
$DGL	0,5
	clrb	!_Deodorant_SSOFF_Step				;[INF] 3, 1
; line    44
$DGL	0,6
	mov	a,!_Deodorant_SSON_Step				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0014						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0015						;[INF] 2, 4
	br	$?L0016						;[INF] 2, 3
; line    45
??bb02_Deodorant_Fan_Control:
; line    46
?L0014:
; line    47
$DGL	0,9
	mov	!_T_Deodorant_OperTime,#014H	; 20 		;[INF] 4, 1
; line    48
$DGL	0,10
	oneb	!_Deodorant_SSON_Step				;[INF] 3, 1
; line    49
$DGL	0,11
	ret							;[INF] 1, 6
; line    51
?L0015:
; line    52
$DGL	0,14
	movw	ax,#064H	; 100 				;[INF] 3, 1
	call	!!_Deodorant_Fan_Oper				;[INF] 4, 3
; line    53
$DGL	0,15
	cmp0	!_T_Deodorant_OperTime				;[INF] 3, 1
	bnz	$?L0021						;[INF] 2, 4
??bb03_Deodorant_Fan_Control:
; line    54
$DGL	0,16
	clrw	ax						;[INF] 1, 1
	call	!!_Deodorant_Fan_Oper				;[INF] 4, 3
; line    55
$DGL	0,17
	clr1	!_F_DeodorantFlag.0				;[INF] 4, 2
; line    56
$DGL	0,18
	clrb	!_Deodorant_SSON_Step				;[INF] 3, 1
??eb03_Deodorant_Fan_Control:
; line    57
; line    58
$DGL	0,20
	ret							;[INF] 1, 6
; line    60
?L0016:
; line    61
$DGL	0,23
	clrb	!_Deodorant_SSON_Step				;[INF] 3, 1
; line    62
$DGL	0,24
	ret							;[INF] 1, 6
??eb02_Deodorant_Fan_Control:
; line    63
??eb01_Deodorant_Fan_Control:
; line    65
?L0011:
??bb04_Deodorant_Fan_Control:
; line    66
$DGL	0,28
	clrb	!_Deodorant_SSON_Step				;[INF] 3, 1
; line    67
$DGL	0,29
	mov	a,!_Deodorant_SSOFF_Step			;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0022						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0023						;[INF] 2, 4
	br	$?L0024						;[INF] 2, 3
; line    68
??bb05_Deodorant_Fan_Control:
; line    69
?L0022:
; line    70
$DGL	0,32
	oneb	!_T_Deodorant_OperTime				;[INF] 3, 1
; line    71
$DGL	0,33
	oneb	!_Deodorant_SSOFF_Step				;[INF] 3, 1
; line    72
$DGL	0,34
	ret							;[INF] 1, 6
; line    74
?L0023:
; line    75
$DGL	0,37
	movw	ax,#064H	; 100 				;[INF] 3, 1
	call	!!_Deodorant_Fan_Oper				;[INF] 4, 3
; line    76
$DGL	0,38
	cmp0	!_T_Deodorant_OperTime				;[INF] 3, 1
	bnz	$?L0021						;[INF] 2, 4
??bb06_Deodorant_Fan_Control:
; line    77
$DGL	0,39
	clrw	ax						;[INF] 1, 1
	call	!!_Deodorant_Fan_Oper				;[INF] 4, 3
; line    78
$DGL	0,40
	clr1	!_F_DeodorantFlag.0				;[INF] 4, 2
; line    79
$DGL	0,41
	clrb	!_Deodorant_SSOFF_Step				;[INF] 3, 1
??eb06_Deodorant_Fan_Control:
; line    80
; line    81
$DGL	0,43
	ret							;[INF] 1, 6
; line    83
?L0024:
; line    84
$DGL	0,46
	clrb	!_Deodorant_SSOFF_Step				;[INF] 3, 1
; line    85
??eb05_Deodorant_Fan_Control:
; line    86
?L0021:
??eb04_Deodorant_Fan_Control:
; line    87
??eb00_Deodorant_Fan_Control:
; line    88
; line    89
$DGL	0,51
??ef_Deodorant_Fan_Control:
	ret							;[INF] 1, 6
??ee_Deodorant_Fan_Control:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\07_deodorant.c
;
; $FUNC Deodorant_Fan_Oper(25)
;	void=(unsigned char speed:x)
;	CODE SIZE= 41 bytes, CLOCK_SIZE= 40 clocks, STACK_SIZE= 2 bytes
;
; $FUNC Deodorant_Fan_Control(39)
;	void=(void)
;	CODE SIZE= 113 bytes, CLOCK_SIZE= 116 clocks, STACK_SIZE= 4 bytes
;
; $CALL Deodorant_Fan_Oper(52)
;	void=(int:ax)
;
; $CALL Deodorant_Fan_Oper(54)
;	void=(int:ax)
;
; $CALL Deodorant_Fan_Oper(75)
;	void=(int:ax)
;
; $CALL Deodorant_Fan_Oper(77)
;	void=(int:ax)

; Target chip : R5F100LE
; Device file : V1.14 
