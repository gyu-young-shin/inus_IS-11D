; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:33

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\C0_error.c -oDefaultBuild -_msgoff -q
;             x2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSource
;             \smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\C0_error.c
; Asm-file  : DefaultBuild\C0_error.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		0DBH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, C0_error.c
$DGS	MOD_NAM, C0_error,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	GLV_SYM, _Error_Control,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	062H,	01H,	00H
$DGS	BEG_FUN, ??bf_Error_Control,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01BH,		02H,	04CH
$DGS	REG_VAR, _i,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	REG_VAR, _data,		07H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	STR_STR, .32fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 04H,		04AH
$DGS	MEB_STR, _exe,		00H,	0FFFFH,	0CH,	08H,	01H,	09H
$DGS	AUX_STR, 00H,		00H,	04H,	00H,	00H,	00H,	00H,	02H
$DGS	END_STR, .eos,		04H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 044H,		04H
$DGS	STA_SYM, _DT_ErrorOper,	?L0003,	U,	05008H,	03H,	01H,	03H
$DGS	AUX_STR, 044H,		00H,	02CH,	0BH,	00H,	00H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 016H,		00H,	04EH
$DGS	BEG_BLK, ??bb01_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 018H,		00H,	050H
$DGS	BEG_BLK, ??bb02_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01AH,		00H,	052H
$DGS	BEG_BLK, ??bb03_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	05AH
$DGS	END_BLK, ??eb03_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01EH
$DGS	END_BLK, ??eb02_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01FH
$DGS	END_BLK, ??eb01_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 021H
$DGS	BEG_BLK, ??bb04_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 023H,		00H,	00H
$DGS	END_BLK, ??eb04_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 029H
$DGS	END_BLK, ??eb00_Error_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02AH
$DGS	END_FUN, ??ef_Error_Control,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 02CH
$DGS	GLV_SYM, _SC_error10,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	06DH,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error10,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 04FH,		02H,	067H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error10,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error10,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error10,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error20,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	078H,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error20,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 05FH,		02H,	072H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error20,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error20,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error20,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error21,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	083H,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error21,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 06FH,		02H,	07DH
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error21,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error21,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error21,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error22,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	08EH,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error22,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 07FH,		02H,	088H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error22,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error22,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error22,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error30,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	099H,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error30,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 08FH,		02H,	093H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error30,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error30,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error30,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error31,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0A4H,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error31,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 09FH,		02H,	09EH
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error31,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error31,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error31,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error32,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0AFH,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error32,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0AFH,		02H,	0A9H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error32,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error32,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error32,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 09H
$DGS	GLV_SYM, _SC_error40,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0BAH,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error40,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0C0H,		02H,	0B4H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error40,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error40,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error40,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error41,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0C5H,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error41,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0D0H,		02H,	0BFH
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error41,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error41,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error41,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error42,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0D0H,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error42,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0E0H,		02H,	0CAH
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error42,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error42,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error42,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _SC_error60,	U,	U,	0CH,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0DBH,	01H,	00H
$DGS	BEG_FUN, ??bf_SC_error60,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0F0H,		02H,	0D5H
$DGS	REG_VAR, _ret,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SC_error60,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_SC_error60,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	END_FUN, ??ef_SC_error60,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	GLV_SYM, _D_ErrorCode,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _Error_Led_Clear_Cnt,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_ErrBuzzer,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_ErrLedDisplay,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_WtNotCheckStatus,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_WtNotChecking,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_error_Time,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _Temp_Out_err,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_ErrBlkCnt,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _Led_Blk,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _Error_Code_LED_BlinkCnt,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _F_ZeroCrossErr,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_AdcAve,	U,	U,	0EH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	06H,	03H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _D_T_TempSensor,	U,	U,	0EH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	06H,	03H,	00H,	00H,	00H,	00H

	EXTRN	_C_ErrBlkCnt
	EXTRN	_Led_Blk
	EXTRN	_Error_Code_LED_BlinkCnt
	EXTRN	_F_ZeroCrossErr
	EXTRN	_D_AdcAve
	EXTRN	_D_T_TempSensor
	PUBLIC	_D_ErrorCode
	PUBLIC	_Error_Led_Clear_Cnt
	PUBLIC	_T_ErrBuzzer
	PUBLIC	_T_ErrLedDisplay
	PUBLIC	_F_WtNotCheckStatus
	PUBLIC	_F_WtNotChecking
	PUBLIC	_T_error_Time
	PUBLIC	_Temp_Out_err
	PUBLIC	_Error_Control
	PUBLIC	_SC_error10
	PUBLIC	_SC_error20
	PUBLIC	_SC_error21
	PUBLIC	_SC_error22
	PUBLIC	_SC_error30
	PUBLIC	_SC_error31
	PUBLIC	_SC_error32
	PUBLIC	_SC_error40
	PUBLIC	_SC_error41
	PUBLIC	_SC_error42
	PUBLIC	_SC_error60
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
?L0003:	DG	_SC_error10
	DG	_SC_error20
	DG	_SC_error22
	DG	_SC_error21
	DG	_SC_error30
	DG	_SC_error32
	DG	_SC_error31
	DG	_SC_error40
	DG	_SC_error42
	DG	_SC_error41
	DG	_SC_error60

