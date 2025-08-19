; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:33

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\90_drycontrol.c -oDefaultBuild -_msgo
;             ff -qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iS
;             ource\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\90_drycontrol.c
; Asm-file  : DefaultBuild\90_drycontrol.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		0FDH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 90_drycontrol.c
$DGS	MOD_NAM, 90_drycontrol,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	GLV_SYM, _DryInit,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	06DH,	01H,	00H
$DGS	BEG_FUN, ??bf_DryInit,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01AH,		00H,	067H
$DGS	BEG_BLK, ??bb00_DryInit,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	00H
$DGS	END_BLK, ??eb00_DryInit,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_FUN, ??ef_DryInit,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	GLV_SYM, _Dry_Reset,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	080H,	01H,	00H
$DGS	BEG_FUN, ??bf_Dry_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 035H,		02H,	072H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Dry_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	074H
$DGS	BEG_BLK, ??bb01_Dry_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	078H
$DGS	END_BLK, ??eb01_Dry_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb02_Dry_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 010H,		00H,	00H
$DGS	END_BLK, ??eb02_Dry_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 014H
$DGS	END_BLK, ??eb00_Dry_Reset,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01CH
$DGS	END_FUN, ??ef_Dry_Reset,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 01EH
$DGS	GLV_SYM, _DryArm_Set,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	08CH,	01H,	00H
$DGS	BEG_FUN, ??bf_DryArm_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 05BH,		04H,	086H
$DGS	FUN_ARG, _cnt,		02H,	0FFFFH,	0EH,	09H,	00H,	00H
$DGS	AUT_VAR, _ret,		01H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	BEG_BLK, ??bb00_DryArm_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	00H
$DGS	END_BLK, ??eb00_DryArm_Set,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	END_FUN, ??ef_DryArm_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	GLV_SYM, _DryArm_Move,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0E4H,	01H,	00H
$DGS	BEG_FUN, ??bf_DryArm_Move,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 06EH,		02H,	092H
$DGS	REG_PAR, _speed,	06H,	0FFFFH,	010CH,	011H,	00H,	00H
$DGS	REG_VAR, _ret,		07H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	096H
$DGS	END_BLK, ??eb00_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	BEG_BLK, ??bb01_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	098H
$DGS	BEG_BLK, ??bb02_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	09CH
$DGS	END_BLK, ??eb02_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb03_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	0A0H
$DGS	END_BLK, ??eb03_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	BEG_BLK, ??bb04_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 015H,		00H,	0A4H
$DGS	END_BLK, ??eb04_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 017H
$DGS	BEG_BLK, ??bb05_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 017H,		00H,	0AAH
$DGS	END_BLK, ??eb05_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01AH
$DGS	END_BLK, ??eb01_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 022H
$DGS	BEG_BLK, ??bb06_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 025H,		00H,	0AEH
$DGS	END_BLK, ??eb06_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 028H
$DGS	BEG_BLK, ??bb07_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 028H,		00H,	0B2H
$DGS	END_BLK, ??eb07_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02BH
$DGS	BEG_BLK, ??bb08_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02BH,		00H,	0B4H
$DGS	BEG_BLK, ??bb09_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02CH,		00H,	0B6H
$DGS	BEG_BLK, ??bb0A_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02EH,		00H,	0B8H
$DGS	BEG_BLK, ??bb0B_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02FH,		00H,	0BCH
$DGS	END_BLK, ??eb0B_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 031H
$DGS	BEG_BLK, ??bb0C_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 031H,		00H,	0C2H
$DGS	END_BLK, ??eb0C_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	END_BLK, ??eb0A_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 034H
$DGS	BEG_BLK, ??bb0D_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 034H,		00H,	0C4H
$DGS	BEG_BLK, ??bb0E_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 035H,		00H,	0C8H
$DGS	END_BLK, ??eb0E_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 037H
$DGS	BEG_BLK, ??bb0F_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 037H,		00H,	0CEH
$DGS	END_BLK, ??eb0F_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 039H
$DGS	END_BLK, ??eb0D_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03AH
$DGS	BEG_BLK, ??bb10_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03AH,		00H,	0D2H
$DGS	END_BLK, ??eb10_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03CH
$DGS	BEG_BLK, ??bb11_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 043H,		00H,	0DAH
$DGS	END_BLK, ??eb11_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 045H
$DGS	END_BLK, ??eb09_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 050H
$DGS	END_BLK, ??eb08_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 051H
$DGS	BEG_BLK, ??bb12_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 051H,		00H,	0DEH
$DGS	END_BLK, ??eb12_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 051H
$DGS	BEG_BLK, ??bb13_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 054H,		00H,	00H
$DGS	END_BLK, ??eb13_DryArm_Move,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 056H
$DGS	END_FUN, ??ef_DryArm_Move,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 058H
$DGS	GLV_SYM, _DryFan_Oper,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0EBH,	01H,	00H
$DGS	BEG_FUN, ??bf_DryFan_Oper,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0CEH,		02H,	0EBH
$DGS	REG_PAR, _speed,	06H,	0FFFFH,	010CH,	011H,	00H,	00H
$DGS	END_FUN, ??ef_DryFan_Oper,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	GLV_SYM, _DryHeaterControl,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0FDH,	01H,	00H
$DGS	BEG_FUN, ??bf_DryHeaterControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0DCH,		00H,	0EFH
$DGS	BEG_BLK, ??bb00_DryHeaterControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	0F1H
$DGS	BEG_BLK, ??bb01_DryHeaterControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 05H,		00H,	0F7H
$DGS	END_BLK, ??eb01_DryHeaterControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	END_BLK, ??eb00_DryHeaterControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	BEG_BLK, ??bb02_DryHeaterControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 010H,		00H,	00H
$DGS	END_BLK, ??eb02_DryHeaterControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	END_FUN, ??ef_DryHeaterControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 013H
$DGS	GLV_SYM, _M_DAResetStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DAPosition,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DAMove,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_DASpeed,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DryTracTotal,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DryTracOntime,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DryOn,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DryPwm10ms,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_DABrake,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_DABrakeStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_DaRpmStep,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DaRpmCounter,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_DaBackLash,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _f_DaBackLashOper,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_DryStopDelay,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_Dry_Operflag,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_HeaterOper,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _D_RxDryFanVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxDryTempVal,	U,	U,	0CH,	02H,	00H,	00H

	EXTRN	_M_Program
	EXTRN	_F_HeaterOper
	EXTRN	_D_RxDryFanVal
	EXTRN	_D_RxDryTempVal
	PUBLIC	_M_DAResetStep
	PUBLIC	_C_DAPosition
	PUBLIC	_C_DAMove
	PUBLIC	_T_DASpeed
	PUBLIC	_C_DryTracTotal
	PUBLIC	_C_DryTracOntime
	PUBLIC	_C_DryOn
	PUBLIC	_C_DryPwm10ms
	PUBLIC	_T_DABrake
	PUBLIC	_M_DABrakeStep
	PUBLIC	_M_DaRpmStep
	PUBLIC	_C_DaRpmCounter
	PUBLIC	_C_DaBackLash
	PUBLIC	_f_DaBackLashOper
	PUBLIC	_T_DryStopDelay
	PUBLIC	_F_Dry_Operflag
	PUBLIC	_DryInit
	PUBLIC	_Dry_Reset
	PUBLIC	_DryArm_Set
	PUBLIC	_DryArm_Move
	PUBLIC	_DryFan_Oper
	PUBLIC	_DryHeaterControl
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
_M_DAResetStep:	DS	(1)
	DS	(1)
