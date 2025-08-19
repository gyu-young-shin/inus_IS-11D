; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:31

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\20_timer.c -oDefaultBuild -_msgoff -q
;             x2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSource
;             \smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\20_timer.c
; Asm-file  : DefaultBuild\20_timer.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		01C5H,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 20_timer.c
$DGS	MOD_NAM, 20_timer,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	SEC_NAM, @@VECT30,	U,	U,	00H,	078H,	00H,	00H
$DGS	STR_STR, .0fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 01H,		028H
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
$DGS	AUX_EOS, 014H,		01H
$DGS	STR_STR, .1fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 01H,		030H
$DGS	BIT_FLD, _lo,		00H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	BIT_FLD, _hi,		04H,	0FFFFH,	0CH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 028H,		01H
$DGS	UNI_TAG, .2fake,	00H,	0FFFEH,	09H,	0CH,	01H,	00H
$DGS	AUX_TAG, 01H,		039H
$DGS	MEB_UNI, _byte,		00H,	0FFFFH,	0CH,	0BH,	00H,	00H
$DGS	MEB_UNI, _Bit,		00H,	0FFFFH,	08H,	0BH,	01H,	00H
$DGS	AUX_STR, 014H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	MEB_UNI, _nibble,	00H,	0FFFFH,	08H,	0BH,	01H,	00H
$DGS	AUX_STR, 028H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 030H,		01H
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
$DGS	GLV_SYM, _Timer_Init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	06EH,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 02BH,		00H,	068H
$DGS	BEG_BLK, ??bb00_Timer_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	00H
$DGS	END_BLK, ??eb00_Timer_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 014H
$DGS	END_FUN, ??ef_Timer_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 015H
$DGS	GLV_SYM, _R_TAU0_CH2_Int,	U,	U,	0E001H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	084H,	00H,	00H
$DGS	BEG_FUN, ??bf_R_TAU0_CH2_Int,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 048H,		016H,	076H
$DGS	STA_SYM, _C_Timer1ms,	?L0012,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _C_Timer100us,	?L0013,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _C_Timer10ms,	?L0014,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _C_Timer100ms,	?L0015,	U,	0CH,	03H,	00H,	00H
$DGS	BEG_BLK, ??bb00_R_TAU0_CH2_Int,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	078H
$DGS	BEG_BLK, ??bb01_R_TAU0_CH2_Int,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	07AH
$DGS	BEG_BLK, ??bb02_R_TAU0_CH2_Int,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 013H,		00H,	00H
$DGS	END_BLK, ??eb02_R_TAU0_CH2_Int,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	END_BLK, ??eb01_R_TAU0_CH2_Int,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 017H
$DGS	END_BLK, ??eb00_R_TAU0_CH2_Int,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 018H
$DGS	END_FUN, ??ef_R_TAU0_CH2_Int,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 019H
$DGS	GLV_SYM, _Timer,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0A7H,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 068H,		00H,	08DH
$DGS	STA_SYM, _C_Time1s,	?L0024,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _C_Time10s,	?L0025,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _C_Time1min,	?L0026,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _C_Time10min,	?L0027,	U,	0CH,	03H,	00H,	00H
$DGS	STA_SYM, _C_Time1h,	?L0028,	U,	0CH,	03H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	091H
$DGS	END_BLK, ??eb00_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	BEG_BLK, ??bb01_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0EH,		00H,	095H
$DGS	END_BLK, ??eb01_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	BEG_BLK, ??bb02_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 014H,		00H,	099H
$DGS	END_BLK, ??eb02_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 018H
$DGS	BEG_BLK, ??bb03_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01AH,		00H,	09DH
$DGS	END_BLK, ??eb03_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01EH
$DGS	BEG_BLK, ??bb04_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 020H,		00H,	0A1H
$DGS	END_BLK, ??eb04_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 024H
$DGS	BEG_BLK, ??bb05_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 026H,		00H,	00H
$DGS	END_BLK, ??eb05_Timer,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 029H
$DGS	END_FUN, ??ef_Timer,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 02AH
$DGS	STA_SYM, _Timer100us,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0CDH,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer100us,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 09AH,		00H,	0ABH
$DGS	BEG_BLK, ??bb00_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0AFH
$DGS	END_BLK, ??eb00_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04H
$DGS	BEG_BLK, ??bb01_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	0B3H
$DGS	END_BLK, ??eb01_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb02_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 07H,		00H,	0B7H
$DGS	END_BLK, ??eb02_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 09H
$DGS	BEG_BLK, ??bb03_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0B9H
$DGS	BEG_BLK, ??bb04_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0EH,		00H,	0BBH
$DGS	BEG_BLK, ??bb05_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	0BDH
$DGS	BEG_BLK, ??bb06_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02FH,		00H,	0C7H
$DGS	END_BLK, ??eb06_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 031H
$DGS	END_BLK, ??eb05_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	END_BLK, ??eb04_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 034H
$DGS	END_BLK, ??eb03_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 035H
$DGS	BEG_BLK, ??bb07_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 035H,		00H,	00H
$DGS	END_BLK, ??eb07_Timer100us,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 037H
$DGS	END_FUN, ??ef_Timer100us,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 038H
$DGS	STA_SYM, _Timer1ms,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0E7H,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer1ms,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0DAH,		00H,	0D1H
$DGS	BEG_BLK, ??bb00_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	0D5H
$DGS	END_BLK, ??eb00_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	BEG_BLK, ??bb01_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0D9H
$DGS	END_BLK, ??eb01_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04H
$DGS	BEG_BLK, ??bb02_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	0DDH
$DGS	END_BLK, ??eb02_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb03_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 07H,		00H,	0E1H
$DGS	END_BLK, ??eb03_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	BEG_BLK, ??bb04_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	00H
$DGS	END_BLK, ??eb04_Timer1ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	END_FUN, ??ef_Timer1ms,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 09H
$DGS	STA_SYM, _Timer10ms,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	013DH,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer10ms,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0EBH,		00H,	0EBH
$DGS	BEG_BLK, ??bb00_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0EFH
$DGS	END_BLK, ??eb00_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04H
$DGS	BEG_BLK, ??bb01_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	0F3H
$DGS	END_BLK, ??eb01_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb02_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	0F7H
$DGS	END_BLK, ??eb02_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	BEG_BLK, ??bb03_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 07H,		00H,	0FBH
$DGS	END_BLK, ??eb03_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	BEG_BLK, ??bb04_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0FFH
$DGS	END_BLK, ??eb04_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	BEG_BLK, ??bb05_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 09H,		00H,	0103H
$DGS	END_BLK, ??eb05_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 09H
$DGS	BEG_BLK, ??bb06_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	0107H
$DGS	END_BLK, ??eb06_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	BEG_BLK, ??bb07_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	010BH
$DGS	END_BLK, ??eb07_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	BEG_BLK, ??bb08_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0CH,		00H,	010FH
$DGS	END_BLK, ??eb08_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	BEG_BLK, ??bb09_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	0113H
$DGS	END_BLK, ??eb09_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb0A_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0EH,		00H,	0117H
$DGS	END_BLK, ??eb0A_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	BEG_BLK, ??bb0B_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	011BH
$DGS	END_BLK, ??eb0B_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	BEG_BLK, ??bb0C_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 010H,		00H,	011FH
$DGS	END_BLK, ??eb0C_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	BEG_BLK, ??bb0D_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 011H,		00H,	0123H
$DGS	END_BLK, ??eb0D_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	BEG_BLK, ??bb0E_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 013H,		00H,	0127H
$DGS	END_BLK, ??eb0E_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	BEG_BLK, ??bb0F_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 016H,		00H,	0129H
$DGS	BEG_BLK, ??bb10_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 017H,		00H,	012FH
$DGS	END_BLK, ??eb10_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 019H
$DGS	END_BLK, ??eb0F_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01AH
$DGS	BEG_BLK, ??bb11_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01CH,		00H,	0133H
$DGS	END_BLK, ??eb11_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01EH
$DGS	BEG_BLK, ??bb12_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01FH,		00H,	0137H
$DGS	END_BLK, ??eb12_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	BEG_BLK, ??bb13_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 022H,		00H,	00H
$DGS	END_BLK, ??eb13_Timer10ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 024H
$DGS	END_FUN, ??ef_Timer10ms,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 025H
$DGS	STA_SYM, _Timer100ms,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	018FH,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer100ms,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0118H,		00H,	0141H
$DGS	BEG_BLK, ??bb00_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	0145H
$DGS	END_BLK, ??eb00_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	BEG_BLK, ??bb01_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0149H
$DGS	END_BLK, ??eb01_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04H
$DGS	BEG_BLK, ??bb02_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	014DH
$DGS	END_BLK, ??eb02_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb03_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	0151H
$DGS	END_BLK, ??eb03_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	BEG_BLK, ??bb04_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 07H,		00H,	0155H
$DGS	END_BLK, ??eb04_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	BEG_BLK, ??bb05_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0159H
$DGS	END_BLK, ??eb05_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	BEG_BLK, ??bb06_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 09H,		00H,	015DH
$DGS	END_BLK, ??eb06_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 09H
$DGS	BEG_BLK, ??bb07_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	0161H
$DGS	END_BLK, ??eb07_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	BEG_BLK, ??bb08_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0165H
$DGS	END_BLK, ??eb08_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	BEG_BLK, ??bb09_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0CH,		00H,	0169H
$DGS	END_BLK, ??eb09_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	BEG_BLK, ??bb0A_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	016DH
$DGS	END_BLK, ??eb0A_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb0B_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0EH,		00H,	0171H
$DGS	END_BLK, ??eb0B_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	BEG_BLK, ??bb0C_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	0175H
$DGS	END_BLK, ??eb0C_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	BEG_BLK, ??bb0D_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 010H,		00H,	0179H
$DGS	END_BLK, ??eb0D_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	BEG_BLK, ??bb0E_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 011H,		00H,	017DH
$DGS	END_BLK, ??eb0E_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	BEG_BLK, ??bb0F_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 012H,		00H,	0181H
$DGS	END_BLK, ??eb0F_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	BEG_BLK, ??bb10_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 013H,		00H,	0185H
$DGS	END_BLK, ??eb10_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 013H
$DGS	BEG_BLK, ??bb11_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 014H,		00H,	0189H
$DGS	END_BLK, ??eb11_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 014H
$DGS	BEG_BLK, ??bb12_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 015H,		00H,	00H
$DGS	END_BLK, ??eb12_Timer100ms,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 015H
$DGS	END_FUN, ??ef_Timer100ms,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	STA_SYM, _Timer1s,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	01A9H,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer1s,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0136H,		00H,	0193H
$DGS	BEG_BLK, ??bb00_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	0197H
$DGS	END_BLK, ??eb00_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	BEG_BLK, ??bb01_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	019BH
$DGS	END_BLK, ??eb01_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04H
$DGS	BEG_BLK, ??bb02_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	019FH
$DGS	END_BLK, ??eb02_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb03_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	01A3H
$DGS	END_BLK, ??eb03_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	BEG_BLK, ??bb04_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	00H
$DGS	END_BLK, ??eb04_Timer1s,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	END_FUN, ??ef_Timer1s,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	STA_SYM, _Timer10s,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	01AFH,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer10s,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 014CH,		00H,	01AFH
$DGS	END_FUN, ??ef_Timer10s,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	STA_SYM, _Timer1min,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	01B9H,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer1min,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0157H,		00H,	01B3H
$DGS	BEG_BLK, ??bb00_Timer1min,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	00H
$DGS	END_BLK, ??eb00_Timer1min,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	END_FUN, ??ef_Timer1min,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 04H
$DGS	STA_SYM, _Timer10min,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	01BFH,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer10min,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0163H,		00H,	01BFH
$DGS	END_FUN, ??ef_Timer10min,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 04H
$DGS	STA_SYM, _Timer1h,	U,	U,	01H,	03H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	01C5H,	01H,	00H
$DGS	BEG_FUN, ??bf_Timer1h,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 016FH,		00H,	01C5H
$DGS	END_FUN, ??ef_Timer1h,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	GLV_SYM, _@vect30,	U,	U,	00H,	026H,	00H,	00H
$DGS	GLV_SYM, _C_MainPassCheck,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_TimerFlag,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 030H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _SideKeyScan,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _FlowMeter_Check,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _T_ZC_Chk_Max,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_ZC_Chk_Min,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_LinearTransOper,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 030H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _Power_Cnt,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _Backup_Port,	U,	U,	0CH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0BH,	0BH,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _Eeprom_Control,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _Initial_Port,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _D_RfModuleID,	U,	U,	0CH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	05H,	05H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _SetData,	U,	U,	0CH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	010H,	010H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _F_HeaterOper,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 030H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _OperFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 030H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _Backup_Move,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _Backup_Massage,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _NoPowerCounter,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _@RTARG0,	U,	U,	00H,	02H,	00H,	00H
$DGS	GLV_SYM, _@RTARG2,	U,	U,	00H,	02H,	00H,	00H
$DGS	GLV_SYM, _@RTARG4,	U,	U,	00H,	02H,	00H,	00H
$DGS	GLV_SYM, @@lscmp,	U,	U,	00H,	02H,	00H,	00H
$DGS	GLV_SYM, _T_FVSpeed,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_NZSpeed,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_DASpeed,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _Input_AD,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _T_WtDeltaT,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_WtDeltaT_Self,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_BuzzerOnTime,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_RfRecWaitTime,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_Adcheck,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_SeatCheck,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_FmCheckTimer,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_FVBrake,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_NZBrake,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_DABrake,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_SolOffWait,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_ErrLedDisplay,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_WtOverTempChk,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_FvMoveTimer,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_Error_LedOnTime,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_Error_LedOnTerm,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_WPHTimer,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _No__WPHTimer,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_KeyFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 030H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _LED_Status,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _F_InitFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 030H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _Init_LED_Status,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _RfFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 030H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _LED_Status_Pair,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _T_OperTime,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock2,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock3,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock4,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock5,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock7,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_ErrBuzzer,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_InitBuzzerTimer,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_FlowValveSelf,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_FmCheck,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_AfterSelfClean,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_NozzleResetWait,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_DryStopDelay,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_PowerReset,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_BuzzerOnOff,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_WtCheckTime,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _SeatLowTempBPTimer,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_error_Time,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_Kids_Timer,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_HardWait,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_WtHighCutThrow,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_Manual_PairingEnable,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_WtCheckTime_3min,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_Deodorant_OperTime,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _@SEGAX,	U,	U,	00H,	02H,	00H,	00H
$DGS	GLV_SYM, _@SEGDE,	U,	U,	00H,	02H,	00H,	00H

	EXTRN	_M_Program
	EXTRN	_@SEGAX
	EXTRN	_@SEGDE
	EXTRN	_@RTARG0
	EXTRN	_SideKeyScan
	EXTRN	_FlowMeter_Check
	EXTRN	_T_ZC_Chk_Max
	EXTRN	_T_ZC_Chk_Min
	EXTRN	_F_LinearTransOper
	EXTRN	_Power_Cnt
	EXTRN	_Backup_Port
	EXTRN	_Eeprom_Control
	EXTRN	_Initial_Port
	EXTRN	_D_RfModuleID
	EXTRN	_SetData
	EXTRN	_F_HeaterOper
	EXTRN	_OperFlag
	EXTRN	_Backup_Move
	EXTRN	_Backup_Massage
	EXTRN	_NoPowerCounter
	EXTRN	_@RTARG2
	EXTRN	_@RTARG4
	EXTRN	@@lscmp
	EXTRN	_T_FVSpeed
	EXTRN	_T_NZSpeed
	EXTRN	_T_DASpeed
	EXTRN	_Input_AD
	EXTRN	_T_WtDeltaT
	EXTRN	_T_WtDeltaT_Self
	EXTRN	_T_BuzzerOnTime
	EXTRN	_T_RfRecWaitTime
	EXTRN	_T_Adcheck
	EXTRN	_T_SeatCheck
	EXTRN	_T_FmCheckTimer
	EXTRN	_T_FVBrake
	EXTRN	_T_NZBrake
	EXTRN	_T_DABrake
	EXTRN	_T_SolOffWait
	EXTRN	_T_ErrLedDisplay
	EXTRN	_T_WtOverTempChk
	EXTRN	_T_FvMoveTimer
	EXTRN	_T_Error_LedOnTime
	EXTRN	_T_Error_LedOnTerm
	EXTRN	_T_WPHTimer
	EXTRN	_No__WPHTimer
	EXTRN	_F_KeyFlag
	EXTRN	_LED_Status
	EXTRN	_F_InitFlag
	EXTRN	_Init_LED_Status
	EXTRN	_RfFlag
	EXTRN	_LED_Status_Pair
	EXTRN	_T_OperTime
	EXTRN	_T_EepBlock2
	EXTRN	_T_EepBlock3
	EXTRN	_T_EepBlock4
	EXTRN	_T_EepBlock5
	EXTRN	_T_EepBlock7
	EXTRN	_T_ErrBuzzer
	EXTRN	_T_InitBuzzerTimer
	EXTRN	_T_FlowValveSelf
	EXTRN	_T_FmCheck
	EXTRN	_T_AfterSelfClean
	EXTRN	_T_NozzleResetWait
	EXTRN	_T_DryStopDelay
	EXTRN	_T_PowerReset
	EXTRN	_T_BuzzerOnOff
	EXTRN	_T_WtCheckTime
	EXTRN	_SeatLowTempBPTimer
	EXTRN	_T_error_Time
	EXTRN	_T_Kids_Timer
	EXTRN	_T_HardWait
	EXTRN	_T_WtHighCutThrow
	EXTRN	_T_Manual_PairingEnable
	EXTRN	_T_WtCheckTime_3min
	EXTRN	_T_Deodorant_OperTime
	PUBLIC	_R_TAU0_CH2_Int
	PUBLIC	_C_MainPassCheck
	PUBLIC	_F_TimerFlag
	PUBLIC	_Timer_Init
	PUBLIC	_Timer
	PUBLIC	_@vect30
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
_C_MainPassCheck:	DS	(1)
_F_TimerFlag:	DS	(1)
?L0012:	DS	(1)
?L0013:	DS	(1)
?L0014:	DS	(1)
?L0015:	DS	(1)
?L0024:	DS	(1)
?L0025:	DS	(1)
?L0026:	DS	(1)
?L0027:	DS	(1)
?L0028:	DS	(1)
	DS	(1)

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
; line    26
; line    27
; line    28
; line    29
; line    30
; line    31
; line    32
; line    33
; line    43

