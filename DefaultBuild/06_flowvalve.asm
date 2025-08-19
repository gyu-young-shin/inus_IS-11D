; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:30

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\06_flowvalve.c -oDefaultBuild -_msgof
;             f -qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSo
;             urce\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\06_flowvalve.c
; Asm-file  : DefaultBuild\06_flowvalve.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		019EH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 06_flowvalve.c
$DGS	MOD_NAM, 06_flowvalve,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	GLV_SYM, _FlowValve_Init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	06DH,	01H,	00H
$DGS	BEG_FUN, ??bf_FlowValve_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01AH,		00H,	067H
$DGS	BEG_BLK, ??bb00_FlowValve_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	00H
$DGS	END_BLK, ??eb00_FlowValve_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_FUN, ??ef_FlowValve_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	GLV_SYM, _FlowValve_Reset,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0A5H,	01H,	00H
$DGS	BEG_FUN, ??bf_FlowValve_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 035H,		02H,	073H
$DGS	REG_VAR, _ret,		07H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	REG_VAR, _data,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	075H
$DGS	BEG_BLK, ??bb01_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0CH,		00H,	079H
$DGS	END_BLK, ??eb01_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	BEG_BLK, ??bb02_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 012H,		00H,	07DH
$DGS	END_BLK, ??eb02_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	BEG_BLK, ??bb03_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	07FH
$DGS	BEG_BLK, ??bb04_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01CH,		00H,	085H
$DGS	END_BLK, ??eb04_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	END_BLK, ??eb03_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 022H
$DGS	BEG_BLK, ??bb05_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 022H,		00H,	089H
$DGS	END_BLK, ??eb05_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 025H
$DGS	BEG_BLK, ??bb06_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 026H,		00H,	08DH
$DGS	END_BLK, ??eb06_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02AH
$DGS	BEG_BLK, ??bb07_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02EH,		00H,	08FH
$DGS	BEG_BLK, ??bb08_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02FH,		00H,	095H
$DGS	END_BLK, ??eb08_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	END_BLK, ??eb07_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 034H
$DGS	BEG_BLK, ??bb09_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 035H,		00H,	099H
$DGS	END_BLK, ??eb09_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 039H
$DGS	BEG_BLK, ??bb0A_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03DH,		00H,	09DH
$DGS	END_BLK, ??eb0A_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 041H
$DGS	BEG_BLK, ??bb0B_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 045H,		00H,	00H
$DGS	END_BLK, ??eb0B_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 049H
$DGS	END_BLK, ??eb00_FlowValve_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 054H
$DGS	END_FUN, ??ef_FlowValve_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 056H
$DGS	GLV_SYM, _FlowValve_Set,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0B2H,	01H,	00H
$DGS	BEG_FUN, ??bf_FlowValve_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 093H,		04H,	0ACH
$DGS	FUN_ARG, _cnt,		02H,	0FFFFH,	0EH,	09H,	00H,	00H
$DGS	FUN_ARG, _speed,	0AH,	0FFFFH,	0CH,	09H,	00H,	00H
$DGS	AUT_VAR, _ret,		01H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	BEG_BLK, ??bb00_FlowValve_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	00H
$DGS	END_BLK, ??eb00_FlowValve_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	END_FUN, ??ef_FlowValve_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	GLV_SYM, _FlowValve_Move,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	012AH,	01H,	00H
$DGS	BEG_FUN, ??bf_FlowValve_Move,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0A7H,		02H,	0B8H
$DGS	REG_PAR, _speed,	06H,	0FFFFH,	010CH,	011H,	00H,	00H
$DGS	REG_VAR, _ret,		07H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0BCH
$DGS	END_BLK, ??eb00_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	BEG_BLK, ??bb01_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0BEH
$DGS	BEG_BLK, ??bb02_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0C2H
$DGS	END_BLK, ??eb02_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb03_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	0C6H
$DGS	END_BLK, ??eb03_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	BEG_BLK, ??bb04_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 014H,		00H,	0CAH
$DGS	END_BLK, ??eb04_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	BEG_BLK, ??bb05_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 016H,		00H,	0D0H
$DGS	END_BLK, ??eb05_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 019H
$DGS	END_BLK, ??eb01_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	BEG_BLK, ??bb06_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 024H,		00H,	0D4H
$DGS	END_BLK, ??eb06_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 028H
$DGS	BEG_BLK, ??bb07_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 028H,		00H,	0D8H
$DGS	END_BLK, ??eb07_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02CH
$DGS	BEG_BLK, ??bb08_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02CH,		00H,	0DAH
$DGS	BEG_BLK, ??bb09_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02DH,		00H,	0DCH
$DGS	BEG_BLK, ??bb0A_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02FH,		00H,	0DEH
$DGS	BEG_BLK, ??bb0B_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 030H,		00H,	0E0H
$DGS	BEG_BLK, ??bb0C_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 031H,		00H,	0E4H
$DGS	END_BLK, ??eb0C_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	BEG_BLK, ??bb0D_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 033H,		00H,	0EAH
$DGS	END_BLK, ??eb0D_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 035H
$DGS	END_BLK, ??eb0B_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 036H
$DGS	BEG_BLK, ??bb0E_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 036H,		00H,	0ECH
$DGS	BEG_BLK, ??bb0F_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 037H,		00H,	0F0H
$DGS	END_BLK, ??eb0F_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 039H
$DGS	BEG_BLK, ??bb10_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 039H,		00H,	0F6H
$DGS	END_BLK, ??eb10_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03BH
$DGS	END_BLK, ??eb0E_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03CH
$DGS	BEG_BLK, ??bb11_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03CH,		00H,	0FCH
$DGS	END_BLK, ??eb11_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03EH
$DGS	END_BLK, ??eb0A_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03FH
$DGS	BEG_BLK, ??bb12_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03FH,		00H,	0100H
$DGS	END_BLK, ??eb12_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 041H
$DGS	BEG_BLK, ??bb13_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 044H,		00H,	0102H
$DGS	BEG_BLK, ??bb14_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 045H,		00H,	0106H
$DGS	END_BLK, ??eb14_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 047H
$DGS	BEG_BLK, ??bb15_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 047H,		00H,	010CH
$DGS	END_BLK, ??eb15_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 049H
$DGS	END_BLK, ??eb13_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04AH
$DGS	BEG_BLK, ??bb16_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04EH,		00H,	010EH
$DGS	BEG_BLK, ??bb17_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04FH,		00H,	0114H
$DGS	END_BLK, ??eb17_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 055H
$DGS	END_BLK, ??eb16_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 056H
$DGS	BEG_BLK, ??bb18_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 056H,		00H,	011CH
$DGS	END_BLK, ??eb18_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 058H
$DGS	END_BLK, ??eb09_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05EH
$DGS	END_BLK, ??eb08_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05FH
$DGS	BEG_BLK, ??bb19_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05FH,		00H,	0120H
$DGS	END_BLK, ??eb19_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05FH
$DGS	BEG_BLK, ??bb1A_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 062H,		00H,	0124H
$DGS	END_BLK, ??eb1A_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 064H
$DGS	BEG_BLK, ??bb1B_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 066H,		00H,	00H
$DGS	END_BLK, ??eb1B_FlowValve_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 068H
$DGS	END_FUN, ??ef_FlowValve_Move,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 06AH
$DGS	GLV_SYM, _MassageFun,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0171H,	01H,	00H
$DGS	BEG_FUN, ??bf_MassageFun,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 011AH,		02H,	012FH
$DGS	REG_PAR, _type,		06H,	0FFFFH,	010CH,	011H,	00H,	00H
$DGS	BEG_BLK, ??bb00_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	0131H
$DGS	BEG_BLK, ??bb01_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0133H
$DGS	BEG_BLK, ??bb02_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	0139H
$DGS	END_BLK, ??eb02_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	END_BLK, ??eb01_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	BEG_BLK, ??bb03_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	013BH
$DGS	BEG_BLK, ??bb04_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 09H,		00H,	0143H
$DGS	END_BLK, ??eb04_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	END_BLK, ??eb03_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	END_BLK, ??eb00_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb05_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	0145H
$DGS	BEG_BLK, ??bb06_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0EH,		00H,	0147H
$DGS	BEG_BLK, ??bb07_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	014DH
$DGS	END_BLK, ??eb07_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_BLK, ??eb06_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	BEG_BLK, ??bb08_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 012H,		00H,	014FH
$DGS	BEG_BLK, ??bb09_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 013H,		00H,	0157H
$DGS	END_BLK, ??eb09_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 015H
$DGS	END_BLK, ??eb08_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	END_BLK, ??eb05_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 017H
$DGS	BEG_BLK, ??bb0A_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 017H,		00H,	0159H
$DGS	BEG_BLK, ??bb0B_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 018H,		00H,	015BH
$DGS	BEG_BLK, ??bb0C_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 019H,		00H,	0161H
$DGS	END_BLK, ??eb0C_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01BH
$DGS	END_BLK, ??eb0B_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01CH
$DGS	BEG_BLK, ??bb0D_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01CH,		00H,	0163H
$DGS	BEG_BLK, ??bb0E_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01DH,		00H,	016BH
$DGS	END_BLK, ??eb0E_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01FH
$DGS	END_BLK, ??eb0D_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 020H
$DGS	END_BLK, ??eb0A_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	BEG_BLK, ??bb0F_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 021H,		00H,	00H
$DGS	END_BLK, ??eb0F_MassageFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	END_FUN, ??ef_MassageFun,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 022H
$DGS	GLV_SYM, _Auto_FlowValveControl,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	018BH,	01H,	00H
$DGS	BEG_FUN, ??bf_Auto_FlowValveControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0144H,		00H,	0175H
$DGS	BEG_BLK, ??bb00_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	0179H
$DGS	END_BLK, ??eb00_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb01_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	017BH
$DGS	BEG_BLK, ??bb02_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	017FH
$DGS	END_BLK, ??eb02_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	BEG_BLK, ??bb03_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0183H
$DGS	END_BLK, ??eb03_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	BEG_BLK, ??bb04_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	00H
$DGS	END_BLK, ??eb04_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	END_BLK, ??eb01_Auto_FlowValveControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	END_FUN, ??ef_Auto_FlowValveControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	GLV_SYM, _FV_Reset,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	019EH,	01H,	00H
$DGS	BEG_FUN, ??bf_FV_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0158H,		02H,	0190H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_FV_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0192H
$DGS	BEG_BLK, ??bb01_FV_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0196H
$DGS	END_BLK, ??eb01_FV_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb02_FV_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 011H,		00H,	00H
$DGS	END_BLK, ??eb02_FV_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 013H
$DGS	END_BLK, ??eb00_FV_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01FH
$DGS	END_FUN, ??ef_FV_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	GLV_SYM, _T_FlowValveSelf,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_FVBrake,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_FVBrakeStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_FVInitStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_FVMove,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_FVPosition,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_FVSpeed,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_FvRpmStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_FvRpmCounter,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_FvBackLash,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _f_FvBackLashOper,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _B_FlowValveBuff,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_FlowValveResetCount,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_FVResetStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_FmCheck,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_CompulsionStop,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_FVBusy,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_FV_Directionflag,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _T_SolOffWait,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _DC_FmPulse,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_InitFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _OperFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_AutoOperMode,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxRearFvVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxFrontFvVal,	U,	U,	0CH,	02H,	00H,	00H

	EXTRN	_M_Program
	EXTRN	_T_SolOffWait
	EXTRN	_DC_FmPulse
	EXTRN	_F_InitFlag
	EXTRN	_OperFlag
	EXTRN	_M_AutoOperMode
	EXTRN	_D_RxRearFvVal
	EXTRN	_D_RxFrontFvVal
	PUBLIC	_T_FlowValveSelf
	PUBLIC	_T_FVBrake
	PUBLIC	_M_FVBrakeStep
	PUBLIC	_M_FVInitStep
	PUBLIC	_C_FVMove
	PUBLIC	_C_FVPosition
	PUBLIC	_T_FVSpeed
	PUBLIC	_M_FvRpmStep
	PUBLIC	_C_FvRpmCounter
	PUBLIC	_C_FvBackLash
	PUBLIC	_f_FvBackLashOper
	PUBLIC	_B_FlowValveBuff
	PUBLIC	_C_FlowValveResetCount
	PUBLIC	_M_FVResetStep
	PUBLIC	_T_FmCheck
	PUBLIC	_F_CompulsionStop
	PUBLIC	_M_FVBusy
	PUBLIC	_F_FV_Directionflag
	PUBLIC	_FlowValve_Init
	PUBLIC	_FlowValve_Reset
	PUBLIC	_FlowValve_Set
	PUBLIC	_FlowValve_Move
	PUBLIC	_MassageFun
	PUBLIC	_Auto_FlowValveControl
	PUBLIC	_FV_Reset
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
_T_FlowValveSelf:	DS	(1)
_T_FVBrake:	DS	(1)
_M_FVBrakeStep:	DS	(1)
_M_FVInitStep:	DS	(1)
_C_FVMove:	DS	(2)
_C_FVPosition:	DS	(2)
_T_FVSpeed:	DS	(1)
_M_FvRpmStep:	DS	(1)
_C_FvRpmCounter:	DS	(1)
_C_FvBackLash:	DS	(1)
_f_FvBackLashOper:	DS	(1)
_B_FlowValveBuff:	DS	(1)
_C_FlowValveResetCount:	DS	(1)
_M_FVResetStep:	DS	(1)
_T_FmCheck:	DS	(1)
_F_CompulsionStop:	DS	(1)
_M_FVBusy:	DS	(1)
_F_FV_Directionflag:	DS	(1)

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
; line    26

