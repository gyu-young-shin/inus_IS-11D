; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:29

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\01_Initial.c -oDefaultBuild -_msgoff 
;             -qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSour
;             ce\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\01_Initial.c
; Asm-file  : DefaultBuild\01_Initial.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		010DH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 01_Initial.c
$DGS	MOD_NAM, 01_Initial,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	STR_STR, .4fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 02H,		03EH
$DGS	MEB_STR, _b0,		00H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _b1,		01H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	END_STR, .eos,		02H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 038H,		02H
$DGS	STR_STR, .5fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 02H,		04AH
$DGS	BIT_FLD, _n1,		00H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	BIT_FLD, _n2,		04H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	BIT_FLD, _n3,		08H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	BIT_FLD, _n4,		0CH,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		04H
$DGS	END_STR, .eos,		02H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 03EH,		02H
$DGS	STR_STR, .6fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 02H,		06EH
$DGS	BIT_FLD, _b0,		00H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b1,		01H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b2,		02H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b3,		03H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b4,		04H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b5,		05H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b6,		06H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b7,		07H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b8,		08H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b9,		09H,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b10,		0AH,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b11,		0BH,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b12,		0CH,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b13,		0DH,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b14,		0EH,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	BIT_FLD, _b15,		0FH,	0FFFFH,	0EH,	012H,	01H,	00H
$DGS	AUX_BIT, 00H,		01H
$DGS	END_STR, .eos,		02H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 04AH,		02H
$DGS	UNI_TAG, .3fake,	00H,	0FFFEH,	09H,	0CH,	01H,	00H
$DGS	AUX_TAG, 02H,		079H
$DGS	MEB_UNI, _word,		00H,	0FFFFH,	0EH,	0BH,	00H,	00H
$DGS	MEB_UNI, _byte,		00H,	0FFFFH,	08H,	0BH,	01H,	00H
$DGS	AUX_STR, 038H,		00H,	02H,	00H,	00H,	00H,	00H,	00H
$DGS	MEB_UNI, _nibble,	00H,	0FFFFH,	08H,	0BH,	01H,	00H
$DGS	AUX_STR, 03EH,		00H,	02H,	00H,	00H,	00H,	00H,	00H
$DGS	MEB_UNI, _Bit,		00H,	0FFFFH,	08H,	0BH,	01H,	00H
$DGS	AUX_STR, 04AH,		00H,	02H,	00H,	00H,	00H,	00H,	00H
$DGS	END_STR, .eos,		02H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 06EH,		02H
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
$DGS	GLV_SYM, _Reset_Init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0AFH,	01H,	00H
$DGS	BEG_FUN, ??bf_Reset_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01BH,		02H,	0A9H
$DGS	REG_VAR, _i,		0103H,	0FFFFH,	010EH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Reset_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	00H
$DGS	END_BLK, ??eb00_Reset_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	END_FUN, ??ef_Reset_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 05FH
$DGS	GLV_SYM, _Set_PortMode,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0B5H,	01H,	00H
$DGS	BEG_FUN, ??bf_Set_PortMode,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 082H,		00H,	0B5H
$DGS	END_FUN, ??ef_Set_PortMode,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 023H
$DGS	GLV_SYM, _Initial_Port,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0BBH,	01H,	00H
$DGS	BEG_FUN, ??bf_Initial_Port,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0ADH,		00H,	0BBH
$DGS	END_FUN, ??ef_Initial_Port,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	GLV_SYM, _Hardwait_Set,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0C1H,	01H,	00H
$DGS	BEG_FUN, ??bf_Hardwait_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0C3H,		00H,	0C1H
$DGS	END_FUN, ??ef_Hardwait_Set,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	GLV_SYM, _Function_Init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0C7H,	01H,	00H
$DGS	BEG_FUN, ??bf_Function_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0D1H,		00H,	0C7H
$DGS	END_FUN, ??ef_Function_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	GLV_SYM, _HardWaitLoop,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	010DH,	01H,	00H
$DGS	BEG_FUN, ??bf_HardWaitLoop,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0E8H,		00H,	0CBH
$DGS	BEG_BLK, ??bb00_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 08H,		00H,	0CDH
$DGS	BEG_BLK, ??bb01_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	0CFH
$DGS	BEG_BLK, ??bb02_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0CH,		00H,	0D5H
$DGS	END_BLK, ??eb02_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	END_BLK, ??eb01_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 013H
$DGS	BEG_BLK, ??bb03_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 019H,		00H,	0D9H
$DGS	END_BLK, ??eb03_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01BH
$DGS	BEG_BLK, ??bb04_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	0DDH
$DGS	END_BLK, ??eb04_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01DH
$DGS	BEG_BLK, ??bb05_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01EH,		00H,	0E1H
$DGS	END_BLK, ??eb05_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 020H
$DGS	BEG_BLK, ??bb06_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 023H,		00H,	0E3H
$DGS	BEG_BLK, ??bb07_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 025H,		00H,	0E9H
$DGS	END_BLK, ??eb07_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 028H
$DGS	END_BLK, ??eb06_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 029H
$DGS	BEG_BLK, ??bb08_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02DH,		00H,	0EDH
$DGS	END_BLK, ??eb08_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02FH
$DGS	BEG_BLK, ??bb09_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 032H,		00H,	0F1H
$DGS	END_BLK, ??eb09_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 034H
$DGS	BEG_BLK, ??bb0A_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 036H,		00H,	0F5H
$DGS	END_BLK, ??eb0A_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 038H
$DGS	BEG_BLK, ??bb0B_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03AH,		00H,	0F9H
$DGS	END_BLK, ??eb0B_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 03DH
$DGS	BEG_BLK, ??bb0C_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03FH,		00H,	0FBH
$DGS	BEG_BLK, ??bb0D_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 041H,		00H,	0103H
$DGS	END_BLK, ??eb0D_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 041H
$DGS	END_BLK, ??eb0C_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 042H
$DGS	END_BLK, ??eb00_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 045H
$DGS	BEG_BLK, ??bb0E_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 047H,		00H,	0107H
$DGS	END_BLK, ??eb0E_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04DH
$DGS	BEG_BLK, ??bb0F_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04DH,		00H,	00H
$DGS	END_BLK, ??eb0F_HardWaitLoop,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04FH
$DGS	END_FUN, ??ef_HardWaitLoop,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 054H
$DGS	GLV_SYM, _T_HardWait,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_InitBuzzerTimer,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_InitFlag,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _Timer_Init,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _ToneGen_Init,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _AD_Init,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _DigitalIOInit,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _InterruptInit,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _OperationInit,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _WaterInit,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _FlowValve_Init,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _Nozzle_Init,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _DryInit,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _RfInit,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _Eeprom_Init,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _SeatLowTempBPTimer,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_NozzleCheck,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _ISDS_RFFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _T_Manual_PairingEnable,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _Timer,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _Load_Temperature,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _ToneGen,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _SeatControl,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _RFControl,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _DI_SeatLevel,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _T_Kids_Timer,	U,	U,	0EH,	02H,	00H,	00H
$DGS	GLV_SYM, _WtOutputoper,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _ToneStep,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _Dry_Reset,	U,	U,	0CH,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _Nozzle_Reset,	U,	U,	0CH,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _FlowValve_Reset,	U,	U,	0CH,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _M_WtOutputMode,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_LedFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 06EH,		00H,	02H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _F_WtNotChecking,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_WtNotCheckStatus,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_FactoryFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H

	EXTRN	_M_Program
	EXTRN	_Timer_Init
	EXTRN	_ToneGen_Init
	EXTRN	_AD_Init
	EXTRN	_DigitalIOInit
	EXTRN	_InterruptInit
	EXTRN	_OperationInit
	EXTRN	_WaterInit
	EXTRN	_FlowValve_Init
	EXTRN	_Nozzle_Init
	EXTRN	_DryInit
	EXTRN	_RfInit
	EXTRN	_Eeprom_Init
	EXTRN	_SeatLowTempBPTimer
	EXTRN	_F_NozzleCheck
	EXTRN	_ISDS_RFFlag
	EXTRN	_T_Manual_PairingEnable
	EXTRN	_Timer
	EXTRN	_Load_Temperature
	EXTRN	_ToneGen
	EXTRN	_SeatControl
	EXTRN	_RFControl
	EXTRN	_DI_SeatLevel
	EXTRN	_T_Kids_Timer
	EXTRN	_WtOutputoper
	EXTRN	_ToneStep
	EXTRN	_Dry_Reset
	EXTRN	_Nozzle_Reset
	EXTRN	_FlowValve_Reset
	EXTRN	_M_WtOutputMode
	EXTRN	_F_LedFlag
	EXTRN	_F_WtNotChecking
	EXTRN	_F_WtNotCheckStatus
	EXTRN	_F_FactoryFlag
	PUBLIC	_T_HardWait
	PUBLIC	_T_InitBuzzerTimer
	PUBLIC	_F_InitFlag
	PUBLIC	_Reset_Init
	PUBLIC	_Set_PortMode
	PUBLIC	_Initial_Port
	PUBLIC	_Hardwait_Set
	PUBLIC	_Function_Init
	PUBLIC	_HardWaitLoop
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
_T_HardWait:	DS	(1)
_T_InitBuzzerTimer:	DS	(1)
_F_InitFlag:	DS	(1)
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

