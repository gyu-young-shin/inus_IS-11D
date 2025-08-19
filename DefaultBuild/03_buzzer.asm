; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:29

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\03_buzzer.c -oDefaultBuild -_msgoff -
;             qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSourc
;             e\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\03_buzzer.c
; Asm-file  : DefaultBuild\03_buzzer.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		07AH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 03_buzzer.c
$DGS	MOD_NAM, 03_buzzer,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	SEC_NAM, subCODEL,	U,	U,	00H,	078H,	00H,	00H
$DGS	SEC_NAM, @@BASE,	U,	U,	00H,	078H,	00H,	00H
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
$DGS	GLV_SYM, _ToneGen_Init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	048H,	01H,	00H
$DGS	BEG_FUN, ??bf_ToneGen_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	042H
$DGS	BEG_BLK, ??bb00_ToneGen_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	00H
$DGS	END_BLK, ??eb00_ToneGen_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_FUN, ??ef_ToneGen_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	GLV_SYM, _ToneGen,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	07AH,	01H,	00H
$DGS	BEG_FUN, ??bf_ToneGen,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 035H,		00H,	04CH
$DGS	BEG_BLK, ??bb00_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	050H
$DGS	END_BLK, ??eb00_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb01_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	052H
$DGS	BEG_BLK, ??bb02_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01CH,		00H,	054H
$DGS	BEG_BLK, ??bb03_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 023H,		00H,	058H
$DGS	END_BLK, ??eb03_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 027H
$DGS	BEG_BLK, ??bb04_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02AH,		00H,	05CH
$DGS	END_BLK, ??eb04_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02EH
$DGS	BEG_BLK, ??bb05_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 031H,		00H,	060H
$DGS	END_BLK, ??eb05_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 035H
$DGS	BEG_BLK, ??bb06_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 038H,		00H,	064H
$DGS	END_BLK, ??eb06_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03CH
$DGS	BEG_BLK, ??bb07_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03FH,		00H,	068H
$DGS	END_BLK, ??eb07_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 043H
$DGS	BEG_BLK, ??bb08_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 046H,		00H,	06EH
$DGS	END_BLK, ??eb08_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04BH
$DGS	END_BLK, ??eb02_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 053H
$DGS	BEG_BLK, ??bb09_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 056H,		00H,	070H
$DGS	BEG_BLK, ??bb0A_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 059H,		00H,	00H
$DGS	END_BLK, ??eb0A_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05BH
$DGS	END_BLK, ??eb09_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05CH
$DGS	END_BLK, ??eb01_ToneGen,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 063H
$DGS	END_FUN, ??ef_ToneGen,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 064H
$DGS	GLV_SYM, _T_BuzzerOnTime,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _ToneStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _ToneStep_Sub1,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _ToneStep_Sub2,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _ToneStep_Sub3,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_BuzzerOnOff,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H

	EXTRN	_M_Program
	PUBLIC	_T_BuzzerOnTime
	PUBLIC	_ToneStep
	PUBLIC	_ToneStep_Sub1
	PUBLIC	_ToneStep_Sub2
	PUBLIC	_ToneStep_Sub3
	PUBLIC	_M_BuzzerOnOff
	PUBLIC	_ToneGen_Init
	PUBLIC	_ToneGen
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
_T_BuzzerOnTime:	DS	(1)
_ToneStep:	DS	(1)
_ToneStep_Sub1:	DS	(1)
_ToneStep_Sub2:	DS	(1)
_ToneStep_Sub3:	DS	(1)
_M_BuzzerOnOff:	DS	(1)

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
; line    32
; line    33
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
; line    27

subCODEL	CSEG
_ToneGen_Init:
$DGL	1,62
??bf_ToneGen_Init:
; line    29
$DGL	0,3
	mov	a,!_M_Program					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0004						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	bz	$?L0003						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	ret							;[INF] 1, 6
??bb00_ToneGen_Init:
; line    30
?L0004:
; line    31
$DGL	0,5
	clrb	!_ToneStep					;[INF] 3, 1
; line    32
$DGL	0,6
	clrb	!_ToneStep_Sub1					;[INF] 3, 1
; line    33
$DGL	0,7
	mov	a,CKS0						;[INF] 2, 1
	and	a,#07FH	; 127 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    34
$DGL	0,8
	clrb	!_T_BuzzerOnTime				;[INF] 3, 1
; line    35
$DGL	0,9
	oneb	!_M_BuzzerOnOff					;[INF] 3, 1
; line    36
; line    37
; line    38
; line    39
; line    40
; line    41
; line    42
??eb00_ToneGen_Init:
; line    43
?L0003:
; line    44
$DGL	0,18
??ef_ToneGen_Init:
	ret							;[INF] 1, 6