@@CODEL	CSEG
_Timer_Init:
$DGL	1,100
??bf_Timer_Init:
; line    45
$DGL	0,3
	mov	a,!_M_Program					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0004						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	bz	$?L0003						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	ret							;[INF] 1, 6
??bb00_Timer_Init:
; line    46
?L0004:
; line    47
$DGL	0,5
	clrw	ax						;[INF] 1, 1
	movw	!TMR02,ax					;[INF] 3, 1
; line    50
$DGL	0,8
	movw	TDR02,#031H	; 49 				;[INF] 4, 1
; line    51
$DGL	0,9
	movw	ax,!TS0						;[INF] 3, 1
	xch	a,x						;[INF] 1, 1
	or	a,#04H	; 4 					;[INF] 2, 1
	xch	a,x						;[INF] 1, 1
	movw	!TS0,ax						;[INF] 3, 1
; line    52
$DGL	0,10
	clr1	MK1L.6						;[INF] 3, 2
; line    53
$DGL	0,11
	clr1	PR01L.6						;[INF] 3, 2
; line    54
$DGL	0,12
	set1	PR11L.6						;[INF] 3, 2
; line    55
; line    56
; line    57
; line    58
; line    59
; line    60
; line    61
??eb00_Timer_Init:
; line    62
?L0003:
; line    63
$DGL	0,21
??ef_Timer_Init:
	ret							;[INF] 1, 6