_C_DAPosition:	DS	(2)
_C_DAMove:	DS	(2)
_T_DASpeed:	DS	(1)
_C_DryTracTotal:	DS	(1)
_C_DryTracOntime:	DS	(1)
_C_DryOn:	DS	(1)
_C_DryPwm10ms:	DS	(2)
_T_DABrake:	DS	(1)
_M_DABrakeStep:	DS	(1)
_M_DaRpmStep:	DS	(1)
_C_DaRpmCounter:	DS	(1)
_C_DaBackLash:	DS	(1)
_f_DaBackLashOper:	DS	(1)
_T_DryStopDelay:	DS	(1)
_F_Dry_Operflag:	DS	(1)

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
_DryInit:
$DGL	1,99
??bf_DryInit:
; line    28
$DGL	0,3
	mov	a,!_M_Program					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0004						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	bz	$?L0003						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	ret							;[INF] 1, 6
??bb00_DryInit:
; line    29
?L0004:
; line    30
$DGL	0,5
	clrb	!_M_DAResetStep					;[INF] 3, 1
; line    31
$DGL	0,6
	clr1	P5.4						;[INF] 3, 2
; line    32
$DGL	0,7
	clrw	ax						;[INF] 1, 1
	movw	!_C_DryPwm10ms,ax				;[INF] 3, 1