??ee_ToneGen_Init:
; line    53
_ToneGen:
$DGL	1,72
??bf_ToneGen:
; line    55
$DGL	0,3
	cmp0	!_M_BuzzerOnOff					;[INF] 3, 1
	sknz							;[INF] 2, 1
	br	$!?L0014					;[INF] 3, 3
??bb00_ToneGen:
; line    56
??eb00_ToneGen:
; line    57
; line    58
$DGL	0,6
	mov	a,!_ToneStep					;[INF] 3, 1
	dec	a						;[INF] 1, 1
	bz	$?L0015						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0016						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0017						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0018						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0019						;[INF] 2, 4
	sub	a,#0F9H	; 249 					;[INF] 2, 1
	sknz							;[INF] 2, 1
	br	$!?L0020					;[INF] 3, 3
	br	$!?L0021					;[INF] 3, 3
??bb01_ToneGen:
; line    59
?L0015:
; line    60
$DGL	0,8
	mov	!_T_BuzzerOnTime,#0AH	; 10 			;[INF] 4, 1
; line    61
$DGL	0,9
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    62
$DGL	0,10
	mov	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
; line    63
$DGL	0,11
	ret							;[INF] 1, 6
; line    64
?L0016:
; line    65
$DGL	0,13
	mov	!_T_BuzzerOnTime,#01EH	; 30 			;[INF] 4, 1
; line    66
$DGL	0,14
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    67
$DGL	0,15
	mov	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
; line    68
$DGL	0,16
	ret							;[INF] 1, 6
; line    69
?L0017:
; line    70
$DGL	0,18
	mov	!_T_BuzzerOnTime,#01EH	; 30 			;[INF] 4, 1
; line    71
$DGL	0,19
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    72
$DGL	0,20
	mov	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
; line    73
$DGL	0,21
	ret							;[INF] 1, 6
; line    74
?L0018:
; line    75
$DGL	0,23
	mov	!_T_BuzzerOnTime,#028H	; 40 			;[INF] 4, 1
; line    76
$DGL	0,24
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    77
$DGL	0,25
	mov	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
; line    78
$DGL	0,26
	ret							;[INF] 1, 6
; line    79
?L0019:
; line    80
$DGL	0,28
	mov	a,!_ToneStep_Sub1				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0025						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0026						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0027						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0028						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0029						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0030						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0031						;[INF] 2, 4
	br	$!?L0032					;[INF] 3, 3
??bb02_ToneGen:
; line    81
?L0025:
; line    82
$DGL	0,30
	mov	!_T_BuzzerOnTime,#0AH	; 10 			;[INF] 4, 1
; line    83
$DGL	0,31
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    84
$DGL	0,32
	oneb	!_ToneStep_Sub1					;[INF] 3, 1
; line    85
$DGL	0,33
	br	$!?L0024					;[INF] 3, 3
; line    86
?L0026:
; line    87
$DGL	0,35
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	bnz	$?L0035						;[INF] 2, 4
??bb03_ToneGen:
; line    88
$DGL	0,36
	mov	!_T_BuzzerOnTime,#05H	; 5 			;[INF] 4, 1
; line    89
$DGL	0,37
	mov	a,CKS0						;[INF] 2, 1
	and	a,#07FH	; 127 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    90
$DGL	0,38
	mov	!_ToneStep_Sub1,#02H	; 2 			;[INF] 4, 1
??eb03_ToneGen:
; line    91
?L0035:
; line    92
$DGL	0,40
	br	$?L0024						;[INF] 2, 3
; line    93
?L0027:
; line    94
$DGL	0,42
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	bnz	$?L0037						;[INF] 2, 4
??bb04_ToneGen:
; line    95
$DGL	0,43
	mov	!_T_BuzzerOnTime,#0AH	; 10 			;[INF] 4, 1
; line    96
$DGL	0,44
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line    97
$DGL	0,45
	mov	!_ToneStep_Sub1,#03H	; 3 			;[INF] 4, 1
??eb04_ToneGen:
; line    98
?L0037:
; line    99
$DGL	0,47
	br	$?L0024						;[INF] 2, 3
; line   100
?L0028:
; line   101
$DGL	0,49
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	bnz	$?L0024						;[INF] 2, 4
??bb05_ToneGen:
; line   102
$DGL	0,50
	mov	!_T_BuzzerOnTime,#05H	; 5 			;[INF] 4, 1
; line   103
$DGL	0,51
	mov	a,CKS0						;[INF] 2, 1
	and	a,#07FH	; 127 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line   104