??ee_Timer_Init:
; line    72

@@BASE	CSEG	BASE
_R_TAU0_CH2_Int:
$DGL	1,110
	push	ax						;[INF] 1, 1
	push	bc						;[INF] 1, 1
	push	de						;[INF] 1, 1
	push	hl						;[INF] 1, 1
	mov	c,#0CH						;[INF] 2, 1
	dec	c						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	movw	ax,_@SEGAX[c]					;[INF] 3, 1
	push	ax						;[INF] 1, 1
	bnz	$$-6						;[INF] 2, 4
	mov	a,ES						;[INF] 2, 1
	mov	x,a						;[INF] 1, 1
	mov	a,CS						;[INF] 2, 1
	push	ax						;[INF] 1, 1
??bf_R_TAU0_CH2_Int:
; line    79
$DGL	0,8
	call	!!_Timer100us					;[INF] 4, 3
; line    80
$DGL	0,9
	inc	!?L0012	; C_Timer1ms 				;[INF] 3, 2
; line    82
$DGL	0,11
	cmp	!?L0012,#0AH	; C_Timer1ms,10 		;[INF] 4, 1
	bc	$?L0020						;[INF] 2, 4
??bb00_R_TAU0_CH2_Int:
; line    83
$DGL	0,12
	clrb	!?L0012	; C_Timer1ms 				;[INF] 3, 1