; line    33
$DGL	0,8
	movw	!_C_DAPosition,ax				;[INF] 3, 1
; line    34
$DGL	0,9
	movw	!_C_DAMove,ax					;[INF] 3, 1
; line    35
; line    36
; line    37
; line    38
; line    39
; line    40
; line    41
??eb00_DryInit:
; line    42
?L0003:
; line    43
$DGL	0,18
??ef_DryInit:
	ret							;[INF] 1, 6
??ee_DryInit:
; line    53
_Dry_Reset:
$DGL	1,109
	push	hl						;[INF] 1, 1
??bf_Dry_Reset:
; line    54
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line    56
$DGL	0,4
	mov	a,!_M_DAResetStep				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0013						;[INF] 2, 4
	sub	a,#010H	; 16 					;[INF] 2, 1
	bz	$?L0014						;[INF] 2, 4
	sub	a,#010H	; 16 					;[INF] 2, 1
	bz	$?L0015						;[INF] 2, 4
	sub	a,#0DEH	; 222 					;[INF] 2, 1
	bz	$?L0016						;[INF] 2, 4
	br	$?L0017						;[INF] 2, 3
??bb00_Dry_Reset:
; line    57
?L0013:
; line    58
$DGL	0,6
	movw	ax,#03E8H	; 1000 				;[INF] 3, 1
	movw	!_C_DAMove,ax					;[INF] 3, 1
; line    59
$DGL	0,7
	mov	!_M_DAResetStep,#010H	; 16 			;[INF] 4, 1
; line    60
$DGL	0,8
	br	$?L0012						;[INF] 2, 3
; line    61
?L0014:
; line    63
$DGL	0,11
	movw	ax,#079EH	; 1950 				;[INF] 3, 1
	call	!!_DryArm_Set					;[INF] 4, 3
	dec	c						;[INF] 1, 1
	bnz	$?L0012						;[INF] 2, 4
??bb01_Dry_Reset:
; line    64
$DGL	0,12
	mov	!_M_DAResetStep,#020H	; 32 			;[INF] 4, 1
??eb01_Dry_Reset:
; line    65
; line    66
$DGL	0,14
	br	$?L0012						;[INF] 2, 3
; line    67
?L0015:
; line    68
$DGL	0,16
	movw	ax,#03CAH	; 970 				;[INF] 3, 1
	call	!!_DryArm_Set					;[INF] 4, 3
	dec	c						;[INF] 1, 1
	bnz	$?L0012						;[INF] 2, 4
??bb02_Dry_Reset:
; line    69
$DGL	0,17
	movw	ax,#03E8H	; 1000 				;[INF] 3, 1
	movw	!_C_DAPosition,ax				;[INF] 3, 1
; line    70
$DGL	0,18
	movw	!_C_DAMove,ax					;[INF] 3, 1
; line    71
$DGL	0,19
	mov	!_M_DAResetStep,#0FEH	; 254 			;[INF] 4, 1
??eb02_Dry_Reset:
; line    72
; line    73
$DGL	0,21
	br	$?L0012						;[INF] 2, 3