@@CODEL	CSEG
_Reset_Init:
$DGL	1,164
	push	hl						;[INF] 1, 1
??bf_Reset_Init:
; line    32
$DGL	0,6
	mov	CMC,#03H	; 3 				;[INF] 3, 1
; line    36
$DGL	0,10
	mov	OSTS,#05H	; 5 				;[INF] 3, 1
; line    37
$DGL	0,11
	clr1	CSC.7						;[INF] 3, 2
; line    39
$DGL	0,13
	clrw	ax						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
?L0003:
	movw	ax,hl						;[INF] 1, 1
	cmpw	ax,#07D0H	; 2000 				;[INF] 3, 1
	bnc	$?L0004						;[INF] 2, 4
??bb00_Reset_Init:
; line    40
$DGL	0,14
	nop							;[INF] 1, 1
??eb00_Reset_Init:
; line    41
$DGL	0,15
	incw	hl						;[INF] 1, 1
	br	$?L0003						;[INF] 2, 3
?L0004:
; line    43
$DGL	0,17
	clr1	CKC.4						;[INF] 3, 2
; line    44
$DGL	0,18
	set1	CSC.6						;[INF] 3, 2
; line    45
$DGL	0,19
	mov	!OSMC,#090H	; 144 				;[INF] 4, 1