; line    84
$DGL	0,13
	call	!!_Timer1ms					;[INF] 4, 3
; line    85
$DGL	0,14
	inc	!?L0014	; C_Timer10ms 				;[INF] 3, 2
; line    86
$DGL	0,15
	cmp	!?L0014,#0AH	; C_Timer10ms,10 		;[INF] 4, 1
	bc	$?L0020						;[INF] 2, 4
??bb01_R_TAU0_CH2_Int:
; line    87
$DGL	0,16
	clrb	!?L0014	; C_Timer10ms 				;[INF] 3, 1
; line    88
$DGL	0,17
	call	!!_Timer10ms					;[INF] 4, 3
; line    89
$DGL	0,18
	inc	!?L0015	; C_Timer100ms 				;[INF] 3, 2
; line    90
$DGL	0,19
	cmp	!?L0015,#0AH	; C_Timer100ms,10 		;[INF] 4, 1
	bc	$?L0020						;[INF] 2, 4
??bb02_R_TAU0_CH2_Int:
; line    91
$DGL	0,20
	clrb	!?L0015	; C_Timer100ms 				;[INF] 3, 1
; line    92
$DGL	0,21
	set1	!_F_TimerFlag.0					;[INF] 4, 2
??eb02_R_TAU0_CH2_Int:
; line    93
?L0020:
??eb01_R_TAU0_CH2_Int:
; line    94
??eb00_R_TAU0_CH2_Int:
; line    95
; line    96
$DGL	0,25
??ef_R_TAU0_CH2_Int:
	pop	ax						;[INF] 1, 1
	mov	CS,a						;[INF] 2, 1
	mov	a,x						;[INF] 1, 1
	mov	ES,a						;[INF] 2, 1
	movw	de,#_@SEGAX					;[INF] 3, 1
	mov	c,#06H						;[INF] 2, 1
	pop	ax						;[INF] 1, 1
	movw	[de],ax						;[INF] 1, 1
	incw	de						;[INF] 1, 1
	incw	de						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$$-5						;[INF] 2, 4
	pop	hl						;[INF] 1, 1
	pop	de						;[INF] 1, 1
	pop	bc						;[INF] 1, 1
	pop	ax						;[INF] 1, 1
	reti							;[INF] 2, 6
??ee_R_TAU0_CH2_Int:
; line   104

@@CODEL	CSEG
_Timer:
$DGL	1,132
??bf_Timer:
; line   111
$DGL	0,8
	mov	a,!_F_TimerFlag					;[INF] 3, 1
	bf	a.0,$?L0029					;[INF] 3, 5
??bb00_Timer:
; line   112
$DGL	0,9
	clr1	!_F_TimerFlag.0					;[INF] 4, 2
; line   113
$DGL	0,10
	call	!!_Timer100ms					;[INF] 4, 3
; line   114
$DGL	0,11
	inc	!?L0024	; C_Time1s 				;[INF] 3, 2
??eb00_Timer:
; line   115
?L0029:
; line   117
$DGL	0,14
	cmp	!?L0024,#0AH	; C_Time1s,10 			;[INF] 4, 1
	bc	$?L0031						;[INF] 2, 4
??bb01_Timer:
; line   118
$DGL	0,15
	clrb	!?L0024	; C_Time1s 				;[INF] 3, 1
; line   119
$DGL	0,16
	call	!!_Timer1s					;[INF] 4, 3
; line   120
$DGL	0,17
	inc	!?L0025	; C_Time10s 				;[INF] 3, 2
??eb01_Timer:
; line   121
?L0031:
; line   123
$DGL	0,20
	cmp	!?L0025,#0AH	; C_Time10s,10 			;[INF] 4, 1
	bc	$?L0033						;[INF] 2, 4
??bb02_Timer:
; line   124
$DGL	0,21
	clrb	!?L0025	; C_Time10s 				;[INF] 3, 1
; line   125
$DGL	0,22
	call	!!_Timer10s					;[INF] 4, 3
; line   126
$DGL	0,23
	inc	!?L0026	; C_Time1min 				;[INF] 3, 2
??eb02_Timer:
; line   127
?L0033:
; line   129
$DGL	0,26
	cmp	!?L0026,#06H	; C_Time1min,6 			;[INF] 4, 1
	bc	$?L0035						;[INF] 2, 4
??bb03_Timer:
; line   130
$DGL	0,27
	clrb	!?L0026	; C_Time1min 				;[INF] 3, 1