@@CODEL	CSEG
_FlowValve_Init:
$DGL	1,99
??bf_FlowValve_Init:
; line    28
$DGL	0,3
	mov	a,!_M_Program					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0004						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	bz	$?L0003						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	ret							;[INF] 1, 6
??bb00_FlowValve_Init:
; line    29
?L0004:
; line    30
$DGL	0,5
	clrb	!_M_FVInitStep					;[INF] 3, 1
; line    31
$DGL	0,6
	clrw	ax						;[INF] 1, 1
	movw	!_C_FVMove,ax					;[INF] 3, 1
; line    32
$DGL	0,7
	movw	!_C_FVPosition,ax				;[INF] 3, 1
; line    33
$DGL	0,8
	clrb	!_T_FlowValveSelf				;[INF] 3, 1
; line    34
$DGL	0,9
	clrb	!_T_SolOffWait					;[INF] 3, 1
; line    35
; line    36
; line    37
; line    38
; line    39
; line    40
; line    41
??eb00_FlowValve_Init:
; line    42
?L0003:
; line    43
$DGL	0,18
??ef_FlowValve_Init:
	ret							;[INF] 1, 6
??ee_FlowValve_Init:
; line    53
_FlowValve_Reset:
$DGL	1,109
	push	hl						;[INF] 1, 1
