; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:30

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\05_nozzle.c -oDefaultBuild -_msgoff -
;             qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSourc
;             e\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\05_nozzle.c
; Asm-file  : DefaultBuild\05_nozzle.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		019AH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 05_nozzle.c
$DGS	MOD_NAM, 05_nozzle,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	GLV_SYM, _Nozzle_Init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	06DH,	01H,	00H
$DGS	BEG_FUN, ??bf_Nozzle_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	067H
$DGS	BEG_BLK, ??bb00_Nozzle_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	00H
$DGS	END_BLK, ??eb00_Nozzle_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_FUN, ??ef_Nozzle_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	GLV_SYM, _Nozzle_Reset,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	098H,	01H,	00H
$DGS	BEG_FUN, ??bf_Nozzle_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 035H,		02H,	072H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	074H
$DGS	BEG_BLK, ??bb01_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	078H
$DGS	END_BLK, ??eb01_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	BEG_BLK, ??bb02_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	07CH
$DGS	END_BLK, ??eb02_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 014H
$DGS	BEG_BLK, ??bb03_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 017H,		00H,	080H
$DGS	END_BLK, ??eb03_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01AH
$DGS	BEG_BLK, ??bb04_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01EH,		00H,	082H
$DGS	BEG_BLK, ??bb05_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01FH,		00H,	088H
$DGS	END_BLK, ??eb05_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 023H
$DGS	END_BLK, ??eb04_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 024H
$DGS	BEG_BLK, ??bb06_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 025H,		00H,	08CH
$DGS	END_BLK, ??eb06_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 027H
$DGS	BEG_BLK, ??bb07_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02BH,		00H,	08EH
$DGS	BEG_BLK, ??bb08_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02CH,		00H,	00H
$DGS	END_BLK, ??eb08_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 032H
$DGS	END_BLK, ??eb07_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	END_BLK, ??eb00_Nozzle_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03CH
$DGS	END_FUN, ??ef_Nozzle_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 03FH
$DGS	GLV_SYM, _Nozzle_Set,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0B1H,	01H,	00H
$DGS	BEG_FUN, ??bf_Nozzle_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 07DH,		04H,	09FH
$DGS	FUN_ARG, _cnt,		02H,	0FFFFH,	0EH,	09H,	00H,	00H
$DGS	FUN_ARG, _speed,	0AH,	0FFFFH,	0CH,	09H,	00H,	00H
$DGS	AUT_VAR, _ret,		01H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	0A1H
$DGS	BEG_BLK, ??bb01_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 07H,		00H,	0A7H
$DGS	END_BLK, ??eb01_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 09H
$DGS	END_BLK, ??eb00_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	BEG_BLK, ??bb02_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	0A9H
$DGS	BEG_BLK, ??bb03_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	00H
$DGS	END_BLK, ??eb03_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	END_BLK, ??eb02_Nozzle_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	END_FUN, ??ef_Nozzle_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	GLV_SYM, _Nozzle_Move,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0125H,	01H,	00H
$DGS	BEG_FUN, ??bf_Nozzle_Move,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 098H,		02H,	0B7H
$DGS	REG_PAR, _speed,	06H,	0FFFFH,	010CH,	011H,	00H,	00H
$DGS	REG_VAR, _ret,		07H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0BBH
$DGS	END_BLK, ??eb00_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	BEG_BLK, ??bb01_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0BDH
$DGS	BEG_BLK, ??bb02_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0C1H
$DGS	END_BLK, ??eb02_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb03_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	0C5H
$DGS	END_BLK, ??eb03_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	BEG_BLK, ??bb04_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 015H,		00H,	0C9H
$DGS	END_BLK, ??eb04_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 017H
$DGS	BEG_BLK, ??bb05_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 017H,		00H,	0CFH
$DGS	END_BLK, ??eb05_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01AH
$DGS	END_BLK, ??eb01_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 022H
$DGS	BEG_BLK, ??bb06_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 025H,		00H,	0D3H
$DGS	END_BLK, ??eb06_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 029H
$DGS	BEG_BLK, ??bb07_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 029H,		00H,	0D7H
$DGS	END_BLK, ??eb07_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02DH
$DGS	BEG_BLK, ??bb08_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02DH,		00H,	0D9H
$DGS	BEG_BLK, ??bb09_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02EH,		00H,	0DBH
$DGS	BEG_BLK, ??bb0A_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 030H,		00H,	0DDH
$DGS	BEG_BLK, ??bb0B_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 031H,		00H,	0DFH
$DGS	BEG_BLK, ??bb0C_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 032H,		00H,	0E3H
$DGS	END_BLK, ??eb0C_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 034H
$DGS	BEG_BLK, ??bb0D_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 034H,		00H,	0E9H
$DGS	END_BLK, ??eb0D_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 036H
$DGS	END_BLK, ??eb0B_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 037H
$DGS	BEG_BLK, ??bb0E_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 037H,		00H,	0EBH
$DGS	BEG_BLK, ??bb0F_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 038H,		00H,	0EFH
$DGS	END_BLK, ??eb0F_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03AH
$DGS	BEG_BLK, ??bb10_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03AH,		00H,	0F7H
$DGS	END_BLK, ??eb10_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03CH
$DGS	END_BLK, ??eb0E_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03DH
$DGS	END_BLK, ??eb0A_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03EH
$DGS	BEG_BLK, ??bb11_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03EH,		00H,	0FBH
$DGS	END_BLK, ??eb11_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 040H
$DGS	BEG_BLK, ??bb12_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 043H,		00H,	0FDH
$DGS	BEG_BLK, ??bb13_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 044H,		00H,	0101H
$DGS	END_BLK, ??eb13_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 046H
$DGS	BEG_BLK, ??bb14_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 046H,		00H,	0107H
$DGS	END_BLK, ??eb14_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 048H
$DGS	END_BLK, ??eb12_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 049H
$DGS	BEG_BLK, ??bb15_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04DH,		00H,	0109H
$DGS	BEG_BLK, ??bb16_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04EH,		00H,	010FH
$DGS	END_BLK, ??eb16_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 054H
$DGS	END_BLK, ??eb15_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 055H
$DGS	BEG_BLK, ??bb17_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 055H,		00H,	0117H
$DGS	END_BLK, ??eb17_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 057H
$DGS	END_BLK, ??eb09_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05CH
$DGS	END_BLK, ??eb08_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05DH
$DGS	BEG_BLK, ??bb18_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05DH,		00H,	011BH
$DGS	END_BLK, ??eb18_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05DH
$DGS	BEG_BLK, ??bb19_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 060H,		00H,	011FH
$DGS	END_BLK, ??eb19_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 063H
$DGS	BEG_BLK, ??bb1A_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 065H,		00H,	00H
$DGS	END_BLK, ??eb1A_Nozzle_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 067H
$DGS	END_FUN, ??ef_Nozzle_Move,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 069H
$DGS	GLV_SYM, _NZMoveFun,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0180H,	01H,	00H
$DGS	BEG_FUN, ??bf_NZMoveFun,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 010AH,		02H,	012AH
$DGS	REG_PAR, _type,		06H,	0FFFFH,	010CH,	011H,	00H,	00H
$DGS	BEG_BLK, ??bb00_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	012CH
$DGS	BEG_BLK, ??bb01_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	012EH
$DGS	BEG_BLK, ??bb02_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	0134H
$DGS	END_BLK, ??eb02_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	END_BLK, ??eb01_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	BEG_BLK, ??bb03_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0136H
$DGS	BEG_BLK, ??bb04_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 09H,		00H,	013EH
$DGS	END_BLK, ??eb04_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	END_BLK, ??eb03_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	END_BLK, ??eb00_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb05_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	0140H
$DGS	BEG_BLK, ??bb06_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0EH,		00H,	0142H
$DGS	BEG_BLK, ??bb07_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	0148H
$DGS	END_BLK, ??eb07_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_BLK, ??eb06_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	BEG_BLK, ??bb08_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 012H,		00H,	014AH
$DGS	BEG_BLK, ??bb09_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 013H,		00H,	0152H
$DGS	END_BLK, ??eb09_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 015H
$DGS	END_BLK, ??eb08_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	END_BLK, ??eb05_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 017H
$DGS	BEG_BLK, ??bb0A_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 017H,		00H,	0154H
$DGS	BEG_BLK, ??bb0B_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 018H,		00H,	0156H
$DGS	BEG_BLK, ??bb0C_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 019H,		00H,	015CH
$DGS	END_BLK, ??eb0C_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01BH
$DGS	END_BLK, ??eb0B_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01CH
$DGS	BEG_BLK, ??bb0D_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01CH,		00H,	015EH
$DGS	BEG_BLK, ??bb0E_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01DH,		00H,	0166H
$DGS	END_BLK, ??eb0E_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01FH
$DGS	END_BLK, ??eb0D_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 020H
$DGS	END_BLK, ??eb0A_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	BEG_BLK, ??bb0F_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 021H,		00H,	0168H
$DGS	BEG_BLK, ??bb10_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 022H,		00H,	016AH
$DGS	BEG_BLK, ??bb11_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 023H,		00H,	0170H
$DGS	END_BLK, ??eb11_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 025H
$DGS	END_BLK, ??eb10_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 026H
$DGS	BEG_BLK, ??bb12_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 026H,		00H,	0172H
$DGS	BEG_BLK, ??bb13_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 027H,		00H,	017AH
$DGS	END_BLK, ??eb13_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 029H
$DGS	END_BLK, ??eb12_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02AH
$DGS	END_BLK, ??eb0F_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02BH
$DGS	BEG_BLK, ??bb14_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02BH,		00H,	00H
$DGS	END_BLK, ??eb14_NZMoveFun,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02DH
$DGS	END_FUN, ??ef_NZMoveFun,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 02EH
$DGS	GLV_SYM, _Auto_NozzleControl,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	019AH,	01H,	00H
$DGS	BEG_FUN, ??bf_Auto_NozzleControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0140H,		00H,	0184H
$DGS	BEG_BLK, ??bb00_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	0188H
$DGS	END_BLK, ??eb00_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	BEG_BLK, ??bb01_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	018AH
$DGS	BEG_BLK, ??bb02_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	018EH
$DGS	END_BLK, ??eb02_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	BEG_BLK, ??bb03_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0192H
$DGS	END_BLK, ??eb03_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	BEG_BLK, ??bb04_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	00H
$DGS	END_BLK, ??eb04_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	END_BLK, ??eb01_Auto_NozzleControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	END_FUN, ??ef_Auto_NozzleControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	GLV_SYM, _M_NZInitStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_NZSpeed,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_NZMove,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_NZPosition,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_NZBrake,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_NZBrakeStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_NzRpmStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_NzRpmCounter,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_NzBackLash,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _f_NzBackLashOper,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _B_NozzleBuff,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_NozzleResetWait,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_NozzleBusy,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _OperFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _F_InitFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_FVBrakeStep,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxRearNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxKidsNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxFrontNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxWideRearNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _M_AutoOperMode,	U,	U,	0CH,	02H,	00H,	00H

	EXTRN	_M_Program
	EXTRN	_OperFlag
	EXTRN	_F_InitFlag
	EXTRN	_M_FVBrakeStep
	EXTRN	_D_RxRearNzVal
	EXTRN	_D_RxKidsNzVal
	EXTRN	_D_RxFrontNzVal
	EXTRN	_D_RxWideRearNzVal
	EXTRN	_M_AutoOperMode
	PUBLIC	_M_NZInitStep
	PUBLIC	_T_NZSpeed
	PUBLIC	_C_NZMove
	PUBLIC	_C_NZPosition
	PUBLIC	_T_NZBrake
	PUBLIC	_M_NZBrakeStep
	PUBLIC	_M_NzRpmStep
	PUBLIC	_C_NzRpmCounter
	PUBLIC	_C_NzBackLash
	PUBLIC	_f_NzBackLashOper
	PUBLIC	_B_NozzleBuff
	PUBLIC	_T_NozzleResetWait
	PUBLIC	_M_NozzleBusy
	PUBLIC	_Nozzle_Init
	PUBLIC	_Nozzle_Reset
	PUBLIC	_Nozzle_Set
	PUBLIC	_Nozzle_Move
	PUBLIC	_NZMoveFun
	PUBLIC	_Auto_NozzleControl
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
_M_NZInitStep:	DS	(1)
_T_NZSpeed:	DS	(1)
_C_NZMove:	DS	(2)
_C_NZPosition:	DS	(2)
_T_NZBrake:	DS	(1)
_M_NZBrakeStep:	DS	(1)
_M_NzRpmStep:	DS	(1)
_C_NzRpmCounter:	DS	(1)
_C_NzBackLash:	DS	(1)
_f_NzBackLashOper:	DS	(1)
_B_NozzleBuff:	DS	(1)
_T_NozzleResetWait:	DS	(1)
_M_NozzleBusy:	DS	(1)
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
_Nozzle_Init:
$DGL	1,99
??bf_Nozzle_Init:
; line    29
$DGL	0,3
	mov	a,!_M_Program					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0004						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	bz	$?L0003						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	ret							;[INF] 1, 6