$DGL	0,52
	mov	!_ToneStep_Sub1,#04H	; 4 			;[INF] 4, 1
??eb05_ToneGen:
; line   105
; line   106
$DGL	0,54
	br	$?L0024						;[INF] 2, 3
; line   107
?L0029:
; line   108
$DGL	0,56
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	bnz	$?L0024						;[INF] 2, 4
??bb06_ToneGen:
; line   109
$DGL	0,57
	mov	!_T_BuzzerOnTime,#0AH	; 10 			;[INF] 4, 1
; line   110
$DGL	0,58
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line   111
$DGL	0,59
	mov	!_ToneStep_Sub1,#05H	; 5 			;[INF] 4, 1
??eb06_ToneGen:
; line   112
; line   113
$DGL	0,61
	ret							;[INF] 1, 6
; line   114
?L0030:
; line   115
$DGL	0,63
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	bnz	$?L0014						;[INF] 2, 4
??bb07_ToneGen:
; line   116
$DGL	0,64
	mov	!_T_BuzzerOnTime,#05H	; 5 			;[INF] 4, 1
; line   117
$DGL	0,65
	mov	a,CKS0						;[INF] 2, 1
	and	a,#07FH	; 127 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line   118
$DGL	0,66
	mov	!_ToneStep_Sub1,#06H	; 6 			;[INF] 4, 1
??eb07_ToneGen:
; line   119
; line   120
$DGL	0,68
	ret							;[INF] 1, 6
; line   121
?L0031:
; line   122
$DGL	0,70
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	bnz	$?L0014						;[INF] 2, 4
??bb08_ToneGen:
; line   123
$DGL	0,71
	mov	!_T_BuzzerOnTime,#0AH	; 10 			;[INF] 4, 1
; line   124
$DGL	0,72
	mov	a,CKS0						;[INF] 2, 1
	or	a,#086H	; 134 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line   125
$DGL	0,73
	clrb	!_ToneStep_Sub1					;[INF] 3, 1
; line   126
$DGL	0,74
	mov	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
??eb08_ToneGen:
; line   127
; line   128
$DGL	0,76
	ret							;[INF] 1, 6
; line   129
?L0032:
; line   130
$DGL	0,78
	clrb	!_T_BuzzerOnTime				;[INF] 3, 1
; line   131
$DGL	0,79
	mov	a,CKS0						;[INF] 2, 1
	and	a,#07FH	; 127 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line   132
$DGL	0,80
	clrb	!_ToneStep_Sub1					;[INF] 3, 1
; line   133
$DGL	0,81
	mov	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
; line   134
$DGL	0,82
	ret							;[INF] 1, 6
??eb02_ToneGen:
; line   135
?L0024:
; line   136
$DGL	0,84
	ret							;[INF] 1, 6
; line   137
?L0020:
; line   138
$DGL	0,86
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	bnz	$?L0014						;[INF] 2, 4
??bb09_ToneGen:
; line   139
$DGL	0,87
	mov	a,CKS0						;[INF] 2, 1
	and	a,#07FH	; 127 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line   141
$DGL	0,89
	cmp	!_M_BuzzerOnOff,#02H	; 2 			;[INF] 4, 1
	bnz	$?L0014						;[INF] 2, 4
??bb0A_ToneGen:
; line   142
$DGL	0,90
	clrb	!_M_BuzzerOnOff					;[INF] 3, 1
??eb0A_ToneGen:
; line   143
??eb09_ToneGen:
; line   144
; line   145
$DGL	0,93
	ret							;[INF] 1, 6
; line   146
?L0021:
; line   147
$DGL	0,95
	clrb	!_T_BuzzerOnTime				;[INF] 3, 1
; line   148
$DGL	0,96
	mov	a,CKS0						;[INF] 2, 1
	and	a,#07FH	; 127 					;[INF] 2, 1
	mov	CKS0,a						;[INF] 2, 1
; line   149
$DGL	0,97
	mov	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
; line   150
??eb01_ToneGen:
; line   151
?L0014:
; line   152
; line   152
$DGL	0,100
??ef_ToneGen:
	ret							;[INF] 1, 6
??ee_ToneGen:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\03_buzzer.c
;
; $FUNC ToneGen_Init(27)
;	void=(void)
;	CODE SIZE= 32 bytes, CLOCK_SIZE= 31 clocks, STACK_SIZE= 0 bytes
;
; $FUNC ToneGen(53)
;	void=(void)
;	CODE SIZE= 318 bytes, CLOCK_SIZE= 267 clocks, STACK_SIZE= 0 bytes

; Target chip : R5F100LE
; Device file : V1.14 