; line    46
$DGL	0,20
	clr1	CKC.6						;[INF] 3, 2
; line    47
$DGL	0,21
	clr1	CSC.0						;[INF] 3, 2
; line    49
$DGL	0,23
	clrb	!PER0						;[INF] 3, 1
; line    56
$DGL	0,30
	clrb	!PIOR						;[INF] 3, 1
; line    58
$DGL	0,32
	call	!!_Set_PortMode					;[INF] 4, 3
; line    59
$DGL	0,33
	call	!!_Initial_Port					;[INF] 4, 3
; line    67
$DGL	0,41
	clrb	!IF0L						;[INF] 3, 1
; line    68
$DGL	0,42
	clrb	!IF0H						;[INF] 3, 1
; line    69
$DGL	0,43
	clrb	!IF1L						;[INF] 3, 1
; line    70
$DGL	0,44
	clrb	!IF1H						;[INF] 3, 1
; line    71
$DGL	0,45
	clrb	!IF2L						;[INF] 3, 1
; line    72
$DGL	0,46
	clrb	!IF2H						;[INF] 3, 1
; line    74
$DGL	0,48
	mov	MK0L,#0FFH	; 255 				;[INF] 3, 1
; line    75
$DGL	0,49
	mov	MK0H,#0FFH	; 255 				;[INF] 3, 1