; line    74
?L0016:
; line    75
$DGL	0,23
	mov	l,#01H	; 1 					;[INF] 2, 1
; line    76
$DGL	0,24
	br	$?L0012						;[INF] 2, 3
; line    77
?L0017:
; line    78
$DGL	0,26
	clrb	!_M_DAResetStep					;[INF] 3, 1
; line    79
??eb00_Dry_Reset:
; line    80
?L0012:
; line    81
$DGL	0,29
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line    82
; line    82
$DGL	0,30
??ef_Dry_Reset:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Dry_Reset:
; line    91
_DryArm_Set:
$DGL	1,128
	push	hl						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	hl,sp						;[INF] 3, 1
??bf_DryArm_Set:
; line    92
$DGL	0,2
	mov	[hl+1],#00H	; ret,0 			;[INF] 3, 1
; line    94
$DGL	0,4
	movw	ax,[hl+2]	; cnt 				;[INF] 2, 1
	movw	!_C_DAPosition,ax				;[INF] 3, 1
; line    96
$DGL	0,6
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	call	!!_DryArm_Move					;[INF] 4, 3
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
??bb00_DryArm_Set:
; line    97
$DGL	0,7
	mov	[hl+1],#01H	; ret,1 			;[INF] 3, 1
??eb00_DryArm_Set:
; line    98
?L0026:
; line   100
$DGL	0,10
	mov	a,[hl+1]	; ret 				;[INF] 2, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
; line   101
; line   101
$DGL	0,11
??ef_DryArm_Set:
	addw	sp,#04H						;[INF] 2, 1
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_DryArm_Set:
; line   110
_DryArm_Move:
$DGL	1,140
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_DryArm_Move:
; line   111
$DGL	0,2
	mov	h,#00H	; 0 					;[INF] 2, 1
; line   113
$DGL	0,4
	cmp0	!_T_DASpeed					;[INF] 3, 1
	bz	$?L0030						;[INF] 2, 4
??bb00_DryArm_Move:
; line   114
$DGL	0,5
	mov	a,h						;[INF] 1, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
	br	$!?L0029					;[INF] 3, 3
??eb00_DryArm_Move:
; line   115
?L0030:
; line   117
$DGL	0,8
	mov	a,!_M_DaRpmStep					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0033						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0034						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0035						;[INF] 2, 4
	br	$?L0036						;[INF] 2, 3
??bb01_DryArm_Move:
; line   118
?L0033:
; line   119
$DGL	0,10
	mov	!_T_DASpeed,#03H	; 3 			;[INF] 4, 1
; line   120
$DGL	0,11
	cmp	!_C_DaRpmCounter,#08H	; 8 			;[INF] 4, 1
	bnc	$?L0039						;[INF] 2, 4
??bb02_DryArm_Move:
; line   121
$DGL	0,12
	inc	!_C_DaRpmCounter				;[INF] 3, 2
??eb02_DryArm_Move:
; line   122
$DGL	0,13
	br	$?L0032						;[INF] 2, 3
?L0039:
??bb03_DryArm_Move:
; line   123
$DGL	0,14
	clrb	!_C_DaRpmCounter				;[INF] 3, 1
; line   124
$DGL	0,15
	oneb	!_M_DaRpmStep					;[INF] 3, 1
??eb03_DryArm_Move:
; line   125
; line   127
$DGL	0,18
	br	$?L0032						;[INF] 2, 3
; line   128
?L0034:
; line   129
$DGL	0,20
	mov	!_T_DASpeed,#03H	; 3 			;[INF] 4, 1
; line   130
$DGL	0,21
	cmp	!_C_DaRpmCounter,#08H	; 8 			;[INF] 4, 1
	bnc	$?L0041						;[INF] 2, 4
??bb04_DryArm_Move:
; line   131
$DGL	0,22
	inc	!_C_DaRpmCounter				;[INF] 3, 2
??eb04_DryArm_Move:
; line   132
$DGL	0,23
	br	$?L0032						;[INF] 2, 3