??bf_FlowValve_Reset:
; line    54
$DGL	0,2
	movw	hl,#00H	; 0 					;[INF] 3, 1
; line    55
; line    57
$DGL	0,5
	mov	a,!_M_FVInitStep				;[INF] 3, 1
	movw	bc,#01000H	; 4096 				;[INF] 3, 1
	clrb	x						;[INF] 1, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0013						;[INF] 2, 4
	subw	ax,bc						;[INF] 1, 1
	bz	$?L0014						;[INF] 2, 4
	subw	ax,bc						;[INF] 1, 1
	bz	$?L0015						;[INF] 2, 4
	subw	ax,bc						;[INF] 1, 1
	bz	$?L0016						;[INF] 2, 4
	subw	ax,bc						;[INF] 1, 1
	sknz							;[INF] 2, 1
	br	$!?L0017					;[INF] 3, 3
	subw	ax,bc						;[INF] 1, 1
	sknz							;[INF] 2, 1
	br	$!?L0018					;[INF] 3, 3
	subw	ax,bc						;[INF] 1, 1
	sknz							;[INF] 2, 1
	br	$!?L0019					;[INF] 3, 3
	sub	a,#09EH	; 158 					;[INF] 2, 1
	sknz							;[INF] 2, 1
	br	$!?L0020					;[INF] 3, 3
	br	$!?L0021					;[INF] 3, 3
??bb00_FlowValve_Reset:
; line    58
?L0013:
; line    59
$DGL	0,7
	movw	ax,#0CADH	; 3245 				;[INF] 3, 1
	movw	!_C_FVMove,ax					;[INF] 3, 1
; line    60
$DGL	0,8
	mov	!_M_FVInitStep,#010H	; 16 			;[INF] 4, 1
; line    61
$DGL	0,9
	br	$!?L0012					;[INF] 3, 3
; line    63
?L0014:
; line    64
$DGL	0,12
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#03E8H	; 1000 				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb01_FlowValve_Reset:
; line    65
$DGL	0,13
	mov	!_M_FVInitStep,#020H	; 32 			;[INF] 4, 1
??eb01_FlowValve_Reset:
; line    66
?L0024:
; line    67
$DGL	0,15
	br	$!?L0012					;[INF] 3, 3
; line    69
?L0015:
; line    70
$DGL	0,18
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0654H	; 1620 				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0026						;[INF] 2, 4
??bb02_FlowValve_Reset:
; line    71
$DGL	0,19
	clr1	P3.1						;[INF] 3, 2
; line    72
$DGL	0,20
	set1	P0.6						;[INF] 3, 2
; line    73
$DGL	0,21
	mov	!_M_FVInitStep,#030H	; 48 			;[INF] 4, 1
??eb02_FlowValve_Reset:
; line    74
?L0026:
; line    75
$DGL	0,23
	br	$!?L0012					;[INF] 3, 3
; line    77
?L0016:
; line    79
$DGL	0,27
	movw	ax,!_DC_FmPulse					;[INF] 3, 1
	cmpw	ax,#01FH	; 31 				;[INF] 3, 1
	bc	$?L0028						;[INF] 2, 4