??bb00_Nozzle_Init:
; line    30
?L0004:
; line    31
$DGL	0,5
	clrb	!_M_NZInitStep					;[INF] 3, 1
; line    32
$DGL	0,6
	clrw	ax						;[INF] 1, 1
	movw	!_C_NZMove,ax					;[INF] 3, 1
; line    33
$DGL	0,7
	movw	!_C_NZPosition,ax				;[INF] 3, 1
; line    34
$DGL	0,8
	clr1	!_OperFlag.0					;[INF] 4, 2
; line    35
$DGL	0,9
	clrb	!_M_NZBrakeStep					;[INF] 3, 1
; line    36
; line    37
; line    38
; line    39
; line    40
; line    41
; line    42
??eb00_Nozzle_Init:
; line    43
?L0003:
; line    44
$DGL	0,18
??ef_Nozzle_Init:
	ret							;[INF] 1, 6
??ee_Nozzle_Init:
; line    53
_Nozzle_Reset:
$DGL	1,109
	push	hl						;[INF] 1, 1
??bf_Nozzle_Reset:
; line    54
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line    56
$DGL	0,4
	mov	a,!_M_NZInitStep				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0013						;[INF] 2, 4
	sub	a,#010H	; 16 					;[INF] 2, 1
	bz	$?L0014						;[INF] 2, 4
	sub	a,#010H	; 16 					;[INF] 2, 1
	bz	$?L0015						;[INF] 2, 4
	sub	a,#010H	; 16 					;[INF] 2, 1
	bz	$?L0016						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0017						;[INF] 2, 4
	sub	a,#0FH	; 15 					;[INF] 2, 1
	sknz							;[INF] 2, 1
	br	$!?L0018					;[INF] 3, 3
	sub	a,#0BEH	; 190 					;[INF] 2, 1
	sknz							;[INF] 2, 1
	br	$!?L0019					;[INF] 3, 3
	br	$!?L0020					;[INF] 3, 3