?L0041:
??bb05_DryArm_Move:
; line   133
$DGL	0,24
	clrb	!_C_DaRpmCounter				;[INF] 3, 1
; line   134
$DGL	0,25
	mov	!_M_DaRpmStep,#02H	; 2 			;[INF] 4, 1
??eb05_DryArm_Move:
; line   135
; line   136
$DGL	0,27
	br	$?L0032						;[INF] 2, 3
; line   137
?L0035:
; line   138
$DGL	0,29
	mov	a,l						;[INF] 1, 1
	mov	!_T_DASpeed,a					;[INF] 3, 1
; line   139
$DGL	0,30
	br	$?L0032						;[INF] 2, 3
; line   140
?L0036:
; line   141
$DGL	0,32
	mov	a,l						;[INF] 1, 1
	mov	!_T_DASpeed,a					;[INF] 3, 1
; line   142
??eb01_DryArm_Move:
; line   143
?L0032:
; line   144
$DGL	0,35
	mov	a,l						;[INF] 1, 1
	mov	!_T_DASpeed,a					;[INF] 3, 1
; line   146
$DGL	0,37
	movw	ax,!_C_DAMove					;[INF] 3, 1
	cmpw	ax,!_C_DAPosition				;[INF] 3, 1
	bnc	$?L0043						;[INF] 2, 4
??bb06_DryArm_Move:
; line   147
$DGL	0,38
	incw	!_C_DAMove					;[INF] 3, 2
; line   148
$DGL	0,39
	oneb	!_f_DaBackLashOper				;[INF] 3, 1
??eb06_DryArm_Move:
; line   149
$DGL	0,40
	br	$?L0054						;[INF] 2, 3
?L0043:
	movw	ax,!_C_DAPosition				;[INF] 3, 1
	cmpw	ax,!_C_DAMove					;[INF] 3, 1
	bnc	$?L0045						;[INF] 2, 4
??bb07_DryArm_Move:
; line   150
$DGL	0,41
	decw	!_C_DAMove					;[INF] 3, 2
; line   151
$DGL	0,42
	mov	!_f_DaBackLashOper,#02H	; 2 			;[INF] 4, 1
??eb07_DryArm_Move:
; line   152
$DGL	0,43
	br	$?L0054						;[INF] 2, 3
?L0045:
	movw	ax,!_C_DAPosition				;[INF] 3, 1
	cmpw	ax,!_C_DAMove					;[INF] 3, 1
	bnz	$?L0054						;[INF] 2, 4
??bb08_DryArm_Move:
; line   153
$DGL	0,44
	mov	a,!_M_DABrakeStep				;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0050						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0051						;[INF] 2, 4
	dec	a						;[INF] 1, 1
	bz	$?L0052						;[INF] 2, 4
	sub	a,#0FCH	; 252 					;[INF] 2, 1
	bz	$?L0053						;[INF] 2, 4
	br	$?L0054						;[INF] 2, 3
??bb09_DryArm_Move:
; line   154
?L0050:
; line   155
$DGL	0,46
	cmp	!_f_DaBackLashOper,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0057						;[INF] 2, 4
??bb0A_DryArm_Move:
; line   156
$DGL	0,47
	cmp	!_C_DaBackLash,#0FH	; 15 			;[INF] 4, 1
	bnc	$?L0059						;[INF] 2, 4
??bb0B_DryArm_Move:
; line   157
$DGL	0,48
	inc	!_C_DaBackLash					;[INF] 3, 2
??eb0B_DryArm_Move:
; line   158
$DGL	0,49
	br	$?L0054						;[INF] 2, 3
?L0059:
??bb0C_DryArm_Move:
; line   159
$DGL	0,50
	oneb	!_M_DABrakeStep					;[INF] 3, 1
??eb0C_DryArm_Move:
; line   160
??eb0A_DryArm_Move:
; line   161
$DGL	0,52
	br	$?L0054						;[INF] 2, 3