??bb03_FlowValve_Reset:
; line    80
$DGL	0,28
	cmp0	!_T_FmCheck					;[INF] 3, 1
	bnz	$?L0029						;[INF] 2, 4
??bb04_FlowValve_Reset:
; line    81
$DGL	0,29
	mov	l,#01H	; 1 					;[INF] 2, 1
; line    82
$DGL	0,30
	set1	!_F_InitFlag.5					;[INF] 4, 2
; line    83
$DGL	0,31
	clr1	P0.6						;[INF] 3, 2
; line    84
$DGL	0,32
	mov	!_M_FVInitStep,#040H	; 64 			;[INF] 4, 1
??eb04_FlowValve_Reset:
; line    85
??eb03_FlowValve_Reset:
; line    86
$DGL	0,34
	br	$?L0029						;[INF] 2, 3
?L0028:
??bb05_FlowValve_Reset:
; line    87
$DGL	0,35
	mov	l,#00H	; 0 					;[INF] 2, 1
; line    88
$DGL	0,36
	mov	!_T_FmCheck,#0AH	; 10 			;[INF] 4, 1
??eb05_FlowValve_Reset:
; line    89
?L0029:
; line    90
$DGL	0,38
	mov	a,!_F_InitFlag					;[INF] 3, 1
	bf	a.1,$?L0032					;[INF] 3, 5
??bb06_FlowValve_Reset:
; line    91
$DGL	0,39
	mov	l,#01H	; 1 					;[INF] 2, 1
; line    92
$DGL	0,40
	clrb	!_T_FlowValveSelf				;[INF] 3, 1
; line    93
$DGL	0,41
	mov	!_M_FVInitStep,#050H	; 80 			;[INF] 4, 1
??eb06_FlowValve_Reset:
; line    94
?L0032:
; line    95
$DGL	0,43
	br	$?L0012						;[INF] 2, 3
; line    97
?L0017:
; line    98
$DGL	0,46
	mov	a,!_F_InitFlag					;[INF] 3, 1
	bf	a.0,$?L0036					;[INF] 3, 5
??bb07_FlowValve_Reset:
; line    99
$DGL	0,47
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#07BCH	; 1980 				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0036						;[INF] 2, 4
??bb08_FlowValve_Reset:
; line   100
$DGL	0,48
	set1	P0.6						;[INF] 3, 2
; line   101
$DGL	0,49
	clr1	!_F_InitFlag.0					;[INF] 4, 2
; line   102
$DGL	0,50
	set1	!_F_InitFlag.6					;[INF] 4, 2
??eb08_FlowValve_Reset:
; line   103
?L0036:
??eb07_FlowValve_Reset:
; line   104
; line   105
$DGL	0,53
	movw	ax,!_DC_FmPulse					;[INF] 3, 1
	cmpw	ax,#01FH	; 31 				;[INF] 3, 1
	bc	$?L0012						;[INF] 2, 4
	mov	a,!_F_InitFlag					;[INF] 3, 1
	bf	a.6,$?L0012					;[INF] 3, 5
??bb09_FlowValve_Reset:
; line   106
$DGL	0,54
	mov	!_T_FlowValveSelf,#01EH	; 30 			;[INF] 4, 1
; line   107
$DGL	0,55
	set1	P0.6						;[INF] 3, 2
; line   108
$DGL	0,56
	mov	!_M_FVInitStep,#050H	; 80 			;[INF] 4, 1
??eb09_FlowValve_Reset:
; line   109
; line   110
$DGL	0,58
	br	$?L0012						;[INF] 2, 3
; line   112
?L0018:
; line   113
$DGL	0,61
	cmp0	!_T_FlowValveSelf				;[INF] 3, 1
	bnz	$?L0012						;[INF] 2, 4
??bb0A_FlowValve_Reset:
; line   114
$DGL	0,62
	mov	!_T_SolOffWait,#01EH	; 30 			;[INF] 4, 1
; line   115
$DGL	0,63
	clr1	P0.6						;[INF] 3, 2
; line   116
$DGL	0,64
	mov	!_M_FVInitStep,#060H	; 96 			;[INF] 4, 1
??eb0A_FlowValve_Reset:
; line   117
; line   118
$DGL	0,66
	br	$?L0012						;[INF] 2, 3
; line   120
?L0019:
; line   121
$DGL	0,69
	cmp0	!_T_SolOffWait					;[INF] 3, 1
	bnz	$?L0012						;[INF] 2, 4
??bb0B_FlowValve_Reset:
; line   122
$DGL	0,70
	set1	!_F_InitFlag.4					;[INF] 4, 2
; line   123
$DGL	0,71
	clr1	!_F_InitFlag.0					;[INF] 4, 2
; line   124
$DGL	0,72
	mov	!_M_FVInitStep,#0FEH	; 254 			;[INF] 4, 1
??eb0B_FlowValve_Reset:
; line   125
; line   126
$DGL	0,74
	br	$?L0012						;[INF] 2, 3
; line   128
?L0020:
; line   129
$DGL	0,77
	mov	h,#01H	; 1 					;[INF] 2, 1
; line   130
$DGL	0,78
	br	$?L0012						;[INF] 2, 3
; line   132
?L0021:
; line   133
$DGL	0,81
	clrb	!_M_FVInitStep					;[INF] 3, 1
; line   134
$DGL	0,82
	clr1	P0.6						;[INF] 3, 2
; line   135
??eb00_FlowValve_Reset:
; line   136
?L0012:
; line   137
$DGL	0,85
	mov	a,h						;[INF] 1, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
; line   138
; line   138
$DGL	0,86
??ef_FlowValve_Reset:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_FlowValve_Reset:
; line   147
_FlowValve_Set:
$DGL	1,165
	push	hl						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	hl,sp						;[INF] 3, 1
??bf_FlowValve_Set:
; line   148
$DGL	0,2
	mov	[hl+1],#00H	; ret,0 			;[INF] 3, 1