; line    76
$DGL	0,50
	mov	MK1L,#0FFH	; 255 				;[INF] 3, 1
; line    77
$DGL	0,51
	mov	MK1H,#0FFH	; 255 				;[INF] 3, 1
; line    78
$DGL	0,52
	mov	MK2L,#0FFH	; 255 				;[INF] 3, 1
; line    79
$DGL	0,53
	mov	MK2H,#0FFH	; 255 				;[INF] 3, 1
; line    81
$DGL	0,55
	mov	PR00L,#0FFH	; 255 				;[INF] 3, 1
; line    82
$DGL	0,56
	mov	PR10L,#0FFH	; 255 				;[INF] 3, 1
; line    83
$DGL	0,57
	mov	PR00H,#0FFH	; 255 				;[INF] 3, 1
; line    84
$DGL	0,58
	mov	PR10H,#0FFH	; 255 				;[INF] 3, 1
; line    85
$DGL	0,59
	mov	PR01L,#0FFH	; 255 				;[INF] 3, 1
; line    86
$DGL	0,60
	mov	PR11L,#0FFH	; 255 				;[INF] 3, 1
; line    87
$DGL	0,61
	mov	PR01H,#0FFH	; 255 				;[INF] 3, 1
; line    88
$DGL	0,62
	mov	PR11H,#0FFH	; 255 				;[INF] 3, 1
; line    89
$DGL	0,63
	mov	PR02L,#0FFH	; 255 				;[INF] 3, 1
; line    90
$DGL	0,64
	mov	PR12L,#0FFH	; 255 				;[INF] 3, 1
; line    91
$DGL	0,65
	mov	PR02H,#0FFH	; 255 				;[INF] 3, 1
; line    92
$DGL	0,66
	mov	PR12H,#0FFH	; 255 				;[INF] 3, 1
; line    97
$DGL	0,71
	set1	!PER0.0						;[INF] 4, 2
; line    98
$DGL	0,72
	set1	!PER0.2						;[INF] 4, 2
; line    99
$DGL	0,73
	set1	!PER0.3						;[INF] 4, 2
; line   100
$DGL	0,74
	set1	!PER0.5						;[INF] 4, 2
; line   102
$DGL	0,76
	movw	ax,#05H	; 5 					;[INF] 3, 1
	movw	!TPS0,ax					;[INF] 3, 1
; line   104
$DGL	0,78
	mov	x,#044H	; 68 					;[INF] 2, 1
	movw	!SPS0,ax					;[INF] 3, 1
; line   107
$DGL	0,81
	movw	!SPS1,ax					;[INF] 3, 1
; line   109
$DGL	0,83
	movw	ax,#0AFFH	; 2815 				;[INF] 3, 1
	movw	!TT0,ax						;[INF] 3, 1
; line   114
$DGL	0,88
	mov	WDTE,#0ACH	; 172 				;[INF] 3, 1
; line   119
$DGL	0,93
	clrb	!IAWCTL						;[INF] 3, 1
; line   120
$DGL	0,94
	set1	!RPECTL.7					;[INF] 4, 2
; line   121
$DGL	0,95
??ef_Reset_Init:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Reset_Init:
; line   130
_Set_PortMode:
$DGL	1,175
??bf_Set_PortMode:
; line   134
$DGL	0,5
	mov	PM0,#09CH	; 156 				;[INF] 3, 1
; line   135
$DGL	0,6
	clrb	!PU0						;[INF] 3, 1
; line   136
$DGL	0,7
	clrb	!PMC0						;[INF] 3, 1
; line   138
$DGL	0,9
	mov	PM1,#042H	; 66 				;[INF] 3, 1
; line   139
$DGL	0,10
	mov	!PU1,#0C0H	; 192 				;[INF] 4, 1
; line   141
$DGL	0,12
	mov	PM2,#0FH	; 15 				;[INF] 3, 1
; line   143
$DGL	0,14
	mov	PM3,#0FDH	; 253 				;[INF] 3, 1