?L0057:
	cmp	!_f_DaBackLashOper,#02H	; 2 			;[INF] 4, 1
	bnz	$?L0061						;[INF] 2, 4
??bb0D_DryArm_Move:
; line   162
$DGL	0,53
	cmp0	!_C_DaBackLash					;[INF] 3, 1
	bz	$?L0063						;[INF] 2, 4
??bb0E_DryArm_Move:
; line   163
$DGL	0,54
	dec	!_C_DaBackLash					;[INF] 3, 2
??eb0E_DryArm_Move:
; line   164
$DGL	0,55
	br	$?L0054						;[INF] 2, 3
?L0063:
??bb0F_DryArm_Move:
; line   165
$DGL	0,56
	oneb	!_M_DABrakeStep					;[INF] 3, 1
??eb0F_DryArm_Move:
; line   166
??eb0D_DryArm_Move:
; line   167
$DGL	0,58
	br	$?L0054						;[INF] 2, 3
?L0061:
??bb10_DryArm_Move:
; line   168
$DGL	0,59
	oneb	!_M_DABrakeStep					;[INF] 3, 1
??eb10_DryArm_Move:
; line   169
; line   170
$DGL	0,61
	br	$?L0054						;[INF] 2, 3
; line   171
?L0051:
; line   172
$DGL	0,63
	mov	!_T_DABrake,#0AH	; 10 			;[INF] 4, 1
; line   173
$DGL	0,64
	mov	!_M_DABrakeStep,#02H	; 2 			;[INF] 4, 1
; line   174
$DGL	0,65
	br	$?L0054						;[INF] 2, 3
; line   175
?L0052:
; line   176
$DGL	0,67
	cmp0	!_T_DABrake					;[INF] 3, 1
	bnz	$?L0054						;[INF] 2, 4
??bb11_DryArm_Move:
; line   177
$DGL	0,68
	mov	!_M_DABrakeStep,#0FEH	; 254 			;[INF] 4, 1
??eb11_DryArm_Move:
; line   178
; line   179
$DGL	0,70
	br	$?L0054						;[INF] 2, 3
; line   180
?L0053:
; line   181
$DGL	0,72
	clrb	!_M_DaRpmStep					;[INF] 3, 1
; line   182
$DGL	0,73
	mov	h,#01H	; 1 					;[INF] 2, 1
; line   183
$DGL	0,74
	and	P5,#0F0H	; 240 				;[INF] 3, 2
; line   184
$DGL	0,75
	clrb	!_M_DABrakeStep					;[INF] 3, 1
; line   185
$DGL	0,76
	clrb	!_f_DaBackLashOper				;[INF] 3, 1
; line   186
; line   187
?L0054:
; line   188
??eb09_DryArm_Move:
; line   189
??eb08_DryArm_Move:
; line   190
??bb12_DryArm_Move:
??eb12_DryArm_Move:
; line   193
$DGL	0,84
	cmp0	!_f_DaBackLashOper				;[INF] 3, 1
	bz	$?L0067						;[INF] 2, 4
??bb13_DryArm_Move:
; line   194
$DGL	0,85
	mov	a,P5						;[INF] 2, 1
	and	a,#0F0H	; 240 					;[INF] 2, 1
	mov	c,a						;[INF] 1, 1
	mov	a,#03H	; 3 					;[INF] 2, 1
	and	a,!_C_DAMove					;[INF] 3, 1
	mov	b,a						;[INF] 1, 1
	mov	a,_DRYPhaseDB[b]				;[INF] 3, 1
	and	a,#0FH	; 15 					;[INF] 2, 1
	or	a,c						;[INF] 2, 1
	mov	P5,a						;[INF] 2, 1
??eb13_DryArm_Move:
; line   195
?L0067:
; line   196
$DGL	0,87
	mov	a,h						;[INF] 1, 1
	shrw	ax,8						;[INF] 2, 1
	movw	bc,ax						;[INF] 1, 1