; line   131
$DGL	0,28
	call	!!_Timer1min					;[INF] 4, 3
; line   132
$DGL	0,29
	inc	!?L0027	; C_Time10min 				;[INF] 3, 2
??eb03_Timer:
; line   133
?L0035:
; line   135
$DGL	0,32
	cmp	!?L0027,#0AH	; C_Time10min,10 		;[INF] 4, 1
	bc	$?L0037						;[INF] 2, 4
??bb04_Timer:
; line   136
$DGL	0,33
	clrb	!?L0027	; C_Time10min 				;[INF] 3, 1
; line   137
$DGL	0,34
	call	!!_Timer10min					;[INF] 4, 3
; line   138
$DGL	0,35
	inc	!?L0028	; C_Time1h 				;[INF] 3, 2
??eb04_Timer:
; line   139
?L0037:
; line   141
$DGL	0,38
	cmp	!?L0028,#06H	; C_Time1h,6 			;[INF] 4, 1
	bc	$?L0039						;[INF] 2, 4
??bb05_Timer:
; line   142
$DGL	0,39
	clrb	!?L0028	; C_Time1h 				;[INF] 3, 1
; line   143
$DGL	0,40
	call	!!_Timer1h					;[INF] 4, 3
??eb05_Timer:
; line   144
?L0039:
; line   145
$DGL	0,42
??ef_Timer:
	ret							;[INF] 1, 6
??ee_Timer:
; line   154
_Timer100us:
$DGL	1,167
??bf_Timer100us:
; line   155
$DGL	0,2
	call	!!_SideKeyScan					;[INF] 4, 3
; line   156
$DGL	0,3
	call	!!_FlowMeter_Check				;[INF] 4, 3
; line   157
$DGL	0,4
??bb00_Timer100us:
	cmp0	!_T_ZC_Chk_Max					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_ZC_Chk_Max					;[INF] 3, 2
?L0043:
??eb00_Timer100us:
; line   158
$DGL	0,5
??bb01_Timer100us:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_ZC_Chk_Min				;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_T_ZC_Chk_Min					;[INF] 3, 2
?L0045:
??eb01_Timer100us:
; line   160
$DGL	0,7
	mov	a,!_F_LinearTransOper				;[INF] 3, 1
	bf	a.2,$?L0047					;[INF] 3, 5
??bb02_Timer100us:
; line   161
$DGL	0,8
	clr1	!_F_LinearTransOper.2				;[INF] 4, 2
??eb02_Timer100us:
; line   162
?L0047:
; line   164
$DGL	0,11
	mov	a,!_F_LinearTransOper				;[INF] 3, 1
	bf	a.2,$$+6					;[INF] 3, 5
	br	$!?L0049					;[INF] 3, 3
??bb03_Timer100us:
; line   165
$DGL	0,12
	incw	!_Power_Cnt					;[INF] 3, 2
; line   167
$DGL	0,14
	movw	ax,!_Power_Cnt					;[INF] 3, 1
	cmpw	ax,#065H	; 101 				;[INF] 3, 1
	sknc							;[INF] 2, 1
	br	$!?L0053					;[INF] 3, 3
??bb04_Timer100us:
; line   168
$DGL	0,15
	movw	ax,!_Power_Cnt					;[INF] 3, 1
	cmpw	ax,#0FBH	; 251 				;[INF] 3, 1
	sknc							;[INF] 2, 1
	br	$!?L0053					;[INF] 3, 3
??bb05_Timer100us:
; line   169
$DGL	0,16
	set1	!_F_LinearTransOper.1				;[INF] 4, 2
; line   170
$DGL	0,17
	mov	a,P0						;[INF] 2, 1
	mov	!_Backup_Port,a					;[INF] 3, 1
; line   171
$DGL	0,18
	mov	a,P1						;[INF] 2, 1
	mov	!_Backup_Port+1,a				;[INF] 3, 1
; line   172
$DGL	0,19
	mov	a,P2						;[INF] 2, 1
	mov	!_Backup_Port+2,a				;[INF] 3, 1
; line   173
$DGL	0,20
	mov	a,P3						;[INF] 2, 1
	mov	!_Backup_Port+3,a				;[INF] 3, 1
; line   174
$DGL	0,21
	mov	a,P4						;[INF] 2, 1
	mov	!_Backup_Port+4,a				;[INF] 3, 1
; line   175
$DGL	0,22
	mov	a,P5						;[INF] 2, 1
	mov	!_Backup_Port+5,a				;[INF] 3, 1
; line   176
$DGL	0,23
	mov	a,P6						;[INF] 2, 1
	mov	!_Backup_Port+6,a				;[INF] 3, 1
; line   177
$DGL	0,24
	mov	a,P7						;[INF] 2, 1
	mov	!_Backup_Port+7,a				;[INF] 3, 1
; line   178
$DGL	0,25
	mov	a,P12						;[INF] 2, 1
	mov	!_Backup_Port+8,a				;[INF] 3, 1
; line   179
$DGL	0,26
	mov	a,P13						;[INF] 2, 1
	mov	!_Backup_Port+9,a				;[INF] 3, 1
; line   180
$DGL	0,27
	mov	a,P14						;[INF] 2, 1
	mov	!_Backup_Port+10,a				;[INF] 3, 1
; line   181
$DGL	0,28
	call	!!_Eeprom_Control				;[INF] 4, 3
; line   182
$DGL	0,29
	call	!!_Initial_Port					;[INF] 4, 3
; line   183
$DGL	0,30
	mov	a,!_D_RfModuleID				;[INF] 3, 1
	mov	!_SetData+10,a					;[INF] 3, 1
; line   184
$DGL	0,31
	mov	a,!_D_RfModuleID+1				;[INF] 3, 1
	mov	!_SetData+11,a					;[INF] 3, 1
; line   185
$DGL	0,32
	mov	a,!_D_RfModuleID+2				;[INF] 3, 1
	mov	!_SetData+12,a					;[INF] 3, 1
; line   186
$DGL	0,33
	mov	a,!_D_RfModuleID+3				;[INF] 3, 1
	mov	!_SetData+13,a					;[INF] 3, 1
; line   187
$DGL	0,34
	mov	a,!_D_RfModuleID+4				;[INF] 3, 1
	mov	!_SetData+14,a					;[INF] 3, 1
; line   188
$DGL	0,35
	clr1	P5.5						;[INF] 3, 2
; line   189
$DGL	0,36
	mov	a,PM1						;[INF] 2, 1
	or	a,#052H	; 82 					;[INF] 2, 1
	mov	PM1,a						;[INF] 2, 1