; line   150
$DGL	0,4
	movw	ax,[hl+2]	; cnt 				;[INF] 2, 1
	movw	!_C_FVPosition,ax				;[INF] 3, 1
; line   152
$DGL	0,6
	mov	a,[hl+10]	; speed 			;[INF] 2, 1
	shrw	ax,8						;[INF] 2, 1
	call	!!_FlowValve_Move				;[INF] 4, 3
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb00_FlowValve_Set:
; line   153
$DGL	0,7
	mov	[hl+1],#01H	; ret,1 			;[INF] 3, 1
??eb00_FlowValve_Set:
; line   154
?L0046:
; line   156
$DGL	0,10
	mov	a,[hl+1]	; ret 				;[INF] 2, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
; line   157
; line   157
$DGL	0,11
??ef_FlowValve_Set:
	addw	sp,#04H						;[INF] 2, 1
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_FlowValve_Set:
; line   167
_FlowValve_Move:
$DGL	1,178
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_FlowValve_Move:
; line   168
$DGL	0,2
	mov	h,#00H	; 0 					;[INF] 2, 1
; line   170
$DGL	0,4
	cmp0	!_T_FVSpeed					;[INF] 3, 1
	bz	$?L0050						;[INF] 2, 4
??bb00_FlowValve_Move:
; line   171
$DGL	0,5
	mov	a,h						;[INF] 1, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	br	$!?L0049					;[INF] 3, 3
??eb00_FlowValve_Move:
; line   172
?L0050:
; line   174
$DGL	0,8
	mov	a,!_M_FvRpmStep					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0053						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0054						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0055						;[INF] 2, 4
	br	$?L0056						;[INF] 2, 3
??bb01_FlowValve_Move:
; line   175
?L0053:
; line   176
$DGL	0,10
	mov	!_T_FVSpeed,#03H	; 3 			;[INF] 4, 1
; line   177
$DGL	0,11
	cmp	!_C_FvRpmCounter,#0AH	; 10 			;[INF] 4, 1
	bnc	$?L0059						;[INF] 2, 4
??bb02_FlowValve_Move:
; line   178
$DGL	0,12
	inc	!_C_FvRpmCounter				;[INF] 3, 2
??eb02_FlowValve_Move:
; line   179
$DGL	0,13
	br	$?L0052						;[INF] 2, 3
?L0059:
??bb03_FlowValve_Move:
; line   180
$DGL	0,14
	clrb	!_C_FvRpmCounter				;[INF] 3, 1
; line   181
$DGL	0,15
	oneb	!_M_FvRpmStep					;[INF] 3, 1
??eb03_FlowValve_Move:
; line   182
; line   183
$DGL	0,17
	br	$?L0052						;[INF] 2, 3
; line   184
?L0054:
; line   185
$DGL	0,19
	mov	!_T_FVSpeed,#03H	; 3 			;[INF] 4, 1
; line   186
$DGL	0,20
	cmp	!_C_FvRpmCounter,#0AH	; 10 			;[INF] 4, 1
	bnc	$?L0061						;[INF] 2, 4
??bb04_FlowValve_Move:
; line   187
$DGL	0,21
	inc	!_C_FvRpmCounter				;[INF] 3, 2
??eb04_FlowValve_Move:
; line   188
$DGL	0,22
	br	$?L0052						;[INF] 2, 3
?L0061:
??bb05_FlowValve_Move:
; line   189
$DGL	0,23
	clrb	!_C_FvRpmCounter				;[INF] 3, 1
; line   190
$DGL	0,24
	mov	!_M_FvRpmStep,#02H	; 2 			;[INF] 4, 1
??eb05_FlowValve_Move:
; line   191
; line   192
$DGL	0,26
	br	$?L0052						;[INF] 2, 3
; line   193
?L0055:
; line   194
$DGL	0,28
	mov	a,l						;[INF] 1, 1
	mov	!_T_FVSpeed,a					;[INF] 3, 1
; line   195
$DGL	0,29
	br	$?L0052						;[INF] 2, 3
; line   196
?L0056:
; line   197
$DGL	0,31
	mov	a,l						;[INF] 1, 1
	mov	!_T_FVSpeed,a					;[INF] 3, 1
; line   198
??eb01_FlowValve_Move:
; line   199
?L0052:
; line   202
$DGL	0,36
	movw	ax,!_C_FVMove					;[INF] 3, 1
	cmpw	ax,!_C_FVPosition				;[INF] 3, 1
	bnc	$?L0063						;[INF] 2, 4
??bb06_FlowValve_Move:
; line   203
$DGL	0,37
	incw	!_C_FVMove					;[INF] 3, 2
; line   204
$DGL	0,38
	oneb	!_f_FvBackLashOper				;[INF] 3, 1
; line   205
$DGL	0,39
	oneb	!_M_FVBusy					;[INF] 3, 1
??eb06_FlowValve_Move:
; line   206
$DGL	0,40
	br	$!?L0069					;[INF] 3, 3
?L0063:
	movw	ax,!_C_FVPosition				;[INF] 3, 1
	cmpw	ax,!_C_FVMove					;[INF] 3, 1
	bnc	$?L0065						;[INF] 2, 4
??bb07_FlowValve_Move:
; line   207
$DGL	0,41
	decw	!_C_FVMove					;[INF] 3, 2
; line   208
$DGL	0,42
	mov	!_f_FvBackLashOper,#02H	; 2 			;[INF] 4, 1
; line   209
$DGL	0,43
	oneb	!_M_FVBusy					;[INF] 3, 1
??eb07_FlowValve_Move:
; line   210
$DGL	0,44
	br	$!?L0069					;[INF] 3, 3
?L0065:
	movw	ax,!_C_FVPosition				;[INF] 3, 1
	cmpw	ax,!_C_FVMove					;[INF] 3, 1
	skz							;[INF] 2, 1
	br	$!?L0069					;[INF] 3, 3
??bb08_FlowValve_Move:
; line   211
$DGL	0,45
	mov	a,!_M_FVBrakeStep				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0070						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0071						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0072						;[INF] 2, 4
	br	$?L0073						;[INF] 2, 3