; line   197
?L0029:
; line   197
$DGL	0,88
??ef_DryArm_Move:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_DryArm_Move:
; line   206
_DryFan_Oper:
$DGL	1,228
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_DryFan_Oper:
; line   208
$DGL	0,3
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_C_DryPwm10ms				;[INF] 3, 1
	bnz	$?L0071						;[INF] 2, 4
	mov	x,#064H	; 100 					;[INF] 2, 1
	movw	!_C_DryPwm10ms,ax				;[INF] 3, 1
	br	$?L0072						;[INF] 2, 3
?L0071:
	decw	!_C_DryPwm10ms					;[INF] 3, 2
?L0072:
; line   210
$DGL	0,5
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
	movw	ax,!_C_DryPwm10ms				;[INF] 3, 1
	cmpw	ax,bc						;[INF] 1, 1
	bnc	$?L0073						;[INF] 2, 4
	set1	P5.4						;[INF] 3, 2
	set1	CY						;[INF] 2, 1
	br	$?L0074						;[INF] 2, 3
?L0073:
	clr1	P5.4						;[INF] 3, 2
	clr1	CY						;[INF] 2, 1
?L0074:
; line   211
$DGL	0,6
??ef_DryFan_Oper:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_DryFan_Oper:
; line   220
_DryHeaterControl:
$DGL	1,235
??bf_DryHeaterControl:
; line   222
$DGL	0,3
	mov	a,!_F_HeaterOper				;[INF] 3, 1
	bf	a.2,$?L0077					;[INF] 3, 5
??bb00_DryHeaterControl:
; line   224
$DGL	0,5
	cmp0	!_D_RxDryFanVal					;[INF] 3, 1
	bnz	$?L0078						;[INF] 2, 4
??bb01_DryHeaterControl:
; line   225
$DGL	0,6
	mov	b,!_D_RxDryTempVal				;[INF] 3, 1
	mov	a,_DT_DYHeat_Turbo[b]				;[INF] 3, 1
	mov	!_C_DryTracOntime,a				;[INF] 3, 1
??eb01_DryHeaterControl:
; line   226
??eb00_DryHeaterControl:
; line   235
$DGL	0,16
	ret							;[INF] 1, 6
?L0077:
??bb02_DryHeaterControl:
; line   236
$DGL	0,17
	clrb	!_C_DryTracOntime				;[INF] 3, 1
??eb02_DryHeaterControl:
; line   237
?L0078:
; line   238
$DGL	0,19
??ef_DryHeaterControl:
	ret							;[INF] 1, 6
??ee_DryHeaterControl:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\90_drycontrol.c
;
; $FUNC DryInit(26)
;	void=(void)
;	CODE SIZE= 30 bytes, CLOCK_SIZE= 31 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Dry_Reset(53)
;	bc=(void)
;	CODE SIZE= 88 bytes, CLOCK_SIZE= 76 clocks, STACK_SIZE= 6 bytes
;
; $CALL DryArm_Set(63)
;	bc=(unsigned int:ax)
;
; $CALL DryArm_Set(68)
;	bc=(unsigned int:ax)
;
; $FUNC DryArm_Set(91)
;	bc=(unsigned int cnt:ax)
;	CODE SIZE= 35 bytes, CLOCK_SIZE= 26 clocks, STACK_SIZE= 10 bytes
;
; $CALL DryArm_Move(96)
;	bc=(int:ax)
;
; $FUNC DryArm_Move(110)
;	bc=(unsigned char speed:x)
;	CODE SIZE= 264 bytes, CLOCK_SIZE= 215 clocks, STACK_SIZE= 2 bytes
;
; $FUNC DryFan_Oper(206)
;	void=(unsigned char speed:x)
;	CODE SIZE= 41 bytes, CLOCK_SIZE= 40 clocks, STACK_SIZE= 2 bytes
;
; $FUNC DryHeaterControl(220)
;	void=(void)
;	CODE SIZE= 25 bytes, CLOCK_SIZE= 27 clocks, STACK_SIZE= 0 bytes

; Target chip : R5F100LE
; Device file : V1.14 