; line   190
$DGL	0,37
	or	P1,#08H	; 8 					;[INF] 3, 2
; line   191
$DGL	0,38
	mov	!PU1,#0D8H	; 216 				;[INF] 4, 1
; line   192
$DGL	0,39
	clr1	P0.6						;[INF] 3, 2
; line   193
$DGL	0,40
	mov	a,!_F_HeaterOper				;[INF] 3, 1
	and	a,#0F8H	; 248 					;[INF] 2, 1
	mov	!_F_HeaterOper,a				;[INF] 3, 1
; line   196
$DGL	0,43
	clr1	P5.4						;[INF] 3, 2
; line   197
$DGL	0,44
	mov	a,!_OperFlag					;[INF] 3, 1
	and	a,#01H	; 1 					;[INF] 2, 1
	mov	!_Backup_Move,a					;[INF] 3, 1
; line   198
$DGL	0,45
	mov	a,!_OperFlag					;[INF] 3, 1
	shl	a,6						;[INF] 2, 1
	shr	a,7						;[INF] 2, 1
	mov	!_Backup_Massage,a				;[INF] 3, 1
; line   200
$DGL	0,47
?L0055:
	movw	ax,!_NoPowerCounter				;[INF] 3, 1
	movw	_@RTARG0,ax					;[INF] 2, 1
	clrw	ax						;[INF] 1, 1
	movw	_@RTARG2,ax					;[INF] 2, 1
	movw	_@RTARG4,#0C351H	; -15535 		;[INF] 4, 1
	call	!@@lscmp					;[INF] 3, 3
	bnc	$?L0056						;[INF] 2, 4
??bb06_Timer100us:
; line   201
$DGL	0,48
	incw	!_NoPowerCounter				;[INF] 3, 2
??eb06_Timer100us:
; line   202
$DGL	0,49
	br	$?L0055						;[INF] 2, 3
?L0056:
; line   203
$DGL	0,50
	clrw	ax						;[INF] 1, 1
	movw	!_NoPowerCounter,ax				;[INF] 3, 1
??eb05_Timer100us:
; line   204
?L0053:
??eb04_Timer100us:
; line   205
??eb03_Timer100us:
; line   206
$DGL	0,53
	ret							;[INF] 1, 6
?L0049:
??bb07_Timer100us:
; line   207
$DGL	0,54
	clrw	ax						;[INF] 1, 1
	movw	!_Power_Cnt,ax					;[INF] 3, 1
??eb07_Timer100us:
; line   208
?L0050:
; line   209
$DGL	0,56
??ef_Timer100us:
	ret							;[INF] 1, 6
??ee_Timer100us:
; line   218
_Timer1ms:
$DGL	1,205
??bf_Timer1ms:
; line   220
$DGL	0,3
??bb00_Timer1ms:
	cmp0	!_T_FVSpeed					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_FVSpeed					;[INF] 3, 2
?L0059:
??eb00_Timer1ms:
; line   221
$DGL	0,4
??bb01_Timer1ms:
	cmp0	!_T_NZSpeed					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_NZSpeed					;[INF] 3, 2
?L0061:
??eb01_Timer1ms:
; line   222
$DGL	0,5
??bb02_Timer1ms:
	cmp0	!_T_DASpeed					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_DASpeed					;[INF] 3, 2
?L0063:
??eb02_Timer1ms:
; line   223
$DGL	0,6
	call	!!_Input_AD					;[INF] 4, 3
; line   224
$DGL	0,7
??bb03_Timer1ms:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_WtDeltaT					;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_T_WtDeltaT					;[INF] 3, 2
?L0065:
??eb03_Timer1ms:
; line   225
$DGL	0,8
??bb04_Timer1ms:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_WtDeltaT_Self				;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_T_WtDeltaT_Self				;[INF] 3, 2
?L0067:
??eb04_Timer1ms:
; line   226
$DGL	0,9
??ef_Timer1ms:
	ret							;[INF] 1, 6
??ee_Timer1ms:
; line   235
_Timer10ms:
$DGL	1,231
??bf_Timer10ms:
; line   238
$DGL	0,4
??bb00_Timer10ms:
	cmp0	!_T_BuzzerOnTime				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_BuzzerOnTime				;[INF] 3, 2
?L0071:
??eb00_Timer10ms:
; line   239
$DGL	0,5
??bb01_Timer10ms:
	cmp0	!_T_RfRecWaitTime				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_RfRecWaitTime				;[INF] 3, 2
?L0073:
??eb01_Timer10ms:
; line   240
$DGL	0,6
??bb02_Timer10ms:
	cmp0	!_T_Adcheck					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_Adcheck					;[INF] 3, 2
?L0075:
??eb02_Timer10ms:
; line   241
$DGL	0,7
??bb03_Timer10ms:
	cmp0	!_T_SeatCheck					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_SeatCheck					;[INF] 3, 2
?L0077:
??eb03_Timer10ms:
; line   242
$DGL	0,8
??bb04_Timer10ms:
	cmp0	!_T_FmCheckTimer				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_FmCheckTimer				;[INF] 3, 2
?L0079:
??eb04_Timer10ms:
; line   243
$DGL	0,9
??bb05_Timer10ms:
	cmp0	!_T_FVBrake					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_FVBrake					;[INF] 3, 2
?L0081:
??eb05_Timer10ms:
; line   244
$DGL	0,10
??bb06_Timer10ms:
	cmp0	!_T_NZBrake					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_NZBrake					;[INF] 3, 2
?L0083:
??eb06_Timer10ms:
; line   245
$DGL	0,11
??bb07_Timer10ms:
	cmp0	!_T_DABrake					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_DABrake					;[INF] 3, 2
?L0085:
??eb07_Timer10ms:
; line   246
$DGL	0,12
??bb08_Timer10ms:
	cmp0	!_T_SolOffWait					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_SolOffWait					;[INF] 3, 2
?L0087:
??eb08_Timer10ms:
; line   247
$DGL	0,13
??bb09_Timer10ms:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_ErrLedDisplay				;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_T_ErrLedDisplay				;[INF] 3, 2
?L0089:
??eb09_Timer10ms:
; line   248
$DGL	0,14
??bb0A_Timer10ms:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_WtOverTempChk				;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_T_WtOverTempChk				;[INF] 3, 2
?L0091:
??eb0A_Timer10ms:
; line   249
$DGL	0,15
??bb0B_Timer10ms:
	cmp0	!_T_FvMoveTimer					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_FvMoveTimer					;[INF] 3, 2