; line   146
$DGL	0,17
	mov	PM4,#0F1H	; 241 				;[INF] 3, 1
; line   148
$DGL	0,19
	mov	PM5,#0C0H	; 192 				;[INF] 3, 1
; line   150
$DGL	0,21
	mov	PM6,#0F0H	; 240 				;[INF] 3, 1
; line   152
$DGL	0,23
	clrb	!PM7						;[INF] 3, 1
; line   153
$DGL	0,24
	clrb	!PU7						;[INF] 3, 1
; line   156
$DGL	0,27
	mov	PM12,#0FEH	; 254 				;[INF] 3, 1
; line   157
$DGL	0,28
	clrb	!PMC12						;[INF] 3, 1
; line   161
$DGL	0,32
	mov	PM14,#03CH	; 60 				;[INF] 3, 1
; line   162
$DGL	0,33
	clrb	!PMC14						;[INF] 3, 1
; line   163
$DGL	0,34
	clrb	!PU14						;[INF] 3, 1
; line   164
$DGL	0,35
??ef_Set_PortMode:
	ret							;[INF] 1, 6
??ee_Set_PortMode:
; line   173
_Initial_Port:
$DGL	1,181
??bf_Initial_Port:
; line   175
$DGL	0,3
	clrb	P0						;[INF] 2, 1
; line   176
$DGL	0,4
	mov	P1,#08H	; 8 					;[INF] 3, 1
; line   177
$DGL	0,5
	clrb	P2						;[INF] 2, 1
; line   178
$DGL	0,6
	clrb	P3						;[INF] 2, 1
; line   179
$DGL	0,7
	clrb	P4						;[INF] 2, 1
; line   180
$DGL	0,8
	mov	P5,#020H	; 32 				;[INF] 3, 1
; line   181
$DGL	0,9
	mov	P6,#07H	; 7 					;[INF] 3, 1
; line   182
$DGL	0,10
	clrb	P7						;[INF] 2, 1
; line   183
$DGL	0,11
	clrb	P12						;[INF] 2, 1
; line   184
$DGL	0,12
	mov	P13,#080H	; 128 				;[INF] 3, 1
; line   185
$DGL	0,13
	clrb	P14						;[INF] 2, 1
; line   186
$DGL	0,14
??ef_Initial_Port:
	ret							;[INF] 1, 6
??ee_Initial_Port:
; line   195
_Hardwait_Set:
$DGL	1,187
??bf_Hardwait_Set:
; line   197
$DGL	0,3
	clrb	!_M_Program					;[INF] 3, 1
; line   198
$DGL	0,4
	mov	!_T_HardWait,#03CH	; 60 			;[INF] 4, 1
; line   199
$DGL	0,5
	br	!!_Function_Init				;[INF] 4, 3
??ef_Hardwait_Set:
??ee_Hardwait_Set:
; line   209
_Function_Init:
$DGL	1,193
??bf_Function_Init:
; line   211
$DGL	0,3
	call	!!_Timer_Init					;[INF] 4, 3
; line   212
$DGL	0,4
	call	!!_ToneGen_Init					;[INF] 4, 3
; line   213
$DGL	0,5
	call	!!_AD_Init					;[INF] 4, 3
; line   214
$DGL	0,6
	call	!!_DigitalIOInit				;[INF] 4, 3
; line   215
$DGL	0,7
	call	!!_InterruptInit				;[INF] 4, 3
; line   216
$DGL	0,8
	call	!!_OperationInit				;[INF] 4, 3
; line   217
$DGL	0,9
	call	!!_WaterInit					;[INF] 4, 3
; line   218
$DGL	0,10
	call	!!_FlowValve_Init				;[INF] 4, 3
; line   219
$DGL	0,11
	call	!!_Nozzle_Init					;[INF] 4, 3
; line   220
$DGL	0,12
	call	!!_DryInit					;[INF] 4, 3
; line   221
$DGL	0,13
	call	!!_RfInit					;[INF] 4, 3
; line   222
$DGL	0,14
	br	!!_Eeprom_Init					;[INF] 4, 3