??bb09_FlowValve_Move:
; line   212
?L0070:
; line   213
$DGL	0,47
	cmp0	!_M_FVBusy					;[INF] 3, 1
	bz	$?L0076						;[INF] 2, 4
??bb0A_FlowValve_Move:
; line   214
$DGL	0,48
	cmp	!_f_FvBackLashOper,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0078						;[INF] 2, 4
??bb0B_FlowValve_Move:
; line   215
$DGL	0,49
	cmp	!_C_FvBackLash,#014H	; 20 			;[INF] 4, 1
	bnc	$?L0080						;[INF] 2, 4
??bb0C_FlowValve_Move:
; line   216
$DGL	0,50
	inc	!_C_FvBackLash					;[INF] 3, 2
??eb0C_FlowValve_Move:
; line   217
$DGL	0,51
	br	$?L0077						;[INF] 2, 3
?L0080:
??bb0D_FlowValve_Move:
; line   218
$DGL	0,52
	oneb	!_M_FVBrakeStep					;[INF] 3, 1
??eb0D_FlowValve_Move:
; line   219
??eb0B_FlowValve_Move:
; line   220
$DGL	0,54
	br	$?L0077						;[INF] 2, 3
?L0078:
	cmp	!_f_FvBackLashOper,#02H	; 2 			;[INF] 4, 1
	bnz	$?L0082						;[INF] 2, 4
??bb0E_FlowValve_Move:
; line   221
$DGL	0,55
	cmp0	!_C_FvBackLash					;[INF] 3, 1
	bz	$?L0084						;[INF] 2, 4
??bb0F_FlowValve_Move:
; line   222
$DGL	0,56
	dec	!_C_FvBackLash					;[INF] 3, 2
??eb0F_FlowValve_Move:
; line   223
$DGL	0,57
	br	$?L0069						;[INF] 2, 3
?L0084:
??bb10_FlowValve_Move:
; line   224
$DGL	0,58
	oneb	!_M_FVBrakeStep					;[INF] 3, 1
??eb10_FlowValve_Move:
; line   225
??eb0E_FlowValve_Move:
; line   226
$DGL	0,60
	br	$?L0069						;[INF] 2, 3
?L0082:
??bb11_FlowValve_Move:
; line   227
$DGL	0,61
	mov	!_M_FVBrakeStep,#02H	; 2 			;[INF] 4, 1
??eb11_FlowValve_Move:
; line   228
??eb0A_FlowValve_Move:
; line   229
$DGL	0,63
	br	$?L0069						;[INF] 2, 3
?L0076:
??bb12_FlowValve_Move:
; line   230
$DGL	0,64
	clrb	!_M_FVBrakeStep					;[INF] 3, 1
??eb12_FlowValve_Move:
; line   231
?L0077:
; line   232
$DGL	0,66
	br	$?L0069						;[INF] 2, 3
; line   233
?L0071:
; line   234
$DGL	0,68
	cmp0	!_M_FVBusy					;[INF] 3, 1
	bz	$?L0089						;[INF] 2, 4
??bb13_FlowValve_Move:
; line   235
$DGL	0,69
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.1,$?L0088					;[INF] 3, 5
??bb14_FlowValve_Move:
; line   236
$DGL	0,70
	mov	!_T_FVBrake,#0AH	; 10 			;[INF] 4, 1
??eb14_FlowValve_Move:
; line   237
$DGL	0,71
	br	$?L0089						;[INF] 2, 3
?L0088:
??bb15_FlowValve_Move:
; line   238
$DGL	0,72
	mov	!_T_FVBrake,#05H	; 5 			;[INF] 4, 1
??eb15_FlowValve_Move:
; line   239
?L0089:
??eb13_FlowValve_Move:
; line   240
; line   241
$DGL	0,75
	mov	!_M_FVBrakeStep,#02H	; 2 			;[INF] 4, 1
; line   242
$DGL	0,76
	br	$?L0069						;[INF] 2, 3
; line   243
?L0072:
; line   244
$DGL	0,78
	cmp0	!_M_FVBusy					;[INF] 3, 1
	bz	$?L0090						;[INF] 2, 4
??bb16_FlowValve_Move:
; line   245
$DGL	0,79
	cmp0	!_T_FVBrake					;[INF] 3, 1
	bnz	$?L0069						;[INF] 2, 4
??bb17_FlowValve_Move:
; line   246
$DGL	0,80
	clrb	!_M_FvRpmStep					;[INF] 3, 1
; line   247
$DGL	0,81
	clrb	!_M_FVBrakeStep					;[INF] 3, 1
; line   248
$DGL	0,82
	and	P7,#0FH	; 15 					;[INF] 3, 2
; line   249
$DGL	0,83
	clrb	!_f_FvBackLashOper				;[INF] 3, 1
; line   250
$DGL	0,84
	clrb	!_M_FVBusy					;[INF] 3, 1
??eb17_FlowValve_Move:
; line   251
??eb16_FlowValve_Move:
; line   252
$DGL	0,86
	br	$?L0069						;[INF] 2, 3
?L0090:
??bb18_FlowValve_Move:
; line   253
$DGL	0,87
	clrb	!_M_FVBrakeStep					;[INF] 3, 1
??eb18_FlowValve_Move:
; line   254
; line   255
$DGL	0,89
	br	$?L0069						;[INF] 2, 3
; line   257
?L0073:
; line   258
$DGL	0,92
	clrb	!_M_FVBrakeStep					;[INF] 3, 1
; line   259
??eb09_FlowValve_Move:
; line   260
?L0069:
??eb08_FlowValve_Move:
; line   261
??bb19_FlowValve_Move:
??eb19_FlowValve_Move:
; line   264
$DGL	0,98
	cmp0	!_f_FvBackLashOper				;[INF] 3, 1
	bz	$?L0094						;[INF] 2, 4