?L0093:
??eb0B_Timer10ms:
; line   250
$DGL	0,16
??bb0C_Timer10ms:
	cmp0	!_T_Error_LedOnTime				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_Error_LedOnTime				;[INF] 3, 2
?L0095:
??eb0C_Timer10ms:
; line   251
$DGL	0,17
??bb0D_Timer10ms:
	cmp0	!_T_Error_LedOnTerm				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_Error_LedOnTerm				;[INF] 3, 2
?L0097:
??eb0D_Timer10ms:
; line   253
$DGL	0,19
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_WPHTimer					;[INF] 3, 1
	bz	$?L0099						;[INF] 2, 4
??bb0E_Timer10ms:
; line   254
$DGL	0,20
	decw	!_T_WPHTimer					;[INF] 3, 2
; line   255
$DGL	0,21
	movw	!_No__WPHTimer,ax				;[INF] 3, 1
??eb0E_Timer10ms:
; line   256
$DGL	0,22
	br	$?L0101						;[INF] 2, 3
?L0099:
??bb0F_Timer10ms:
; line   257
$DGL	0,23
	clrw	ax						;[INF] 1, 1
	dec	x						;[INF] 1, 1
	cmpw	ax,!_No__WPHTimer				;[INF] 3, 1
	skz							;[INF] 2, 1
??bb10_Timer10ms:
; line   258
$DGL	0,24
	incw	!_No__WPHTimer					;[INF] 3, 2
??eb10_Timer10ms:
; line   259
?L0101:
??eb0F_Timer10ms:
; line   260
; line   262
$DGL	0,28
	mov	a,!_F_KeyFlag					;[INF] 3, 1
	bf	a.0,$?L0103					;[INF] 3, 5
??bb11_Timer10ms:
; line   263
$DGL	0,29
	call	!!_LED_Status					;[INF] 4, 3
??eb11_Timer10ms:
; line   264
?L0103:
; line   265
$DGL	0,31
	mov	a,!_F_InitFlag					;[INF] 3, 1
	bt	a.2,$?L0105					;[INF] 3, 5
??bb12_Timer10ms:
; line   266
$DGL	0,32
	call	!!_Init_LED_Status				;[INF] 4, 3
??eb12_Timer10ms:
; line   267
?L0105:
; line   268
$DGL	0,34
	mov	a,!_RfFlag					;[INF] 3, 1
	bf	a.6,$?L0107					;[INF] 3, 5
??bb13_Timer10ms:
; line   269
$DGL	0,35
	call	!!_LED_Status_Pair				;[INF] 4, 3
??eb13_Timer10ms:
; line   270
?L0107:
; line   271
$DGL	0,37
??ef_Timer10ms:
	ret							;[INF] 1, 6
??ee_Timer10ms:
; line   280
_Timer100ms:
$DGL	1,317
??bf_Timer100ms:
; line   282
$DGL	0,3
??bb00_Timer100ms:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_OperTime					;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_T_OperTime					;[INF] 3, 2
?L0111:
??eb00_Timer100ms:
; line   283
$DGL	0,4
??bb01_Timer100ms:
	cmp0	!_T_EepBlock2					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_EepBlock2					;[INF] 3, 2
?L0113:
??eb01_Timer100ms:
; line   284
$DGL	0,5
??bb02_Timer100ms:
	cmp0	!_T_EepBlock3					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_EepBlock3					;[INF] 3, 2
?L0115:
??eb02_Timer100ms:
; line   285
$DGL	0,6
??bb03_Timer100ms:
	cmp0	!_T_EepBlock4					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_EepBlock4					;[INF] 3, 2
?L0117:
??eb03_Timer100ms:
; line   286
$DGL	0,7
??bb04_Timer100ms:
	cmp0	!_T_EepBlock5					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_EepBlock5					;[INF] 3, 2
?L0119:
??eb04_Timer100ms:
; line   287
$DGL	0,8
??bb05_Timer100ms:
	cmp0	!_T_EepBlock7					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_EepBlock7					;[INF] 3, 2
?L0121:
??eb05_Timer100ms:
; line   288
$DGL	0,9
??bb06_Timer100ms:
	cmp0	!_T_ErrBuzzer					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_ErrBuzzer					;[INF] 3, 2
?L0123:
??eb06_Timer100ms:
; line   289
$DGL	0,10
??bb07_Timer100ms:
	cmp0	!_T_InitBuzzerTimer				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_InitBuzzerTimer				;[INF] 3, 2
?L0125:
??eb07_Timer100ms:
; line   290
$DGL	0,11
??bb08_Timer100ms:
	cmp0	!_T_FlowValveSelf				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_FlowValveSelf				;[INF] 3, 2
?L0127:
??eb08_Timer100ms:
; line   291
$DGL	0,12
??bb09_Timer100ms:
	cmp0	!_T_FmCheck					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_FmCheck					;[INF] 3, 2
?L0129:
??eb09_Timer100ms:
; line   292
$DGL	0,13
??bb0A_Timer100ms:
	cmp0	!_T_AfterSelfClean				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_AfterSelfClean				;[INF] 3, 2
?L0131:
??eb0A_Timer100ms:
; line   293
$DGL	0,14
??bb0B_Timer100ms:
	cmp0	!_T_NozzleResetWait				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_NozzleResetWait				;[INF] 3, 2
?L0133:
??eb0B_Timer100ms:
; line   294
$DGL	0,15
??bb0C_Timer100ms:
	cmp0	!_T_DryStopDelay				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_DryStopDelay				;[INF] 3, 2
?L0135:
??eb0C_Timer100ms:
; line   295
$DGL	0,16
??bb0D_Timer100ms:
	cmp0	!_T_PowerReset					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_PowerReset					;[INF] 3, 2
?L0137:
??eb0D_Timer100ms:
; line   296
$DGL	0,17
??bb0E_Timer100ms:
	cmp0	!_T_BuzzerOnOff					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_BuzzerOnOff					;[INF] 3, 2
?L0139:
??eb0E_Timer100ms:
; line   297
$DGL	0,18
??bb0F_Timer100ms:
	cmp0	!_T_WtCheckTime					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_WtCheckTime					;[INF] 3, 2
?L0141:
??eb0F_Timer100ms:
; line   298
$DGL	0,19
??bb10_Timer100ms:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_SeatLowTempBPTimer				;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_SeatLowTempBPTimer				;[INF] 3, 2
?L0143:
??eb10_Timer100ms:
; line   299
$DGL	0,20
??bb11_Timer100ms:
	cmp0	!_T_error_Time					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_error_Time					;[INF] 3, 2