??ef_Function_Init:
??ee_Function_Init:
; line   232
_HardWaitLoop:
$DGL	1,199
??bf_HardWaitLoop:
; line   234
$DGL	0,3
	movw	ax,#02EE0H	; 12000 			;[INF] 3, 1
	movw	!_SeatLowTempBPTimer,ax				;[INF] 3, 1
; line   235
$DGL	0,4
	clrb	!_F_NozzleCheck					;[INF] 3, 1
; line   236
$DGL	0,5
	clrb	!_F_InitFlag					;[INF] 3, 1
; line   237
$DGL	0,6
	set1	!_ISDS_RFFlag.0					;[INF] 4, 2
; line   239
$DGL	0,8
?L0016:
	cmp0	!_T_HardWait					;[INF] 3, 1
	sknz							;[INF] 2, 1
	br	$!?L0017					;[INF] 3, 3
??bb00_HardWaitLoop:
; line   240
$DGL	0,9
	clr1	P5.5						;[INF] 3, 2
; line   241
$DGL	0,10
	cmp	!_T_HardWait,#03BH	; 59 			;[INF] 4, 1
	bnc	$?L0020						;[INF] 2, 4
??bb01_HardWaitLoop:
; line   243
$DGL	0,12
	cmp	!_T_HardWait,#03AH	; 58 			;[INF] 4, 1
	bc	$?L0020						;[INF] 2, 4
??bb02_HardWaitLoop:
; line   244
$DGL	0,13
	clr1	P1.5						;[INF] 3, 2
; line   245
$DGL	0,14
	mov	a,PM1						;[INF] 2, 1
	or	a,#052H	; 82 					;[INF] 2, 1
	mov	PM1,a						;[INF] 2, 1
; line   246
$DGL	0,15
	or	P1,#08H	; 8 					;[INF] 3, 2
; line   247
$DGL	0,16
	mov	!PU1,#0D8H	; 216 				;[INF] 4, 1
; line   248
$DGL	0,17
	mov	!_T_Manual_PairingEnable,#01EH	; 30 		;[INF] 4, 1
??eb02_HardWaitLoop:
; line   249
?L0020:
??eb01_HardWaitLoop:
; line   250
; line   251
$DGL	0,20
	call	!!_Timer					;[INF] 4, 3
; line   252
$DGL	0,21
	call	!!_Load_Temperature				;[INF] 4, 3
; line   253
$DGL	0,22
	call	!!_ToneGen					;[INF] 4, 3
; line   254
$DGL	0,23
	call	!!_SeatControl					;[INF] 4, 3
; line   255
$DGL	0,24
	call	!!_RFControl					;[INF] 4, 3
; line   256
$DGL	0,25
	mov	a,!_DI_SeatLevel				;[INF] 3, 1
	bf	a.0,$?L0022					;[INF] 3, 5
??bb03_HardWaitLoop:
; line   257
$DGL	0,26
	movw	ax,#01770H	; 6000 				;[INF] 3, 1
	movw	!_T_Kids_Timer,ax				;[INF] 3, 1
??eb03_HardWaitLoop:
; line   258
$DGL	0,27
	br	$?L0023						;[INF] 2, 3
?L0022:
??bb04_HardWaitLoop:
; line   259
$DGL	0,28
	clrw	ax						;[INF] 1, 1
	movw	!_T_Kids_Timer,ax				;[INF] 3, 1
??eb04_HardWaitLoop:
; line   260
?L0023:
; line   261
$DGL	0,30
	mov	a,!_F_NozzleCheck				;[INF] 3, 1
	bf	a.0,$?L0024					;[INF] 3, 5
	bf	a.1,$?L0024					;[INF] 3, 5
	bf	a.2,$?L0024					;[INF] 3, 5
??bb05_HardWaitLoop:
; line   262
$DGL	0,31
	call	!!_WtOutputoper					;[INF] 4, 3