??bb1A_FlowValve_Move:
; line   265
$DGL	0,99
	mov	a,P7						;[INF] 2, 1
	and	a,#0FH	; 15 					;[INF] 2, 1
	mov	c,a						;[INF] 1, 1
	movw	ax,!_C_FVMove					;[INF] 3, 1
	xch	a,x						;[INF] 1, 1
	add	a,!_C_FvBackLash				;[INF] 3, 1
	xch	a,x						;[INF] 1, 1
	addc	a,#00H	; 0 					;[INF] 2, 1
	clrb	a						;[INF] 1, 1
	xch	a,x						;[INF] 1, 1
	and	a,#03H	; 3 					;[INF] 2, 1
	xch	a,x						;[INF] 1, 1
	addw	ax,#mirlw (_FVPhaseDB)				;[INF] 3, 1
	movw	de,ax						;[INF] 1, 1
	mov	a,[de]						;[INF] 1, 1
	and	a,#0F0H	; 240 					;[INF] 2, 1
	or	a,c						;[INF] 2, 1
	mov	P7,a						;[INF] 2, 1
??eb1A_FlowValve_Move:
; line   266
?L0094:
; line   267
$DGL	0,101
	cmp0	!_M_FVBusy					;[INF] 3, 1
	sknz							;[INF] 2, 1
; line   268
??bb1B_FlowValve_Move:
; line   269
$DGL	0,103
	mov	h,#01H	; 1 					;[INF] 2, 1
??eb1B_FlowValve_Move:
; line   270
?L0096:
; line   271
$DGL	0,105
	mov	a,h						;[INF] 1, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
; line   272
?L0049:
; line   272
$DGL	0,106
??ef_FlowValve_Move:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_FlowValve_Move:
; line   282
_MassageFun:
$DGL	1,298
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_MassageFun:
; line   284
$DGL	0,3
	mov	a,l						;[INF] 1, 1
	dec	a						;[INF] 1, 1
	bz	$?L0102						;[INF] 2, 4
	mov	a,l						;[INF] 1, 1
	cmp	a,#05H	; 5 					;[INF] 2, 1
	bnz	$?L0100						;[INF] 2, 4
?L0102:
??bb00_MassageFun:
; line   285
$DGL	0,4
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.3,$?L0103					;[INF] 3, 5
??bb01_MassageFun:
; line   286
$DGL	0,5
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,!_DT_FVRLocation+2				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0107						;[INF] 2, 4
??bb02_MassageFun:
; line   287
$DGL	0,6
	set1	!_OperFlag.3					;[INF] 4, 2
??eb02_MassageFun:
; line   288
??eb01_MassageFun:
; line   289
$DGL	0,8
	br	$?L0107						;[INF] 2, 3
?L0103:
??bb03_MassageFun:
; line   290
$DGL	0,9
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,!_DT_FVRLocation+10				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb04_MassageFun:
; line   291
$DGL	0,10
	clr1	!_OperFlag.3					;[INF] 4, 2
??eb04_MassageFun:
; line   292
?L0107:
??eb03_MassageFun:
; line   293
??eb00_MassageFun:
; line   294
$DGL	0,13
	br	$?L0123						;[INF] 2, 3
?L0100:
	mov	a,l						;[INF] 1, 1
	cmp	a,#03H	; 3 					;[INF] 2, 1
	bnz	$?L0109						;[INF] 2, 4
??bb05_MassageFun:
; line   295
$DGL	0,14
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.3,$?L0111					;[INF] 3, 5
??bb06_MassageFun:
; line   296
$DGL	0,15
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,!_DT_FVFLocation+2				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0123						;[INF] 2, 4
??bb07_MassageFun:
; line   297
$DGL	0,16
	set1	!_OperFlag.3					;[INF] 4, 2
??eb07_MassageFun:
; line   298
??eb06_MassageFun:
; line   299
$DGL	0,18
	br	$?L0123						;[INF] 2, 3
?L0111:
??bb08_MassageFun:
; line   300
$DGL	0,19
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,!_DT_FVFLocation+10				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0123						;[INF] 2, 4
??bb09_MassageFun:
; line   301
$DGL	0,20
	clr1	!_OperFlag.3					;[INF] 4, 2
??eb09_MassageFun:
; line   302
??eb08_MassageFun:
; line   303
??eb05_MassageFun:
; line   304
$DGL	0,23
	br	$?L0123						;[INF] 2, 3
?L0109:
	mov	a,l						;[INF] 1, 1
	cmp	a,#02H	; 2 					;[INF] 2, 1
	bnz	$?L0123						;[INF] 2, 4
??bb0A_MassageFun:
; line   305
$DGL	0,24
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.3,$?L0119					;[INF] 3, 5
??bb0B_MassageFun:
; line   306
$DGL	0,25
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,!_DT_FVWLocation+2				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0123						;[INF] 2, 4
??bb0C_MassageFun:
; line   307
$DGL	0,26
	set1	!_OperFlag.3					;[INF] 4, 2
??eb0C_MassageFun:
; line   308
??eb0B_MassageFun:
; line   309
$DGL	0,28
	br	$?L0123						;[INF] 2, 3
?L0119:
??bb0D_MassageFun:
; line   310
$DGL	0,29
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,!_DT_FVWLocation+10				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb0E_MassageFun:
; line   311
$DGL	0,30
	clr1	!_OperFlag.3					;[INF] 4, 2
??eb0E_MassageFun:
; line   312
?L0123:
??eb0D_MassageFun:
; line   313
??eb0A_MassageFun:
; line   314
??bb0F_MassageFun:
??eb0F_MassageFun:
; line   315
$DGL	0,34
??ef_MassageFun:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_MassageFun:
; line   324
_Auto_FlowValveControl:
$DGL	1,369
??bf_Auto_FlowValveControl:
; line   326
$DGL	0,3
	mov	a,!_OperFlag					;[INF] 3, 1
	bf	a.1,$?L0127					;[INF] 3, 5
??bb00_Auto_FlowValveControl:
; line   327
$DGL	0,4
	mov	x,!_M_AutoOperMode				;[INF] 3, 1
	clrb	a						;[INF] 1, 1
	call	!!_MassageFun					;[INF] 4, 3