@@R_INIT	CSEG	UNIT64KP

@@INIT	DSEG	BASEP

@@DATA	DSEG	BASEP
_D_ErrorCode:	DS	(1)
_Error_Led_Clear_Cnt:	DS	(1)
_T_ErrBuzzer:	DS	(1)
	DS	(1)
_T_ErrLedDisplay:	DS	(2)
_F_WtNotCheckStatus:	DS	(1)
_F_WtNotChecking:	DS	(1)
_T_error_Time:	DS	(1)
_Temp_Out_err:	DS	(1)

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
_Error_Control:
$DGL	1,62
	push	hl						;[INF] 1, 1
??bf_Error_Control:
; line    28
$DGL	0,2
	mov	h,#00H	; 0 					;[INF] 2, 1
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
; line    48
$DGL	0,22
	mov	l,#00H	; 0 					;[INF] 2, 1
?L0004:
	mov	a,l						;[INF] 1, 1
	cmp	a,#0BH	; 11 					;[INF] 2, 1
	bnc	$?L0005						;[INF] 2, 4
??bb00_Error_Control:
; line    49
$DGL	0,23
	clrb	x						;[INF] 1, 1
	shrw	ax,6						;[INF] 2, 1
	addw	ax,#mirlw (?L0003)	; DT_ErrorOper 		;[INF] 3, 1
	movw	de,ax						;[INF] 1, 1
	mov	a,[de+2]					;[INF] 2, 1
	mov	CS,a						;[INF] 2, 1
	movw	ax,[de]						;[INF] 1, 1
	call	ax						;[INF] 2, 3
	mov	a,c						;[INF] 1, 1
; line    50
$DGL	0,24
	cmp0	a						;[INF] 1, 1
	bz	$?L0007						;[INF] 2, 4
??bb01_Error_Control:
; line    51
$DGL	0,25
	mov	!_D_ErrorCode,a					;[INF] 3, 1
; line    52
$DGL	0,26
	cmp	!_D_ErrorCode,#031H	; 49 			;[INF] 4, 1
	bnz	$?L0005						;[INF] 2, 4
??bb02_Error_Control:
; line    53
$DGL	0,27
	cmp0	!_Temp_Out_err					;[INF] 3, 1
	bz	$?L0005						;[INF] 2, 4
??bb03_Error_Control:
; line    54
$DGL	0,28
	mov	!_T_error_Time,#014H	; 20 			;[INF] 4, 1
; line    55
$DGL	0,29
	clrb	!_Temp_Out_err					;[INF] 3, 1
??eb03_Error_Control:
; line    56
??eb02_Error_Control:
; line    57
; line    58
$DGL	0,32
	br	$?L0005						;[INF] 2, 3
??eb01_Error_Control:
; line    59
?L0007:
; line    61
$DGL	0,35
	mov	a,l						;[INF] 1, 1
	cmp	a,#0AH	; 10 					;[INF] 2, 1
	bnz	$?L0013						;[INF] 2, 4
??bb04_Error_Control:
; line    62
$DGL	0,36
	clrb	!_D_ErrorCode					;[INF] 3, 1
; line    63
$DGL	0,37
	clrb	!_C_ErrBlkCnt					;[INF] 3, 1
; line    64
$DGL	0,38
	clrw	ax						;[INF] 1, 1
	movw	!_T_ErrLedDisplay,ax				;[INF] 3, 1
; line    65
$DGL	0,39
	clrb	!_Led_Blk					;[INF] 3, 1
; line    66
$DGL	0,40
	oneb	!_Temp_Out_err					;[INF] 3, 1
??eb04_Error_Control:
; line    67
?L0013:
??eb00_Error_Control:
; line    68
$DGL	0,42
	inc	l						;[INF] 1, 1
	br	$?L0004						;[INF] 2, 3
?L0005:
; line    69
$DGL	0,43
	call	!!_Error_Code_LED_BlinkCnt			;[INF] 4, 3
; line    70
$DGL	0,44
??ef_Error_Control:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Error_Control:
; line    79
_SC_error10:
$DGL	1,98
	push	hl						;[INF] 1, 1