??bb00_Nozzle_Reset:
; line    57
?L0013:
; line    58
$DGL	0,6
	movw	ax,#03E8H	; 1000 				;[INF] 3, 1
	movw	!_C_NZMove,ax					;[INF] 3, 1
; line    59
$DGL	0,7
	mov	!_M_NZInitStep,#010H	; 16 			;[INF] 4, 1
; line    60
$DGL	0,8
	br	$!?L0012					;[INF] 3, 3
; line    61
?L0014:
; line    62
$DGL	0,10
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#07D0H	; 2000 				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb01_Nozzle_Reset:
; line    63
$DGL	0,11
	mov	!_M_NZInitStep,#020H	; 32 			;[INF] 4, 1
??eb01_Nozzle_Reset:
; line    64
?L0023:
; line    65
$DGL	0,13
	br	$!?L0012					;[INF] 3, 3
; line    66
?L0015:
; line    67
$DGL	0,15
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0258H	; 600 				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0025						;[INF] 2, 4
??bb02_Nozzle_Reset:
; line    68
$DGL	0,16
	movw	ax,#03E8H	; 1000 				;[INF] 3, 1
	movw	!_C_NZPosition,ax				;[INF] 3, 1
; line    69
$DGL	0,17
	movw	!_C_NZMove,ax					;[INF] 3, 1