??eb00_Auto_FlowValveControl:
; line   328
$DGL	0,5
	ret							;[INF] 1, 6
?L0127:
??bb01_Auto_FlowValveControl:
; line   329
$DGL	0,6
	cmp	!_M_AutoOperMode,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0129						;[INF] 2, 4
??bb02_Auto_FlowValveControl:
; line   330
$DGL	0,7
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxRearFvVal				;[INF] 3, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_DT_FVRLocation[bc]				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
??eb02_Auto_FlowValveControl:
; line   331
$DGL	0,8
	ret							;[INF] 1, 6
?L0129:
	cmp	!_M_AutoOperMode,#03H	; 3 			;[INF] 4, 1
	bnz	$?L0131						;[INF] 2, 4
??bb03_Auto_FlowValveControl:
; line   332
$DGL	0,9
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxFrontFvVal				;[INF] 3, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_DT_FVFLocation[bc]				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
??eb03_Auto_FlowValveControl:
; line   333
?L0131:
??bb04_Auto_FlowValveControl:
??eb04_Auto_FlowValveControl:
??eb01_Auto_FlowValveControl:
; line   334
; line   335
$DGL	0,12
??ef_Auto_FlowValveControl:
	ret							;[INF] 1, 6
??ee_Auto_FlowValveControl:
; line   344
_FV_Reset:
$DGL	1,395
	push	hl						;[INF] 1, 1
??bf_FV_Reset:
; line   345
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   347
$DGL	0,4
	mov	a,!_M_FVResetStep				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0136						;[INF] 2, 4
	sub	a,#010H	; 16 					;[INF] 2, 1
	bz	$?L0137						;[INF] 2, 4
	sub	a,#010H	; 16 					;[INF] 2, 1
	bz	$?L0138						;[INF] 2, 4
	sub	a,#0DEH	; 222 					;[INF] 2, 1
	bz	$?L0139						;[INF] 2, 4
	br	$?L0140						;[INF] 2, 3
??bb00_FV_Reset:
; line   348
?L0136:
; line   349
$DGL	0,6
	movw	ax,#0CADH	; 3245 				;[INF] 3, 1
	movw	!_C_FVMove,ax					;[INF] 3, 1
; line   350
$DGL	0,7
	mov	!_M_FVResetStep,#010H	; 16 			;[INF] 4, 1
; line   351
$DGL	0,8
	br	$?L0135						;[INF] 2, 3
; line   353
?L0137:
; line   354
$DGL	0,11
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#03E8H	; 1000 				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0135						;[INF] 2, 4
??bb01_FV_Reset:
; line   355
$DGL	0,12
	mov	!_M_FVResetStep,#020H	; 32 			;[INF] 4, 1
??eb01_FV_Reset:
; line   356
; line   357
$DGL	0,14
	br	$?L0135						;[INF] 2, 3
; line   359
?L0138:
; line   360
$DGL	0,17
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0654H	; 1620 				;[INF] 3, 1
	call	!!_FlowValve_Set				;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0135						;[INF] 2, 4
??bb02_FV_Reset:
; line   361
$DGL	0,18
	mov	!_M_FVResetStep,#0FEH	; 254 			;[INF] 4, 1
??eb02_FV_Reset:
; line   362
; line   363
$DGL	0,20
	br	$?L0135						;[INF] 2, 3
; line   365
?L0139:
; line   366
$DGL	0,23
	clrb	!_M_FVResetStep					;[INF] 3, 1
; line   367
$DGL	0,24
	mov	l,#01H	; 1 					;[INF] 2, 1
; line   368
$DGL	0,25
	br	$?L0135						;[INF] 2, 3
; line   370
?L0140:
; line   371
$DGL	0,28
	clrb	!_M_FVResetStep					;[INF] 3, 1
; line   372
$DGL	0,29
	clr1	P0.6						;[INF] 3, 2
; line   373
??eb00_FV_Reset:
; line   374
?L0135:
; line   375
$DGL	0,32
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   376
; line   376
$DGL	0,33
??ef_FV_Reset:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_FV_Reset:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\06_flowvalve.c
;
; $FUNC FlowValve_Init(26)
;	void=(void)
;	CODE SIZE= 30 bytes, CLOCK_SIZE= 30 clocks, STACK_SIZE= 0 bytes
;
; $FUNC FlowValve_Reset(53)
;	bc=(void)
;	CODE SIZE= 274 bytes, CLOCK_SIZE= 209 clocks, STACK_SIZE= 8 bytes
;
; $CALL FlowValve_Set(64)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(70)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(99)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $FUNC FlowValve_Set(147)
;	bc=(unsigned int cnt:ax, unsigned char speed:[sp+4])
;	CODE SIZE= 37 bytes, CLOCK_SIZE= 26 clocks, STACK_SIZE= 10 bytes
;
; $CALL FlowValve_Move(152)
;	bc=(int:ax)
;
; $FUNC FlowValve_Move(167)
;	bc=(unsigned char speed:x)
;	CODE SIZE= 323 bytes, CLOCK_SIZE= 254 clocks, STACK_SIZE= 2 bytes
;
; $FUNC MassageFun(282)
;	void=(unsigned char type:x)
;	CODE SIZE= 159 bytes, CLOCK_SIZE= 150 clocks, STACK_SIZE= 8 bytes
;
; $CALL FlowValve_Set(286)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(290)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(296)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(300)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(306)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(310)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $FUNC Auto_FlowValveControl(324)
;	void=(void)
;	CODE SIZE= 67 bytes, CLOCK_SIZE= 65 clocks, STACK_SIZE= 6 bytes
;
; $CALL MassageFun(327)
;	void=(int:ax)
;
; $CALL FlowValve_Set(330)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(332)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $FUNC FV_Reset(344)
;	bc=(void)
;	CODE SIZE= 93 bytes, CLOCK_SIZE= 84 clocks, STACK_SIZE= 8 bytes
;
; $CALL FlowValve_Set(354)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL FlowValve_Set(360)
;	bc=(unsigned int:ax, int:[sp+4])

; Target chip : R5F100LE
; Device file : V1.14 