??bf_SC_error10:
; line    80
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line    82
$DGL	0,4
	cmp0	!_F_ZeroCrossErr				;[INF] 3, 1
	skz							;[INF] 2, 1
??bb00_SC_error10:
; line    83
$DGL	0,5
	mov	l,#010H	; 16 					;[INF] 2, 1
??eb00_SC_error10:
; line    84
?L0017:
; line    85
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line    86
; line    86
$DGL	0,8
??ef_SC_error10:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error10:
; line    95
_SC_error20:
$DGL	1,109
	push	hl						;[INF] 1, 1
??bf_SC_error20:
; line    96
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line    98
$DGL	0,4
	movw	ax,!_D_AdcAve					;[INF] 3, 1
	cmpw	ax,#03E8H	; 1000 				;[INF] 3, 1
	skc							;[INF] 2, 1
??bb00_SC_error20:
; line    99
$DGL	0,5
	mov	l,#020H	; 32 					;[INF] 2, 1
??eb00_SC_error20:
; line   100
?L0021:
; line   101
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   102
; line   102
$DGL	0,8
??ef_SC_error20:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error20:
; line   111
_SC_error21:
$DGL	1,120
	push	hl						;[INF] 1, 1
??bf_SC_error21:
; line   112
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   114
$DGL	0,4
	movw	ax,!_D_T_TempSensor				;[INF] 3, 1
	cmpw	ax,#01C2H	; 450 				;[INF] 3, 1
	bc	$?L0025						;[INF] 2, 4
	movw	ax,!_D_T_TempSensor				;[INF] 3, 1
	cmpw	ax,#0258H	; 600 				;[INF] 3, 1
	sknc							;[INF] 2, 1
??bb00_SC_error21:
; line   115
$DGL	0,5
	mov	l,#021H	; 33 					;[INF] 2, 1
??eb00_SC_error21:
; line   116
?L0025:
; line   117
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   118
; line   118
$DGL	0,8
??ef_SC_error21:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error21:
; line   127
_SC_error22:
$DGL	1,131
	push	hl						;[INF] 1, 1
??bf_SC_error22:
; line   128
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   130
$DGL	0,4
	movw	ax,!_D_AdcAve					;[INF] 3, 1
	cmpw	ax,#033H	; 51 				;[INF] 3, 1
	sknc							;[INF] 2, 1
??bb00_SC_error22:
; line   131
$DGL	0,5
	mov	l,#022H	; 34 					;[INF] 2, 1
??eb00_SC_error22:
; line   132
?L0029:
; line   133
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   134
; line   134
$DGL	0,8
??ef_SC_error22:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error22:
; line   143
_SC_error30:
$DGL	1,142
	push	hl						;[INF] 1, 1
??bf_SC_error30:
; line   144
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   146
$DGL	0,4
	movw	ax,!_D_AdcAve+4					;[INF] 3, 1
	cmpw	ax,#03E8H	; 1000 				;[INF] 3, 1
	skc							;[INF] 2, 1
??bb00_SC_error30:
; line   147
$DGL	0,5
	mov	l,#030H	; 48 					;[INF] 2, 1
??eb00_SC_error30:
; line   148
?L0033:
; line   149
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   150
; line   150
$DGL	0,8
??ef_SC_error30:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error30:
; line   159
_SC_error31:
$DGL	1,153
	push	hl						;[INF] 1, 1
??bf_SC_error31:
; line   160
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   162
$DGL	0,4
	movw	ax,!_D_T_TempSensor+2				;[INF] 3, 1
	cmpw	ax,#01C2H	; 450 				;[INF] 3, 1
	bc	$?L0037						;[INF] 2, 4
	movw	ax,!_D_T_TempSensor+2				;[INF] 3, 1
	cmpw	ax,#0258H	; 600 				;[INF] 3, 1
	sknc							;[INF] 2, 1
??bb00_SC_error31:
; line   163
$DGL	0,5
	mov	l,#031H	; 49 					;[INF] 2, 1
??eb00_SC_error31:
; line   164
?L0037:
; line   165
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   166
; line   166
$DGL	0,8
??ef_SC_error31:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error31:
; line   175
_SC_error32:
$DGL	1,164
	push	hl						;[INF] 1, 1
??bf_SC_error32:
; line   176
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   178
$DGL	0,4
	movw	ax,!_D_AdcAve+4					;[INF] 3, 1
	cmpw	ax,#033H	; 51 				;[INF] 3, 1
	sknc							;[INF] 2, 1
??bb00_SC_error32:
; line   179
$DGL	0,5
	mov	l,#032H	; 50 					;[INF] 2, 1
??eb00_SC_error32:
; line   180
?L0041:
; line   182
$DGL	0,8
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   183
; line   183
$DGL	0,9
??ef_SC_error32:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error32:
; line   192
_SC_error40:
$DGL	1,175
	push	hl						;[INF] 1, 1