; line    70
$DGL	0,18
	mov	!_M_NZInitStep,#030H	; 48 			;[INF] 4, 1
; line    71
$DGL	0,19
	mov	!_T_NozzleResetWait,#0AH	; 10 		;[INF] 4, 1
??eb02_Nozzle_Reset:
; line    72
?L0025:
; line    73
$DGL	0,21
	br	$?L0012						;[INF] 2, 3
; line    74
?L0016:
; line    75
$DGL	0,23
	cmp0	!_T_NozzleResetWait				;[INF] 3, 1
	bnz	$?L0012						;[INF] 2, 4
??bb03_Nozzle_Reset:
; line    77
$DGL	0,25
	mov	!_M_NZInitStep,#031H	; 49 			;[INF] 4, 1
??eb03_Nozzle_Reset:
; line    78
; line    79
$DGL	0,27
	br	$?L0012						;[INF] 2, 3
; line    81
?L0017:
; line    82
$DGL	0,30
	mov	a,!_F_InitFlag					;[INF] 3, 1
	bf	a.5,$?L0031					;[INF] 3, 5
??bb04_Nozzle_Reset:
; line    83
$DGL	0,31
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#05A0H	; 1440 				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0031						;[INF] 2, 4
??bb05_Nozzle_Reset:
; line    84
$DGL	0,32
	set1	!_F_InitFlag.0					;[INF] 4, 2
; line    85
$DGL	0,33
	clr1	!_F_InitFlag.5					;[INF] 4, 2
; line    86
$DGL	0,34
	mov	!_M_NZInitStep,#040H	; 64 			;[INF] 4, 1
??eb05_Nozzle_Reset:
; line    87
?L0031:
??eb04_Nozzle_Reset:
; line    88
; line    89
$DGL	0,37
	mov	a,!_F_InitFlag					;[INF] 3, 1
	bf	a.1,$?L0012					;[INF] 3, 5
??bb06_Nozzle_Reset:
; line    90
$DGL	0,38
	mov	!_M_NZInitStep,#040H	; 64 			;[INF] 4, 1
??eb06_Nozzle_Reset:
; line    91
; line    92
$DGL	0,40
	br	$?L0012						;[INF] 2, 3
; line    94
?L0018:
; line    95
$DGL	0,43
	mov	a,!_F_InitFlag					;[INF] 3, 1
	bf	a.4,$?L0012					;[INF] 3, 5
??bb07_Nozzle_Reset:
; line    96
$DGL	0,44
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0406H	; 1030 				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0012						;[INF] 2, 4
??bb08_Nozzle_Reset:
; line    97
$DGL	0,45
	movw	ax,#03E8H	; 1000 				;[INF] 3, 1
	movw	!_C_NZPosition,ax				;[INF] 3, 1
; line    98
$DGL	0,46
	movw	!_C_NZMove,ax					;[INF] 3, 1
; line    99
$DGL	0,47
	clr1	!_F_InitFlag.4					;[INF] 4, 2
; line   101
$DGL	0,49
	mov	!_M_NZInitStep,#0FEH	; 254 			;[INF] 4, 1
??eb08_Nozzle_Reset:
; line   102
??eb07_Nozzle_Reset:
; line   103
; line   104
$DGL	0,52
	br	$?L0012						;[INF] 2, 3
; line   106
?L0019:
; line   107
$DGL	0,55
	mov	l,#01H	; 1 					;[INF] 2, 1
; line   108
$DGL	0,56
	br	$?L0012						;[INF] 2, 3
; line   109
?L0020:
; line   110
$DGL	0,58
	clrb	!_M_NZInitStep					;[INF] 3, 1
; line   111
??eb00_Nozzle_Reset:
; line   112
?L0012:
; line   114
$DGL	0,62
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   115
; line   115
$DGL	0,63
??ef_Nozzle_Reset:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Nozzle_Reset:
; line   125
_Nozzle_Set:
$DGL	1,152
	push	hl						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	hl,sp						;[INF] 3, 1
??bf_Nozzle_Set:
; line   126
$DGL	0,2
	mov	[hl+1],#00H	; ret,0 			;[INF] 3, 1
; line   128
$DGL	0,4
	movw	ax,[hl+2]	; cnt 				;[INF] 2, 1
	movw	!_C_NZPosition,ax				;[INF] 3, 1
; line   130
$DGL	0,6
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.0,$?L0041					;[INF] 3, 5
??bb00_Nozzle_Set:
; line   131
$DGL	0,7
	mov	a,[hl+10]	; speed 			;[INF] 2, 1
	shrw	ax,8						;[INF] 2, 1
	call	!!_Nozzle_Move					;[INF] 4, 3
	dec	c						;[INF] 1, 1
	bnz	$?L0045						;[INF] 2, 4
??bb01_Nozzle_Set:
; line   132
$DGL	0,8
	mov	[hl+1],#01H	; ret,1 			;[INF] 3, 1
??eb01_Nozzle_Set:
; line   133
??eb00_Nozzle_Set:
; line   134
$DGL	0,10
	br	$?L0045						;[INF] 2, 3
?L0041:
??bb02_Nozzle_Set:
; line   135
$DGL	0,11
	mov	a,[hl+10]	; speed 			;[INF] 2, 1
	shrw	ax,8						;[INF] 2, 1
	call	!!_Nozzle_Move					;[INF] 4, 3
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb03_Nozzle_Set:
; line   136
$DGL	0,12
	mov	[hl+1],#01H	; ret,1 			;[INF] 3, 1