??eb05_HardWaitLoop:
; line   263
?L0024:
; line   266
$DGL	0,35
	cmp0	!_T_InitBuzzerTimer				;[INF] 3, 1
	bnz	$?L0028						;[INF] 2, 4
??bb06_HardWaitLoop:
; line   267
$DGL	0,36
	mov	!_T_InitBuzzerTimer,#014H	; 20 		;[INF] 4, 1
; line   268
$DGL	0,37
	cmp	!_ToneStep,#0FEH	; 254 			;[INF] 4, 1
	sknz							;[INF] 2, 1
??bb07_HardWaitLoop:
; line   270
$DGL	0,39
	oneb	!_ToneStep					;[INF] 3, 1
??eb07_HardWaitLoop:
; line   271
?L0028:
??eb06_HardWaitLoop:
; line   272
; line   275
$DGL	0,44
	call	!!_Dry_Reset					;[INF] 4, 3
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
; line   276
??bb08_HardWaitLoop:
; line   277
$DGL	0,46
	set1	!_F_NozzleCheck.0				;[INF] 4, 2
??eb08_HardWaitLoop:
; line   278
?L0030:
; line   280
$DGL	0,49
	call	!!_Nozzle_Reset					;[INF] 4, 3
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
; line   281
??bb09_HardWaitLoop:
; line   282
$DGL	0,51
	set1	!_F_NozzleCheck.1				;[INF] 4, 2
??eb09_HardWaitLoop:
; line   283
?L0032:
; line   284
$DGL	0,53
	call	!!_FlowValve_Reset				;[INF] 4, 3
	dec	c						;[INF] 1, 1
	sknz							;[INF] 2, 1
; line   285
??bb0A_HardWaitLoop:
; line   286
$DGL	0,55
	set1	!_F_NozzleCheck.2				;[INF] 4, 2
??eb0A_HardWaitLoop:
; line   287
?L0034:
; line   289
$DGL	0,58
	mov	a,!_F_NozzleCheck				;[INF] 3, 1
	bt	a.4,$?L0036					;[INF] 3, 5
??bb0B_HardWaitLoop:
; line   290
$DGL	0,59
	set1	!_F_NozzleCheck.3				;[INF] 4, 2
; line   291
$DGL	0,60
	set1	!_F_NozzleCheck.4				;[INF] 4, 2
??eb0B_HardWaitLoop:
; line   292
?L0036:
; line   294
$DGL	0,63
	mov	a,!_F_NozzleCheck				;[INF] 3, 1
	bf	a.0,$?L0038					;[INF] 3, 5
	bf	a.1,$?L0038					;[INF] 3, 5
	bf	a.2,$?L0038					;[INF] 3, 5
	bf	a.3,$?L0038					;[INF] 3, 5
	cmp0	!_M_WtOutputMode				;[INF] 3, 1
	bnz	$?L0038						;[INF] 2, 4
??bb0C_HardWaitLoop:
; line   295
$DGL	0,64
	clrb	!_T_HardWait					;[INF] 3, 1
; line   296
$DGL	0,65
??bb0D_HardWaitLoop:
	mov	a,!_F_LedFlag					;[INF] 3, 1
	and	a,#0C0H	; 192 					;[INF] 2, 1
	mov	!_F_LedFlag,a					;[INF] 3, 1
??eb0D_HardWaitLoop:
??eb0C_HardWaitLoop:
; line   297
?L0038:
; line   299
$DGL	0,68
	mov	WDTE,#0ACH	; 172 				;[INF] 3, 1
??eb00_HardWaitLoop:
; line   300
$DGL	0,69
	br	$!?L0016					;[INF] 3, 3
?L0017:
; line   302
$DGL	0,71
	cmp0	!_T_HardWait					;[INF] 3, 1
	bnz	$?L0040						;[INF] 2, 4
	mov	a,!_F_NozzleCheck				;[INF] 3, 1
	and	a,#0FH	; 15 					;[INF] 2, 1
	cmp	a,#0FH	; 15 					;[INF] 2, 1
	bz	$?L0040						;[INF] 2, 4