??bf_SC_error40:
; line   193
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   195
$DGL	0,4
	movw	ax,!_D_AdcAve+2					;[INF] 3, 1
	cmpw	ax,#03E8H	; 1000 				;[INF] 3, 1
	skc							;[INF] 2, 1
??bb00_SC_error40:
; line   196
$DGL	0,5
	mov	l,#040H	; 64 					;[INF] 2, 1
??eb00_SC_error40:
; line   197
?L0045:
; line   198
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   199
; line   199
$DGL	0,8
??ef_SC_error40:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error40:
; line   208
_SC_error41:
$DGL	1,186
	push	hl						;[INF] 1, 1
??bf_SC_error41:
; line   209
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   211
$DGL	0,4
	movw	ax,!_D_T_TempSensor+4				;[INF] 3, 1
	cmpw	ax,#01C2H	; 450 				;[INF] 3, 1
	bc	$?L0049						;[INF] 2, 4
	movw	ax,!_D_T_TempSensor+4				;[INF] 3, 1
	cmpw	ax,#0258H	; 600 				;[INF] 3, 1
	sknc							;[INF] 2, 1
??bb00_SC_error41:
; line   212
$DGL	0,5
	mov	l,#041H	; 65 					;[INF] 2, 1
??eb00_SC_error41:
; line   213
?L0049:
; line   214
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   215
; line   215
$DGL	0,8
??ef_SC_error41:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error41:
; line   224
_SC_error42:
$DGL	1,197
	push	hl						;[INF] 1, 1
??bf_SC_error42:
; line   225
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   227
$DGL	0,4
	movw	ax,!_D_AdcAve+2					;[INF] 3, 1
	cmpw	ax,#033H	; 51 				;[INF] 3, 1
	sknc							;[INF] 2, 1
??bb00_SC_error42:
; line   228
$DGL	0,5
	mov	l,#042H	; 66 					;[INF] 2, 1
??eb00_SC_error42:
; line   229
?L0053:
; line   230
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   231
; line   231
$DGL	0,8
??ef_SC_error42:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error42:
; line   240
_SC_error60:
$DGL	1,208
	push	hl						;[INF] 1, 1
??bf_SC_error60:
; line   241
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   243
$DGL	0,4
	cmp	!_F_WtNotChecking,#01H	; 1 			;[INF] 4, 1
	sknz							;[INF] 2, 1
??bb00_SC_error60:
; line   244
$DGL	0,5
	mov	l,#060H	; 96 					;[INF] 2, 1
??eb00_SC_error60:
; line   245
?L0057:
; line   246
$DGL	0,7
	movw	ax,hl						;[INF] 1, 1
	clrb	a						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
; line   247
; line   247
$DGL	0,8
??ef_SC_error60:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SC_error60:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\C0_error.c
;
; $FUNC Error_Control(27)
;	void=(void)
;	CODE SIZE= 81 bytes, CLOCK_SIZE= 67 clocks, STACK_SIZE= 6 bytes
;
; $CALL (49)
;	bc=(void)
;
; $CALL Error_Code_LED_BlinkCnt(69)
;	void=(void)
;
; $FUNC SC_error10(79)
;	bc=(void)
;	CODE SIZE= 15 bytes, CLOCK_SIZE= 15 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error20(95)
;	bc=(void)
;	CODE SIZE= 18 bytes, CLOCK_SIZE= 16 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error21(111)
;	bc=(void)
;	CODE SIZE= 26 bytes, CLOCK_SIZE= 22 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error22(127)
;	bc=(void)
;	CODE SIZE= 18 bytes, CLOCK_SIZE= 16 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error30(143)
;	bc=(void)
;	CODE SIZE= 18 bytes, CLOCK_SIZE= 16 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error31(159)
;	bc=(void)
;	CODE SIZE= 26 bytes, CLOCK_SIZE= 22 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error32(175)
;	bc=(void)
;	CODE SIZE= 18 bytes, CLOCK_SIZE= 16 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error40(192)
;	bc=(void)
;	CODE SIZE= 18 bytes, CLOCK_SIZE= 16 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error41(208)
;	bc=(void)
;	CODE SIZE= 26 bytes, CLOCK_SIZE= 22 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error42(224)
;	bc=(void)
;	CODE SIZE= 18 bytes, CLOCK_SIZE= 16 clocks, STACK_SIZE= 2 bytes
;
; $FUNC SC_error60(240)
;	bc=(void)
;	CODE SIZE= 16 bytes, CLOCK_SIZE= 15 clocks, STACK_SIZE= 2 bytes

; Target chip : R5F100LE
; Device file : V1.14 