??eb03_Nozzle_Set:
; line   137
?L0045:
??eb02_Nozzle_Set:
; line   138
; line   140
$DGL	0,16
	mov	a,[hl+1]	; ret 				;[INF] 2, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
; line   141
; line   141
$DGL	0,17
??ef_Nozzle_Set:
	addw	sp,#04H						;[INF] 2, 1
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Nozzle_Set:
; line   152
_Nozzle_Move:
$DGL	1,177
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_Nozzle_Move:
; line   153
$DGL	0,2
	mov	h,#00H	; 0 					;[INF] 2, 1
; line   155
$DGL	0,4
	cmp0	!_T_NZSpeed					;[INF] 3, 1
	bz	$?L0049						;[INF] 2, 4
??bb00_Nozzle_Move:
; line   156
$DGL	0,5
	mov	a,h						;[INF] 1, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	br	$!?L0048					;[INF] 3, 3
??eb00_Nozzle_Move:
; line   157
?L0049:
; line   159
$DGL	0,8
	mov	a,!_M_NzRpmStep					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0052						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0053						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0054						;[INF] 2, 4
	br	$?L0055						;[INF] 2, 3
??bb01_Nozzle_Move:
; line   160
?L0052:
; line   161
$DGL	0,10
	mov	!_T_NZSpeed,#03H	; 3 			;[INF] 4, 1
; line   162
$DGL	0,11
	cmp	!_C_NzRpmCounter,#0AH	; 10 			;[INF] 4, 1
	bnc	$?L0058						;[INF] 2, 4
??bb02_Nozzle_Move:
; line   163
$DGL	0,12
	inc	!_C_NzRpmCounter				;[INF] 3, 2
??eb02_Nozzle_Move:
; line   164
$DGL	0,13
	br	$?L0051						;[INF] 2, 3
?L0058:
??bb03_Nozzle_Move:
; line   165
$DGL	0,14
	clrb	!_C_NzRpmCounter				;[INF] 3, 1
; line   166
$DGL	0,15
	oneb	!_M_NzRpmStep					;[INF] 3, 1
??eb03_Nozzle_Move:
; line   167
; line   169
$DGL	0,18
	br	$?L0051						;[INF] 2, 3
; line   170
?L0053:
; line   171
$DGL	0,20
	mov	!_T_NZSpeed,#03H	; 3 			;[INF] 4, 1
; line   172
$DGL	0,21
	cmp	!_C_NzRpmCounter,#0AH	; 10 			;[INF] 4, 1
	bnc	$?L0060						;[INF] 2, 4
??bb04_Nozzle_Move:
; line   173
$DGL	0,22
	inc	!_C_NzRpmCounter				;[INF] 3, 2
??eb04_Nozzle_Move:
; line   174
$DGL	0,23
	br	$?L0051						;[INF] 2, 3
?L0060:
??bb05_Nozzle_Move:
; line   175
$DGL	0,24
	clrb	!_C_NzRpmCounter				;[INF] 3, 1
; line   176
$DGL	0,25
	mov	!_M_NzRpmStep,#02H	; 2 			;[INF] 4, 1
??eb05_Nozzle_Move:
; line   177
; line   178
$DGL	0,27
	br	$?L0051						;[INF] 2, 3
; line   179
?L0054:
; line   180
$DGL	0,29
	mov	a,l						;[INF] 1, 1
	mov	!_T_NZSpeed,a					;[INF] 3, 1
; line   181
$DGL	0,30
	br	$?L0051						;[INF] 2, 3
; line   182
?L0055:
; line   183
$DGL	0,32
	mov	a,l						;[INF] 1, 1
	mov	!_T_NZSpeed,a					;[INF] 3, 1
; line   184
??eb01_Nozzle_Move:
; line   185
?L0051:
; line   188
$DGL	0,37
	movw	ax,!_C_NZMove					;[INF] 3, 1
	cmpw	ax,!_C_NZPosition				;[INF] 3, 1
	bnc	$?L0062						;[INF] 2, 4
??bb06_Nozzle_Move:
; line   189
$DGL	0,38
	incw	!_C_NZMove					;[INF] 3, 2
; line   190
$DGL	0,39
	oneb	!_f_NzBackLashOper				;[INF] 3, 1
; line   191
$DGL	0,40
	oneb	!_M_NozzleBusy					;[INF] 3, 1
??eb06_Nozzle_Move:
; line   192
$DGL	0,41
	br	$!?L0068					;[INF] 3, 3
?L0062:
	movw	ax,!_C_NZPosition				;[INF] 3, 1
	cmpw	ax,!_C_NZMove					;[INF] 3, 1
	bnc	$?L0064						;[INF] 2, 4
??bb07_Nozzle_Move:
; line   193
$DGL	0,42
	decw	!_C_NZMove					;[INF] 3, 2
; line   194
$DGL	0,43
	mov	!_f_NzBackLashOper,#02H	; 2 			;[INF] 4, 1
; line   195
$DGL	0,44
	oneb	!_M_NozzleBusy					;[INF] 3, 1
??eb07_Nozzle_Move:
; line   196
$DGL	0,45
	br	$!?L0068					;[INF] 3, 3
?L0064:
	movw	ax,!_C_NZPosition				;[INF] 3, 1
	cmpw	ax,!_C_NZMove					;[INF] 3, 1
	skz							;[INF] 2, 1
	br	$!?L0068					;[INF] 3, 3