?L0145:
??eb11_Timer100ms:
; line   300
$DGL	0,21
??bb12_Timer100ms:
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_T_Kids_Timer				;[INF] 3, 1
	skz							;[INF] 2, 1
	decw	!_T_Kids_Timer					;[INF] 3, 2
?L0147:
??eb12_Timer100ms:
; line   301
$DGL	0,22
??ef_Timer100ms:
	ret							;[INF] 1, 6
??ee_Timer100ms:
; line   310
_Timer1s:
$DGL	1,399
??bf_Timer1s:
; line   312
$DGL	0,3
??bb00_Timer1s:
	cmp0	!_T_HardWait					;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_HardWait					;[INF] 3, 2
?L0151:
??eb00_Timer1s:
; line   313
$DGL	0,4
??bb01_Timer1s:
	cmp0	!_T_WtHighCutThrow				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_WtHighCutThrow				;[INF] 3, 2
?L0153:
??eb01_Timer1s:
; line   314
$DGL	0,5
??bb02_Timer1s:
	cmp0	!_T_Manual_PairingEnable			;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_Manual_PairingEnable			;[INF] 3, 2
?L0155:
??eb02_Timer1s:
; line   315
$DGL	0,6
??bb03_Timer1s:
	cmp0	!_T_WtCheckTime_3min				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_WtCheckTime_3min				;[INF] 3, 2
?L0157:
??eb03_Timer1s:
; line   319
$DGL	0,10
	cmp0	!_T_Manual_PairingEnable			;[INF] 3, 1
	bnz	$?L0159						;[INF] 2, 4
??bb04_Timer1s:
; line   320
$DGL	0,11
	clr1	P5.5						;[INF] 3, 2
; line   321
$DGL	0,12
	set1	P1.5						;[INF] 3, 2
??eb04_Timer1s:
; line   322
?L0159:
; line   323
$DGL	0,14
??ef_Timer1s:
	ret							;[INF] 1, 6
??ee_Timer1s:
; line   332
_Timer10s:
$DGL	1,425
??bf_Timer10s:
; line   334
$DGL	0,3
??ef_Timer10s:
	ret							;[INF] 1, 6
??ee_Timer10s:
; line   343
_Timer1min:
$DGL	1,431
??bf_Timer1min:
; line   345
$DGL	0,3
??bb00_Timer1min:
	cmp0	!_T_Deodorant_OperTime				;[INF] 3, 1
	skz							;[INF] 2, 1
	dec	!_T_Deodorant_OperTime				;[INF] 3, 2
?L0165:
??eb00_Timer1min:
; line   346
$DGL	0,4
??ef_Timer1min:
	ret							;[INF] 1, 6
??ee_Timer1min:
; line   355
_Timer10min:
$DGL	1,441
??bf_Timer10min:
; line   358
$DGL	0,4
??ef_Timer10min:
	ret							;[INF] 1, 6
??ee_Timer10min:
; line   367
_Timer1h:
$DGL	1,447
??bf_Timer1h:
; line   369
$DGL	0,3
??ef_Timer1h:
	ret							;[INF] 1, 6
??ee_Timer1h:

@@VECT30	CSEG	AT    0030H
_@vect30:
	DW	_R_TAU0_CH2_Int

@@CODE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\20_timer.c
;
; $FUNC Timer_Init(43)
;	void=(void)
;	CODE SIZE= 41 bytes, CLOCK_SIZE= 38 clocks, STACK_SIZE= 0 bytes
;
; $FUNC R_TAU0_CH2_Int(72)
;	void=(void)
;	CODE SIZE= 96 bytes, CLOCK_SIZE= 77 clocks, STACK_SIZE= 26 bytes
;
; $CALL Timer100us(79)
;	void=(void)
;
; $CALL Timer1ms(84)
;	void=(void)
;
; $CALL Timer10ms(88)
;	void=(void)
;
; $FUNC Timer(104)
;	void=(void)
;	CODE SIZE= 95 bytes, CLOCK_SIZE= 72 clocks, STACK_SIZE= 4 bytes
;
; $CALL Timer100ms(113)
;	void=(void)
;
; $CALL Timer1s(119)
;	void=(void)
;
; $CALL Timer10s(125)
;	void=(void)
;
; $CALL Timer1min(131)
;	void=(void)
;
; $CALL Timer10min(137)
;	void=(void)
;
; $CALL Timer1h(143)
;	void=(void)
;
; $FUNC Timer100us(154)
;	void=(void)
;	CODE SIZE= 246 bytes, CLOCK_SIZE= 141 clocks, STACK_SIZE= 4 bytes
;
; $CALL SideKeyScan(155)
;	void=(void)
;
; $CALL FlowMeter_Check(156)
;	void=(void)
;
; $CALL Eeprom_Control(181)
;	void=(void)
;
; $CALL Initial_Port(182)
;	void=(void)
;
; $FUNC Timer1ms(218)
;	void=(void)
;	CODE SIZE= 47 bytes, CLOCK_SIZE= 31 clocks, STACK_SIZE= 4 bytes
;
; $CALL Input_AD(223)
;	void=(void)
;
; $FUNC Timer10ms(235)
;	void=(void)
;	CODE SIZE= 169 bytes, CLOCK_SIZE= 109 clocks, STACK_SIZE= 4 bytes
;
; $CALL LED_Status(263)
;	void=(void)
;
; $CALL Init_LED_Status(266)
;	void=(void)
;
; $CALL LED_Status_Pair(269)
;	void=(void)
;
; $FUNC Timer100ms(280)
;	void=(void)
;	CODE SIZE= 156 bytes, CLOCK_SIZE= 85 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Timer1s(310)
;	void=(void)
;	CODE SIZE= 44 bytes, CLOCK_SIZE= 31 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Timer10s(332)
;	void=(void)
;	CODE SIZE= 1 bytes, CLOCK_SIZE= 6 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Timer1min(343)
;	void=(void)
;	CODE SIZE= 9 bytes, CLOCK_SIZE= 10 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Timer10min(355)
;	void=(void)
;	CODE SIZE= 1 bytes, CLOCK_SIZE= 6 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Timer1h(367)
;	void=(void)
;	CODE SIZE= 1 bytes, CLOCK_SIZE= 6 clocks, STACK_SIZE= 0 bytes

; Target chip : R5F100LE
; Device file : V1.14 