??bb0E_HardWaitLoop:
; line   303
$DGL	0,72
	clr1	P0.6						;[INF] 3, 2
; line   304
$DGL	0,73
	oneb	!_F_WtNotChecking				;[INF] 3, 1
; line   305
$DGL	0,74
	oneb	!_F_WtNotCheckStatus				;[INF] 3, 1
; line   306
$DGL	0,75
	set1	!_F_FactoryFlag.0				;[INF] 4, 2
; line   307
$DGL	0,76
	mov	!_ToneStep,#06H	; 6 				;[INF] 4, 1
??eb0E_HardWaitLoop:
; line   308
$DGL	0,77
	br	$?L0041						;[INF] 2, 3
?L0040:
??bb0F_HardWaitLoop:
; line   309
$DGL	0,78
	mov	!_ToneStep,#03H	; 3 				;[INF] 4, 1
??eb0F_HardWaitLoop:
; line   310
?L0041:
; line   312
$DGL	0,81
	clrb	!_F_NozzleCheck					;[INF] 3, 1
; line   313
$DGL	0,82
	clrb	!_F_InitFlag					;[INF] 3, 1
; line   314
$DGL	0,83
	set1	!_F_InitFlag.2					;[INF] 4, 2
; line   315
$DGL	0,84
??ef_HardWaitLoop:
	ret							;[INF] 1, 6
??ee_HardWaitLoop:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\01_Initial.c
;
; $FUNC Reset_Init(27)
;	void=(void)
;	CODE SIZE= 172 bytes, CLOCK_SIZE= 85 clocks, STACK_SIZE= 6 bytes
;
; $CALL Set_PortMode(58)
;	void=(void)
;
; $CALL Initial_Port(59)
;	void=(void)
;
; $FUNC Set_PortMode(130)
;	void=(void)
;	CODE SIZE= 53 bytes, CLOCK_SIZE= 23 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Initial_Port(173)
;	void=(void)
;	CODE SIZE= 27 bytes, CLOCK_SIZE= 17 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Hardwait_Set(195)
;	void=(void)
;	CODE SIZE= 11 bytes, CLOCK_SIZE= 5 clocks, STACK_SIZE= 0 bytes
;
; $CALL Function_Init(199)
;	void=(void)
;
; $FUNC Function_Init(209)
;	void=(void)
;	CODE SIZE= 48 bytes, CLOCK_SIZE= 36 clocks, STACK_SIZE= 4 bytes
;
; $CALL Timer_Init(211)
;	void=(void)
;
; $CALL ToneGen_Init(212)
;	void=(void)
;
; $CALL AD_Init(213)
;	void=(void)
;
; $CALL DigitalIOInit(214)
;	void=(void)
;
; $CALL InterruptInit(215)
;	void=(void)
;
; $CALL OperationInit(216)
;	void=(void)
;
; $CALL WaterInit(217)
;	void=(void)
;
; $CALL FlowValve_Init(218)
;	void=(void)
;
; $CALL Nozzle_Init(219)
;	void=(void)
;
; $CALL DryInit(220)
;	void=(void)
;
; $CALL RfInit(221)
;	void=(void)
;
; $CALL Eeprom_Init(222)
;	void=(void)
;
; $FUNC HardWaitLoop(232)
;	void=(void)
;	CODE SIZE= 263 bytes, CLOCK_SIZE= 186 clocks, STACK_SIZE= 4 bytes
;
; $CALL Timer(251)
;	void=(void)
;
; $CALL Load_Temperature(252)
;	void=(void)
;
; $CALL ToneGen(253)
;	void=(void)
;
; $CALL SeatControl(254)
;	void=(void)
;
; $CALL RFControl(255)
;	void=(void)
;
; $CALL WtOutputoper(262)
;	void=(void)
;
; $CALL Dry_Reset(275)
;	bc=(void)
;
; $CALL Nozzle_Reset(280)
;	bc=(void)
;
; $CALL FlowValve_Reset(284)
;	bc=(void)

; Target chip : R5F100LE
; Device file : V1.14 