??bb08_Nozzle_Move:
; line   197
$DGL	0,46
	mov	a,!_M_NZBrakeStep				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0069						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0070						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0071						;[INF] 2, 4
	br	$?L0072						;[INF] 2, 3
??bb09_Nozzle_Move:
; line   198
?L0069:
; line   199
$DGL	0,48
	cmp0	!_M_NozzleBusy					;[INF] 3, 1
	bz	$?L0075						;[INF] 2, 4
??bb0A_Nozzle_Move:
; line   200
$DGL	0,49
	cmp	!_f_NzBackLashOper,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0077						;[INF] 2, 4
??bb0B_Nozzle_Move:
; line   201
$DGL	0,50
	cmp	!_C_NzBackLash,#0AH	; 10 			;[INF] 4, 1
	bnc	$?L0079						;[INF] 2, 4
??bb0C_Nozzle_Move:
; line   202
$DGL	0,51
	inc	!_C_NzBackLash					;[INF] 3, 2
??eb0C_Nozzle_Move:
; line   203
$DGL	0,52
	br	$?L0076						;[INF] 2, 3
?L0079:
??bb0D_Nozzle_Move:
; line   204
$DGL	0,53
	oneb	!_M_NZBrakeStep					;[INF] 3, 1
??eb0D_Nozzle_Move:
; line   205
??eb0B_Nozzle_Move:
; line   206
$DGL	0,55
	br	$?L0068						;[INF] 2, 3
?L0077:
	cmp	!_f_NzBackLashOper,#02H	; 2 			;[INF] 4, 1
	bnz	$?L0068						;[INF] 2, 4
??bb0E_Nozzle_Move:
; line   207
$DGL	0,56
	cmp0	!_C_NzBackLash					;[INF] 3, 1
	bz	$?L0083						;[INF] 2, 4
??bb0F_Nozzle_Move:
; line   208
$DGL	0,57
	dec	!_C_NzBackLash					;[INF] 3, 2
??eb0F_Nozzle_Move:
; line   209
$DGL	0,58
	br	$?L0068						;[INF] 2, 3
?L0083:
??bb10_Nozzle_Move:
; line   210
$DGL	0,59
	oneb	!_M_NZBrakeStep					;[INF] 3, 1
??eb10_Nozzle_Move:
; line   211
??eb0E_Nozzle_Move:
; line   212
??eb0A_Nozzle_Move:
; line   213
$DGL	0,62
	br	$?L0068						;[INF] 2, 3
?L0075:
??bb11_Nozzle_Move:
; line   214
$DGL	0,63
	clrb	!_M_NZBrakeStep					;[INF] 3, 1
??eb11_Nozzle_Move:
; line   215
?L0076:
; line   216
$DGL	0,65
	br	$?L0068						;[INF] 2, 3
; line   217
?L0070:
; line   218
$DGL	0,67
	cmp0	!_M_NozzleBusy					;[INF] 3, 1
	bz	$?L0088						;[INF] 2, 4
??bb12_Nozzle_Move:
; line   219
$DGL	0,68
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.0,$?L0087					;[INF] 3, 5
??bb13_Nozzle_Move:
; line   220
$DGL	0,69
	mov	!_T_NZBrake,#0AH	; 10 			;[INF] 4, 1
??eb13_Nozzle_Move:
; line   221
$DGL	0,70
	br	$?L0088						;[INF] 2, 3
?L0087:
??bb14_Nozzle_Move:
; line   222
$DGL	0,71
	mov	!_T_NZBrake,#05H	; 5 			;[INF] 4, 1
??eb14_Nozzle_Move:
; line   223
?L0088:
??eb12_Nozzle_Move:
; line   224
; line   225
$DGL	0,74
	mov	!_M_NZBrakeStep,#02H	; 2 			;[INF] 4, 1
; line   226
$DGL	0,75
	br	$?L0068						;[INF] 2, 3
; line   227
?L0071:
; line   228
$DGL	0,77
	cmp0	!_M_NozzleBusy					;[INF] 3, 1
	bz	$?L0089						;[INF] 2, 4
??bb15_Nozzle_Move:
; line   229
$DGL	0,78
	cmp0	!_T_NZBrake					;[INF] 3, 1
	bnz	$?L0068						;[INF] 2, 4
??bb16_Nozzle_Move:
; line   230
$DGL	0,79
	clrb	!_M_NzRpmStep					;[INF] 3, 1
; line   231
$DGL	0,80
	clrb	!_M_NZBrakeStep					;[INF] 3, 1
; line   232
$DGL	0,81
	and	P7,#0F0H	; 240 				;[INF] 3, 2
; line   233
$DGL	0,82
	clrb	!_f_NzBackLashOper				;[INF] 3, 1
; line   234
$DGL	0,83
	clrb	!_M_NozzleBusy					;[INF] 3, 1
??eb16_Nozzle_Move:
; line   235
??eb15_Nozzle_Move:
; line   236
$DGL	0,85
	br	$?L0068						;[INF] 2, 3
?L0089:
??bb17_Nozzle_Move:
; line   237
$DGL	0,86
	clrb	!_M_FVBrakeStep					;[INF] 3, 1
??eb17_Nozzle_Move:
; line   238
; line   239
$DGL	0,88
	br	$?L0068						;[INF] 2, 3
; line   240
?L0072:
; line   241
$DGL	0,90
	clrb	!_M_FVBrakeStep					;[INF] 3, 1
; line   242
??eb09_Nozzle_Move:
; line   243
?L0068:
??eb08_Nozzle_Move:
; line   244
??bb18_Nozzle_Move:
??eb18_Nozzle_Move:
; line   247
$DGL	0,96
	cmp0	!_f_NzBackLashOper				;[INF] 3, 1
	bz	$?L0093						;[INF] 2, 4
??bb19_Nozzle_Move:
; line   248
$DGL	0,97
	mov	a,P7						;[INF] 2, 1
	and	a,#0F0H	; 240 					;[INF] 2, 1
	mov	c,a						;[INF] 1, 1
	mov	a,#03H	; 3 					;[INF] 2, 1
	and	a,!_C_NZMove					;[INF] 3, 1
	mov	b,a						;[INF] 1, 1
	mov	a,_NZPhaseDB[b]					;[INF] 3, 1
	and	a,#0FH	; 15 					;[INF] 2, 1
	or	a,c						;[INF] 2, 1
	mov	P7,a						;[INF] 2, 1
??eb19_Nozzle_Move:
; line   250
?L0093:
; line   251
$DGL	0,100
	cmp0	!_M_NozzleBusy					;[INF] 3, 1
	sknz							;[INF] 2, 1
; line   252
??bb1A_Nozzle_Move:
; line   253
$DGL	0,102
	mov	h,#01H	; 1 					;[INF] 2, 1
??eb1A_Nozzle_Move:
; line   254
?L0095:
; line   255
$DGL	0,104
	mov	a,h						;[INF] 1, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
; line   256
?L0048:
; line   256
$DGL	0,105
??ef_Nozzle_Move:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Nozzle_Move:
; line   266
_NZMoveFun:
$DGL	1,293
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_NZMoveFun:
; line   268
$DGL	0,3
	mov	a,l						;[INF] 1, 1
	dec	a						;[INF] 1, 1
	bnz	$?L0099						;[INF] 2, 4
??bb00_NZMoveFun:
; line   269
$DGL	0,4
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.2,$?L0101					;[INF] 3, 5
??bb01_NZMoveFun:
; line   270
$DGL	0,5
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxRearNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_RearMLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0105						;[INF] 2, 4
??bb02_NZMoveFun:
; line   271
$DGL	0,6
	set1	!_OperFlag.2					;[INF] 4, 2
??eb02_NZMoveFun:
; line   272
??eb01_NZMoveFun:
; line   273
$DGL	0,8
	br	$?L0105						;[INF] 2, 3
?L0101:
??bb03_NZMoveFun:
; line   274
$DGL	0,9
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxRearNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_RearMLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb04_NZMoveFun:
; line   275
$DGL	0,10
	clr1	!_OperFlag.2					;[INF] 4, 2
??eb04_NZMoveFun:
; line   276
?L0105:
??eb03_NZMoveFun:
; line   277
??eb00_NZMoveFun:
; line   278
$DGL	0,13
	br	$!?L0129					;[INF] 3, 3
?L0099:
	mov	a,l						;[INF] 1, 1
	cmp	a,#05H	; 5 					;[INF] 2, 1
	bnz	$?L0107						;[INF] 2, 4
??bb05_NZMoveFun:
; line   279
$DGL	0,14
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.2,$?L0109					;[INF] 3, 5
??bb06_NZMoveFun:
; line   280
$DGL	0,15
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxKidsNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_RearMLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0113						;[INF] 2, 4
??bb07_NZMoveFun:
; line   281
$DGL	0,16
	set1	!_OperFlag.2					;[INF] 4, 2
??eb07_NZMoveFun:
; line   282
??eb06_NZMoveFun:
; line   283
$DGL	0,18
	br	$?L0113						;[INF] 2, 3
?L0109:
??bb08_NZMoveFun:
; line   284
$DGL	0,19
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxKidsNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_RearMLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb09_NZMoveFun:
; line   285
$DGL	0,20
	clr1	!_OperFlag.2					;[INF] 4, 2
??eb09_NZMoveFun:
; line   286
?L0113:
??eb08_NZMoveFun:
; line   287
??eb05_NZMoveFun:
; line   288
$DGL	0,23
	br	$!?L0129					;[INF] 3, 3
?L0107:
	mov	a,l						;[INF] 1, 1
	cmp	a,#03H	; 3 					;[INF] 2, 1
	bnz	$?L0115						;[INF] 2, 4
??bb0A_NZMoveFun:
; line   289
$DGL	0,24
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.2,$?L0117					;[INF] 3, 5
??bb0B_NZMoveFun:
; line   290
$DGL	0,25
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxFrontNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_FrontMLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0121						;[INF] 2, 4
??bb0C_NZMoveFun:
; line   291
$DGL	0,26
	set1	!_OperFlag.2					;[INF] 4, 2
??eb0C_NZMoveFun:
; line   292
??eb0B_NZMoveFun:
; line   293
$DGL	0,28
	br	$?L0129						;[INF] 2, 3
?L0117:
??bb0D_NZMoveFun:
; line   294
$DGL	0,29
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxFrontNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_FrontMLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0129						;[INF] 2, 4
??bb0E_NZMoveFun:
; line   295
$DGL	0,30
	clr1	!_OperFlag.2					;[INF] 4, 2
??eb0E_NZMoveFun:
; line   296
?L0121:
??eb0D_NZMoveFun:
; line   297
??eb0A_NZMoveFun:
; line   298
$DGL	0,33
	br	$?L0129						;[INF] 2, 3
?L0115:
	mov	a,l						;[INF] 1, 1
	cmp	a,#02H	; 2 					;[INF] 2, 1
	bnz	$?L0129						;[INF] 2, 4
??bb0F_NZMoveFun:
; line   299
$DGL	0,34
	mov	a,!_OperFlag					;[INF] 3, 1
	bt	a.2,$?L0125					;[INF] 3, 5
??bb10_NZMoveFun:
; line   300
$DGL	0,35
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxWideRearNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_WidRearMLocation[bc]			;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	bnz	$?L0129						;[INF] 2, 4
??bb11_NZMoveFun:
; line   301
$DGL	0,36
	set1	!_OperFlag.2					;[INF] 4, 2
??eb11_NZMoveFun:
; line   302
??eb10_NZMoveFun:
; line   303
$DGL	0,38
	br	$?L0129						;[INF] 2, 3
?L0125:
??bb12_NZMoveFun:
; line   304
$DGL	0,39
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxWideRearNzVal				;[INF] 3, 1
	shl	a,1						;[INF] 2, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_WidRearMLocation[bc]			;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb13_NZMoveFun:
; line   305
$DGL	0,40
	clr1	!_OperFlag.2					;[INF] 4, 2
??eb13_NZMoveFun:
; line   306
?L0129:
??eb12_NZMoveFun:
; line   307
??eb0F_NZMoveFun:
; line   308
??bb14_NZMoveFun:
??eb14_NZMoveFun:
; line   310
; line   311
$DGL	0,46
??ef_NZMoveFun:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_NZMoveFun:
; line   320
_Auto_NozzleControl:
$DGL	1,384
??bf_Auto_NozzleControl:
; line   322
$DGL	0,3
	mov	a,!_OperFlag					;[INF] 3, 1
	bf	a.0,$?L0133					;[INF] 3, 5
??bb00_Auto_NozzleControl:
; line   323
$DGL	0,4
	mov	x,!_M_AutoOperMode				;[INF] 3, 1
	clrb	a						;[INF] 1, 1
	call	!!_NZMoveFun					;[INF] 4, 3
??eb00_Auto_NozzleControl:
; line   324
$DGL	0,5
	ret							;[INF] 1, 6
?L0133:
??bb01_Auto_NozzleControl:
; line   325
$DGL	0,6
	cmp	!_M_AutoOperMode,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0135						;[INF] 2, 4
??bb02_Auto_NozzleControl:
; line   326
$DGL	0,7
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxRearNzVal				;[INF] 3, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_RearLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
??eb02_Auto_NozzleControl:
; line   327
$DGL	0,8
	ret							;[INF] 1, 6
?L0135:
	cmp	!_M_AutoOperMode,#03H	; 3 			;[INF] 4, 1
	bnz	$?L0137						;[INF] 2, 4
??bb03_Auto_NozzleControl:
; line   328
$DGL	0,9
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	mov	a,!_D_RxFrontNzVal				;[INF] 3, 1
	inc	a						;[INF] 1, 1
	clrb	x						;[INF] 1, 1
	shrw	ax,7						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,_FrontLocation[bc]				;[INF] 3, 1
	call	!!_Nozzle_Set					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
??eb03_Auto_NozzleControl:
; line   329
?L0137:
??bb04_Auto_NozzleControl:
??eb04_Auto_NozzleControl:
??eb01_Auto_NozzleControl:
; line   330
; line   331
$DGL	0,12
??ef_Auto_NozzleControl:
	ret							;[INF] 1, 6
??ee_Auto_NozzleControl:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\05_nozzle.c
;
; $FUNC Nozzle_Init(27)
;	void=(void)
;	CODE SIZE= 31 bytes, CLOCK_SIZE= 31 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Nozzle_Reset(53)
;	bc=(void)
;	CODE SIZE= 214 bytes, CLOCK_SIZE= 168 clocks, STACK_SIZE= 8 bytes
;
; $CALL Nozzle_Set(62)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(67)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(83)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(96)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $FUNC Nozzle_Set(125)
;	bc=(unsigned int cnt:ax, unsigned char speed:[sp+4])
;	CODE SIZE= 59 bytes, CLOCK_SIZE= 46 clocks, STACK_SIZE= 10 bytes
;
; $CALL Nozzle_Move(131)
;	bc=(int:ax)
;
; $CALL Nozzle_Move(135)
;	bc=(int:ax)
;
; $FUNC Nozzle_Move(152)
;	bc=(unsigned char speed:x)
;	CODE SIZE= 306 bytes, CLOCK_SIZE= 242 clocks, STACK_SIZE= 2 bytes
;
; $FUNC NZMoveFun(266)
;	void=(unsigned char type:x)
;	CODE SIZE= 283 bytes, CLOCK_SIZE= 233 clocks, STACK_SIZE= 8 bytes
;
; $CALL Nozzle_Set(270)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(274)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(280)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(284)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(290)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(294)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(300)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(304)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $FUNC Auto_NozzleControl(320)
;	void=(void)
;	CODE SIZE= 67 bytes, CLOCK_SIZE= 65 clocks, STACK_SIZE= 6 bytes
;
; $CALL NZMoveFun(323)
;	void=(int:ax)
;
; $CALL Nozzle_Set(326)
;	bc=(unsigned int:ax, int:[sp+4])
;
; $CALL Nozzle_Set(328)
;	bc=(unsigned int:ax, int:[sp+4])

; Target chip : R5F100LE
; Device file : V1.14 
