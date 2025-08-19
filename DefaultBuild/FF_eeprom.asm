; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:33

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\FF_eeprom.c -oDefaultBuild -_msgoff -
;             qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -iSourc
;             e\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g2
; In-file   : Source\FF_eeprom.c
; Asm-file  : DefaultBuild\FF_eeprom.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		0100H,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, FF_eeprom.c
$DGS	MOD_NAM, FF_eeprom,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	GLV_SYM, _Eeprom_Init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	077H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01BH,		02H,	069H
$DGS	REG_VAR, _i,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	REG_VAR, _p,		07H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Eeprom_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	06BH
$DGS	BEG_BLK, ??bb01_Eeprom_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01EH,		00H,	06FH
$DGS	END_BLK, ??eb01_Eeprom_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 031H
$DGS	BEG_BLK, ??bb02_Eeprom_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 031H,		00H,	00H
$DGS	END_BLK, ??eb02_Eeprom_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 046H
$DGS	END_BLK, ??eb00_Eeprom_Init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 04AH
$DGS	END_FUN, ??ef_Eeprom_Init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 04BH
$DGS	GLV_SYM, _Eeprom_Control,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	081H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Control,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 06EH,		00H,	07BH
$DGS	BEG_BLK, ??bb00_Eeprom_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 03H,		00H,	00H
$DGS	END_BLK, ??eb00_Eeprom_Control,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0AH
$DGS	END_FUN, ??ef_Eeprom_Control,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0BH
$DGS	GLV_SYM, _Eeprom_Block1,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	087H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block1,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 084H,		00H,	087H
$DGS	END_FUN, ??ef_Eeprom_Block1,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	GLV_SYM, _Eeprom_Block2,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	09EH,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block2,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 098H,		06H,	090H
$DGS	AUT_VAR, _data,		05H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	AUT_VAR, _data1,	04H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	AUT_VAR, _data2,	03H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	AUT_VAR, _data3,	02H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	AUT_VAR, _data4,	01H,	0FFFFH,	0CH,	01H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Eeprom_Block2,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	092H
$DGS	BEG_BLK, ??bb01_Eeprom_Block2,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 012H,		00H,	096H
$DGS	END_BLK, ??eb01_Eeprom_Block2,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 014H
$DGS	BEG_BLK, ??bb02_Eeprom_Block2,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 014H,		00H,	00H
$DGS	END_BLK, ??eb02_Eeprom_Block2,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	END_BLK, ??eb00_Eeprom_Block2,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 017H
$DGS	END_FUN, ??ef_Eeprom_Block2,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 018H
$DGS	GLV_SYM, _Eeprom_Block3,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0B1H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block3,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0BBH,		02H,	0A3H
$DGS	REG_VAR, _data,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Eeprom_Block3,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	0A5H
$DGS	BEG_BLK, ??bb01_Eeprom_Block3,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	0A9H
$DGS	END_BLK, ??eb01_Eeprom_Block3,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	BEG_BLK, ??bb02_Eeprom_Block3,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0CH,		00H,	00H
$DGS	END_BLK, ??eb02_Eeprom_Block3,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	END_BLK, ??eb00_Eeprom_Block3,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	END_FUN, ??ef_Eeprom_Block3,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	GLV_SYM, _Eeprom_Block4,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0C4H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block4,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0D6H,		02H,	0B6H
$DGS	REG_VAR, _data,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Eeprom_Block4,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	0B8H
$DGS	BEG_BLK, ??bb01_Eeprom_Block4,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0BCH
$DGS	END_BLK, ??eb01_Eeprom_Block4,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb02_Eeprom_Block4,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	00H
$DGS	END_BLK, ??eb02_Eeprom_Block4,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	END_BLK, ??eb00_Eeprom_Block4,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	END_FUN, ??ef_Eeprom_Block4,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	GLV_SYM, _Eeprom_Block5,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0D7H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block5,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0F2H,		02H,	0C9H
$DGS	REG_VAR, _data,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Eeprom_Block5,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 07H,		00H,	0CBH
$DGS	BEG_BLK, ??bb01_Eeprom_Block5,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0CH,		00H,	0CFH
$DGS	END_BLK, ??eb01_Eeprom_Block5,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	BEG_BLK, ??bb02_Eeprom_Block5,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0EH,		00H,	00H
$DGS	END_BLK, ??eb02_Eeprom_Block5,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	END_BLK, ??eb00_Eeprom_Block5,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_FUN, ??ef_Eeprom_Block5,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	GLV_SYM, _Eeprom_Block6,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0DDH,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block6,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 010FH,		00H,	0DDH
$DGS	END_FUN, ??ef_Eeprom_Block6,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	GLV_SYM, _Eeprom_Block7,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0F0H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block7,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 011EH,		02H,	0E2H
$DGS	REG_VAR, _data,		06H,	0FFFFH,	010CH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Eeprom_Block7,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	0E4H
$DGS	BEG_BLK, ??bb01_Eeprom_Block7,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0E8H
$DGS	END_BLK, ??eb01_Eeprom_Block7,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb02_Eeprom_Block7,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0DH,		00H,	00H
$DGS	END_BLK, ??eb02_Eeprom_Block7,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	END_BLK, ??eb00_Eeprom_Block7,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 010H
$DGS	END_FUN, ??ef_Eeprom_Block7,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	GLV_SYM, _Eeprom_Block10_14,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0FAH,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block10_14,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0137H,		00H,	0F4H
$DGS	BEG_BLK, ??bb00_Eeprom_Block10_14,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	00H
$DGS	END_BLK, ??eb00_Eeprom_Block10_14,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	END_FUN, ??ef_Eeprom_Block10_14,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	GLV_SYM, _Eeprom_Block15,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0100H,	01H,	00H
$DGS	BEG_FUN, ??bf_Eeprom_Block15,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0152H,		00H,	0100H
$DGS	END_FUN, ??ef_Eeprom_Block15,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 03H
$DGS	GLV_SYM, _SetData,	U,	U,	0CH,	026H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	010H,	010H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _T_EepOper,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock2,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock3,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock4,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock5,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_EepBlock7,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _EEL_init,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _EEL_Read,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _D_RfModuleID,	U,	U,	0CH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	05H,	05H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_BuzzerOnOff,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_FactoryFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_EcoMode,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxWtTemSetVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxSeatTempSetVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxRearNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxRearFvVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxFrontFvVal_Backup,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxRearFvVal_Backup,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxWideRearFvVal_Backup,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxKidsFvVal_Backup,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxFrontNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxFrontFvVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxWideRearNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxWideRearFvVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxKidsNzVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxKidsFvVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_RxDryTempVal,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _EEL_Write,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _F_LinearTransOper,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _D_RxDryArmVal,	U,	U,	0CH,	02H,	00H,	00H

	EXTRN	_M_Program
	EXTRN	_EEL_init
	EXTRN	_EEL_Read
	EXTRN	_D_RfModuleID
	EXTRN	_M_BuzzerOnOff
	EXTRN	_F_FactoryFlag
	EXTRN	_M_EcoMode
	EXTRN	_D_RxWtTemSetVal
	EXTRN	_D_RxSeatTempSetVal
	EXTRN	_D_RxRearNzVal
	EXTRN	_D_RxRearFvVal
	EXTRN	_D_RxFrontFvVal_Backup
	EXTRN	_D_RxRearFvVal_Backup
	EXTRN	_D_RxWideRearFvVal_Backup
	EXTRN	_D_RxKidsFvVal_Backup
	EXTRN	_D_RxFrontNzVal
	EXTRN	_D_RxFrontFvVal
	EXTRN	_D_RxWideRearNzVal
	EXTRN	_D_RxWideRearFvVal
	EXTRN	_D_RxKidsNzVal
	EXTRN	_D_RxKidsFvVal
	EXTRN	_D_RxDryTempVal
	EXTRN	_EEL_Write
	EXTRN	_F_LinearTransOper
	EXTRN	_D_RxDryArmVal
	PUBLIC	_SetData
	PUBLIC	_T_EepOper
	PUBLIC	_T_EepBlock2
	PUBLIC	_T_EepBlock3
	PUBLIC	_T_EepBlock4
	PUBLIC	_T_EepBlock5
	PUBLIC	_T_EepBlock7
	PUBLIC	_Eeprom_Init
	PUBLIC	_Eeprom_Control
	PUBLIC	_Eeprom_Block1
	PUBLIC	_Eeprom_Block2
	PUBLIC	_Eeprom_Block3
	PUBLIC	_Eeprom_Block4
	PUBLIC	_Eeprom_Block5
	PUBLIC	_Eeprom_Block6
	PUBLIC	_Eeprom_Block7
	PUBLIC	_Eeprom_Block10_14
	PUBLIC	_Eeprom_Block15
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
_SetData:	DS	(16)
_T_EepOper:	DS	(1)
_T_EepBlock2:	DS	(1)
_T_EepBlock3:	DS	(1)
_T_EepBlock4:	DS	(1)
_T_EepBlock5:	DS	(1)
_T_EepBlock7:	DS	(1)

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
; line    13
; line    14
; line    16
; line    18
; line    19
; line    20
; line    21
; line    22
; line    23
; line    24
; line    25
; line    26
; line    27
; line    28
; line    29
; line    30
; line    31
; line    32
; line    33
; line    35
; line    37
; line    38
; line    39
; line    40
; line    43
; line    45
; line    46
; line    47
; line    48
; line    49
; line    50
; line    51
; line    52
; line    53
; line    54
; line    55
; line    56
; line    57
; line    58
; line    59
; line    60
; line    62
; line    64
; line    65
; line    66
; line    69
; line    71
; line    72
; line    73
; line    74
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
; line    85
; line    86
; line    88
; line    90
; line    91
; line    92
; line    27

@@CODEL	CSEG
_Eeprom_Init:
$DGL	1,99
	push	hl						;[INF] 1, 1
??bf_Eeprom_Init:
; line    30
$DGL	0,4
	mov	a,!_M_Program					;[INF] 3, 1
	cmp0	a						;[INF] 1, 1
	bz	$?L0004						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	bz	$?L0005						;[INF] 2, 4
	sub	a,#011H	; 17 					;[INF] 2, 1
	bz	$?L0006						;[INF] 2, 4
	br	$!?L0007					;[INF] 3, 3
??bb00_Eeprom_Init:
; line    31
?L0004:
; line    32
$DGL	0,6
	call	!!_EEL_init					;[INF] 4, 3
; line    33
$DGL	0,7
	movw	ax,#0AH	; 10 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line    34
$DGL	0,8
	movw	ax,#0BH	; 11 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line    35
$DGL	0,9
	movw	ax,#0CH	; 12 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line    36
$DGL	0,10
	movw	ax,#0DH	; 13 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line    37
$DGL	0,11
	movw	ax,#0EH	; 14 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line    40
$DGL	0,14
	mov	a,!_SetData+10					;[INF] 3, 1
	mov	!_D_RfModuleID,a				;[INF] 3, 1
; line    41
$DGL	0,15
	mov	a,!_SetData+11					;[INF] 3, 1
	mov	!_D_RfModuleID+1,a				;[INF] 3, 1
; line    42
$DGL	0,16
	mov	a,!_SetData+12					;[INF] 3, 1
	mov	!_D_RfModuleID+2,a				;[INF] 3, 1
; line    43
$DGL	0,17
	mov	a,!_SetData+13					;[INF] 3, 1
	mov	!_D_RfModuleID+3,a				;[INF] 3, 1
; line    44
$DGL	0,18
	mov	a,!_SetData+14					;[INF] 3, 1
	mov	!_D_RfModuleID+4,a				;[INF] 3, 1
; line    45
$DGL	0,19
	oneb	!_M_BuzzerOnOff					;[INF] 3, 1
; line    46
$DGL	0,20
	br	$!?L0007					;[INF] 3, 3
; line    48
?L0005:
; line    50
$DGL	0,24
	br	$!?L0007					;[INF] 3, 3
; line    52
?L0006:
; line    53
$DGL	0,27
	nop							;[INF] 1, 1
	nop							;[INF] 1, 1
	nop							;[INF] 1, 1
	nop							;[INF] 1, 1
	nop							;[INF] 1, 1
; line    54
$DGL	0,28
	mov	l,#01H	; 1 					;[INF] 2, 1
?L0010:
	mov	a,l						;[INF] 1, 1
	cmp	a,#010H	; 16 					;[INF] 2, 1
	bnc	$?L0011						;[INF] 2, 4
	sarw	ax,8						;[INF] 2, 1
	call	!!_EEL_Read					;[INF] 4, 3
	inc	l						;[INF] 1, 1
	br	$?L0010						;[INF] 2, 3
?L0011:
; line    56
$DGL	0,30
	mov	a,!_F_FactoryFlag				;[INF] 3, 1
	bf	a.0,$?L0013					;[INF] 3, 5
??bb01_Eeprom_Init:
; line    57
$DGL	0,31
	clrb	!_M_EcoMode					;[INF] 3, 1
; line    58
$DGL	0,32
	oneb	!_M_BuzzerOnOff					;[INF] 3, 1
; line    59
$DGL	0,33
	clrb	!_D_RxWtTemSetVal				;[INF] 3, 1
; line    60
$DGL	0,34
	clrb	!_D_RxSeatTempSetVal				;[INF] 3, 1
; line    61
$DGL	0,35
	mov	!_D_RxRearNzVal,#02H	; 2 			;[INF] 4, 1
; line    62
$DGL	0,36
	mov	!_D_RxRearFvVal,#02H	; 2 			;[INF] 4, 1
; line    63
$DGL	0,37
	mov	!_D_RxFrontFvVal_Backup,#02H	; 2 		;[INF] 4, 1
; line    64
$DGL	0,38
	mov	!_D_RxRearFvVal_Backup,#02H	; 2 		;[INF] 4, 1
; line    65
$DGL	0,39
	mov	!_D_RxWideRearFvVal_Backup,#02H	; 2 		;[INF] 4, 1
; line    66
$DGL	0,40
	clrb	!_D_RxKidsFvVal_Backup				;[INF] 3, 1
; line    67
$DGL	0,41
	mov	!_D_RxFrontNzVal,#02H	; 2 			;[INF] 4, 1
; line    68
$DGL	0,42
	mov	!_D_RxFrontFvVal,#02H	; 2 			;[INF] 4, 1
; line    69
$DGL	0,43
	mov	!_D_RxWideRearNzVal,#02H	; 2 		;[INF] 4, 1
; line    70
$DGL	0,44
	mov	!_D_RxWideRearFvVal,#02H	; 2 		;[INF] 4, 1
; line    71
$DGL	0,45
	mov	!_D_RxKidsNzVal,#04H	; 4 			;[INF] 4, 1
; line    72
$DGL	0,46
	clrb	!_D_RxKidsFvVal					;[INF] 3, 1
; line    73
$DGL	0,47
	mov	!_D_RxDryTempVal,#02H	; 2 			;[INF] 4, 1
; line    74
$DGL	0,48
	clr1	!_F_FactoryFlag.0				;[INF] 4, 2
??eb01_Eeprom_Init:
; line    75
$DGL	0,49
	br	$?L0007						;[INF] 2, 3
?L0013:
??bb02_Eeprom_Init:
; line    79
$DGL	0,53
	mov	a,!_SetData+2					;[INF] 3, 1
	and	a,#080H	; 128 					;[INF] 2, 1
	shr	a,7						;[INF] 2, 1
	mov	!_M_EcoMode,a					;[INF] 3, 1
; line    81
$DGL	0,55
	mov	a,!_SetData+2					;[INF] 3, 1
	and	a,#0CH	; 12 					;[INF] 2, 1
	shr	a,2						;[INF] 2, 1
	mov	!_D_RxSeatTempSetVal,a				;[INF] 3, 1
; line    83
$DGL	0,57
	mov	a,!_SetData+2					;[INF] 3, 1
	and	a,#03H	; 3 					;[INF] 2, 1
	mov	!_D_RxWtTemSetVal,a				;[INF] 3, 1
; line    85
$DGL	0,59
	mov	a,!_SetData+3					;[INF] 3, 1
	and	a,#070H	; 112 					;[INF] 2, 1
	shr	a,4						;[INF] 2, 1
	mov	!_D_RxRearNzVal,a				;[INF] 3, 1
; line    86
$DGL	0,60
	mov	a,!_SetData+3					;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	mov	!_D_RxRearFvVal,a				;[INF] 3, 1
; line    88
$DGL	0,62
	mov	a,!_SetData+4					;[INF] 3, 1
	and	a,#070H	; 112 					;[INF] 2, 1
	shr	a,4						;[INF] 2, 1
	mov	!_D_RxFrontNzVal,a				;[INF] 3, 1
; line    89
$DGL	0,63
	mov	a,!_SetData+4					;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	mov	!_D_RxFrontFvVal,a				;[INF] 3, 1
; line    91
$DGL	0,65
	mov	a,!_SetData+5					;[INF] 3, 1
	and	a,#070H	; 112 					;[INF] 2, 1
	shr	a,4						;[INF] 2, 1
	mov	!_D_RxWideRearNzVal,a				;[INF] 3, 1
; line    92
$DGL	0,66
	mov	a,!_SetData+5					;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	mov	!_D_RxWideRearFvVal,a				;[INF] 3, 1
??eb02_Eeprom_Init:
; line    96
; line    97
; line    98
?L0007:
; line    99
??eb00_Eeprom_Init:
; line   100
; line   101
$DGL	0,75
??ef_Eeprom_Init:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Eeprom_Init:
; line   110
_Eeprom_Control:
$DGL	1,119
??bf_Eeprom_Control:
; line   112
$DGL	0,3
	cmp	!_M_Program,#022H	; 34 			;[INF] 4, 1
	bnz	$?L0017						;[INF] 2, 4
??bb00_Eeprom_Control:
; line   113
$DGL	0,4
	call	!!_Eeprom_Block2				;[INF] 4, 3
; line   114
$DGL	0,5
	call	!!_Eeprom_Block3				;[INF] 4, 3
; line   115
$DGL	0,6
	call	!!_Eeprom_Block4				;[INF] 4, 3
; line   116
$DGL	0,7
	call	!!_Eeprom_Block5				;[INF] 4, 3
; line   117
$DGL	0,8
	call	!!_Eeprom_Block7				;[INF] 4, 3
; line   118
$DGL	0,9
	call	!!_Eeprom_Block10_14				;[INF] 4, 3
??eb00_Eeprom_Control:
; line   119
?L0017:
; line   120
$DGL	0,11
??ef_Eeprom_Control:
	ret							;[INF] 1, 6
??ee_Eeprom_Control:
; line   132
_Eeprom_Block1:
$DGL	1,129
??bf_Eeprom_Block1:
; line   134
$DGL	0,3
??ef_Eeprom_Block1:
	ret							;[INF] 1, 6
??ee_Eeprom_Block1:
; line   152
_Eeprom_Block2:
$DGL	1,135
	push	hl						;[INF] 1, 1
	subw	sp,#06H						;[INF] 2, 1
	movw	hl,sp						;[INF] 3, 1
??bf_Eeprom_Block2:
; line   153
$DGL	0,2
	mov	[hl+5],#00H	; data,0 			;[INF] 3, 1
; line   154
$DGL	0,3
	mov	[hl+4],#00H	; data1,0 			;[INF] 3, 1
; line   155
$DGL	0,4
	mov	[hl+3],#00H	; data2,0 			;[INF] 3, 1
; line   156
$DGL	0,5
	mov	[hl+2],#00H	; data3,0 			;[INF] 3, 1
; line   157
$DGL	0,6
	mov	[hl+1],#00H	; data4,0 			;[INF] 3, 1
; line   160
$DGL	0,9
	mov	a,!_D_RxWtTemSetVal				;[INF] 3, 1
	and	a,#03H	; 3 					;[INF] 2, 1
	mov	[hl+4],a	; data1 			;[INF] 2, 1
; line   161
$DGL	0,10
	mov	a,!_D_RxSeatTempSetVal				;[INF] 3, 1
	and	a,#03H	; 3 					;[INF] 2, 1
	shl	a,2						;[INF] 2, 1
	mov	[hl+3],a	; data2 			;[INF] 2, 1
; line   162
$DGL	0,11
	mov	a,!_M_EcoMode					;[INF] 3, 1
	and	a,#01H	; 1 					;[INF] 2, 1
	shl	a,7						;[INF] 2, 1
	mov	[hl+2],a	; data3 			;[INF] 2, 1
; line   164
$DGL	0,13
	mov	a,[hl+4]	; data1 			;[INF] 2, 1
	or	a,[hl+3]	; data2 			;[INF] 2, 1
	or	a,[hl+2]	; data3 			;[INF] 2, 1
	mov	[hl+5],a	; data 				;[INF] 2, 1
; line   166
$DGL	0,15
	mov	a,!_SetData+2					;[INF] 3, 1
	cmp	a,[hl+5]	; data 				;[INF] 2, 1
	bz	$?L0026						;[INF] 2, 4
	cmp0	!_T_EepBlock2					;[INF] 3, 1
	bnz	$?L0026						;[INF] 2, 4
??bb00_Eeprom_Block2:
; line   167
$DGL	0,16
	mov	a,[hl+5]	; data 				;[INF] 2, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   168
$DGL	0,17
	onew	ax						;[INF] 1, 1
	incw	ax						;[INF] 1, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   169
$DGL	0,18
	mov	a,!_F_LinearTransOper				;[INF] 3, 1
	bt	a.1,$?L0025					;[INF] 3, 5
??bb01_Eeprom_Block2:
; line   170
$DGL	0,19
	mov	!_T_EepBlock2,#01EH	; 30 			;[INF] 4, 1
??eb01_Eeprom_Block2:
; line   171
$DGL	0,20
	br	$?L0026						;[INF] 2, 3
?L0025:
??bb02_Eeprom_Block2:
; line   172
$DGL	0,21
	clrb	!_T_EepBlock2					;[INF] 3, 1
??eb02_Eeprom_Block2:
; line   173
?L0026:
??eb00_Eeprom_Block2:
; line   174
; line   175
$DGL	0,24
??ef_Eeprom_Block2:
	addw	sp,#06H						;[INF] 2, 1
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Eeprom_Block2:
; line   187
_Eeprom_Block3:
$DGL	1,158
	push	hl						;[INF] 1, 1
??bf_Eeprom_Block3:
; line   188
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   190
$DGL	0,4
	mov	a,!_D_RxRearNzVal				;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	shl	a,4						;[INF] 2, 1
	mov	c,a						;[INF] 1, 1
	mov	a,!_D_RxRearFvVal				;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	or	a,c						;[INF] 2, 1
	mov	l,a						;[INF] 1, 1
; line   192
$DGL	0,6
	mov	a,!_SetData+3					;[INF] 3, 1
	cmp	a,l						;[INF] 2, 1
	bz	$?L0032						;[INF] 2, 4
	cmp0	!_T_EepBlock3					;[INF] 3, 1
	bnz	$?L0032						;[INF] 2, 4
??bb00_Eeprom_Block3:
; line   194
$DGL	0,8
	mov	a,l						;[INF] 1, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#03H	; 3 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   195
$DGL	0,9
	movw	ax,#03H	; 3 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   196
$DGL	0,10
	mov	a,!_F_LinearTransOper				;[INF] 3, 1
	bt	a.1,$?L0031					;[INF] 3, 5
??bb01_Eeprom_Block3:
; line   197
$DGL	0,11
	mov	!_T_EepBlock3,#01EH	; 30 			;[INF] 4, 1
??eb01_Eeprom_Block3:
; line   198
$DGL	0,12
	br	$?L0032						;[INF] 2, 3
?L0031:
??bb02_Eeprom_Block3:
; line   199
$DGL	0,13
	clrb	!_T_EepBlock3					;[INF] 3, 1
??eb02_Eeprom_Block3:
; line   200
?L0032:
??eb00_Eeprom_Block3:
; line   201
; line   202
$DGL	0,16
??ef_Eeprom_Block3:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Eeprom_Block3:
; line   214
_Eeprom_Block4:
$DGL	1,177
	push	hl						;[INF] 1, 1
??bf_Eeprom_Block4:
; line   215
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   217
$DGL	0,4
	mov	a,!_D_RxFrontNzVal				;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	shl	a,4						;[INF] 2, 1
	mov	c,a						;[INF] 1, 1
	mov	a,!_D_RxFrontFvVal				;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	or	a,c						;[INF] 2, 1
	mov	l,a						;[INF] 1, 1
; line   219
$DGL	0,6
	mov	a,!_SetData+4					;[INF] 3, 1
	cmp	a,l						;[INF] 2, 1
	bz	$?L0038						;[INF] 2, 4
	cmp0	!_T_EepBlock4					;[INF] 3, 1
	bnz	$?L0038						;[INF] 2, 4
??bb00_Eeprom_Block4:
; line   221
$DGL	0,8
	mov	a,l						;[INF] 1, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#04H	; 4 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   222
$DGL	0,9
	movw	ax,#04H	; 4 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   224
$DGL	0,11
	mov	a,!_F_LinearTransOper				;[INF] 3, 1
	bt	a.1,$?L0037					;[INF] 3, 5
??bb01_Eeprom_Block4:
; line   225
$DGL	0,12
	mov	!_T_EepBlock4,#01EH	; 30 			;[INF] 4, 1
??eb01_Eeprom_Block4:
; line   226
$DGL	0,13
	br	$?L0038						;[INF] 2, 3
?L0037:
??bb02_Eeprom_Block4:
; line   227
$DGL	0,14
	clrb	!_T_EepBlock4					;[INF] 3, 1
??eb02_Eeprom_Block4:
; line   228
?L0038:
??eb00_Eeprom_Block4:
; line   229
; line   230
$DGL	0,17
??ef_Eeprom_Block4:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Eeprom_Block4:
; line   242
_Eeprom_Block5:
$DGL	1,196
	push	hl						;[INF] 1, 1
??bf_Eeprom_Block5:
; line   244
$DGL	0,3
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   246
$DGL	0,5
	mov	a,!_D_RxWideRearNzVal				;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	shl	a,4						;[INF] 2, 1
	mov	c,a						;[INF] 1, 1
	mov	a,!_D_RxWideRearFvVal				;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	or	a,c						;[INF] 2, 1
	mov	l,a						;[INF] 1, 1
; line   248
$DGL	0,7
	mov	a,!_SetData+5					;[INF] 3, 1
	cmp	a,l						;[INF] 2, 1
	bz	$?L0044						;[INF] 2, 4
	cmp0	!_T_EepBlock5					;[INF] 3, 1
	bnz	$?L0044						;[INF] 2, 4
??bb00_Eeprom_Block5:
; line   250
$DGL	0,9
	mov	a,l						;[INF] 1, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#05H	; 5 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   251
$DGL	0,10
	movw	ax,#05H	; 5 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   253
$DGL	0,12
	mov	a,!_F_LinearTransOper				;[INF] 3, 1
	bt	a.1,$?L0043					;[INF] 3, 5
??bb01_Eeprom_Block5:
; line   254
$DGL	0,13
	mov	!_T_EepBlock5,#01EH	; 30 			;[INF] 4, 1
??eb01_Eeprom_Block5:
; line   255
$DGL	0,14
	br	$?L0044						;[INF] 2, 3
?L0043:
??bb02_Eeprom_Block5:
; line   256
$DGL	0,15
	clrb	!_T_EepBlock5					;[INF] 3, 1
??eb02_Eeprom_Block5:
; line   257
?L0044:
??eb00_Eeprom_Block5:
; line   258
; line   259
$DGL	0,18
??ef_Eeprom_Block5:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Eeprom_Block5:
; line   271
_Eeprom_Block6:
$DGL	1,215
??bf_Eeprom_Block6:
; line   273
$DGL	0,3
??ef_Eeprom_Block6:
	ret							;[INF] 1, 6
??ee_Eeprom_Block6:
; line   286
_Eeprom_Block7:
$DGL	1,221
	push	hl						;[INF] 1, 1
??bf_Eeprom_Block7:
; line   287
$DGL	0,2
	mov	l,#00H	; 0 					;[INF] 2, 1
; line   289
$DGL	0,4
	mov	a,!_D_RxDryTempVal				;[INF] 3, 1
	and	a,#0FH	; 15 					;[INF] 2, 1
	shl	a,4						;[INF] 2, 1
	mov	c,a						;[INF] 1, 1
	mov	a,!_D_RxDryArmVal				;[INF] 3, 1
	and	a,#07H	; 7 					;[INF] 2, 1
	or	a,c						;[INF] 2, 1
	mov	l,a						;[INF] 1, 1
; line   291
$DGL	0,6
	mov	a,!_SetData+7					;[INF] 3, 1
	cmp	a,l						;[INF] 2, 1
	bz	$?L0052						;[INF] 2, 4
	cmp0	!_T_EepBlock7					;[INF] 3, 1
	bnz	$?L0052						;[INF] 2, 4
??bb00_Eeprom_Block7:
; line   293
$DGL	0,8
	mov	a,l						;[INF] 1, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#07H	; 7 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   294
$DGL	0,9
	movw	ax,#07H	; 7 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   296
$DGL	0,11
	mov	a,!_F_LinearTransOper				;[INF] 3, 1
	bt	a.1,$?L0051					;[INF] 3, 5
??bb01_Eeprom_Block7:
; line   297
$DGL	0,12
	mov	!_T_EepBlock7,#01EH	; 30 			;[INF] 4, 1
??eb01_Eeprom_Block7:
; line   298
$DGL	0,13
	br	$?L0052						;[INF] 2, 3
?L0051:
??bb02_Eeprom_Block7:
; line   299
$DGL	0,14
	clrb	!_T_EepBlock7					;[INF] 3, 1
??eb02_Eeprom_Block7:
; line   300
?L0052:
??eb00_Eeprom_Block7:
; line   301
; line   302
$DGL	0,17
??ef_Eeprom_Block7:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Eeprom_Block7:
; line   311
_Eeprom_Block10_14:
$DGL	1,240
??bf_Eeprom_Block10_14:
; line   314
$DGL	0,4
	mov	a,!_SetData+10					;[INF] 3, 1
	cmp	a,!_D_RfModuleID				;[INF] 3, 1
	bnz	$?L0057						;[INF] 2, 4
	mov	a,!_SetData+11					;[INF] 3, 1
	cmp	a,!_D_RfModuleID+1				;[INF] 3, 1
	bnz	$?L0057						;[INF] 2, 4
	mov	a,!_SetData+12					;[INF] 3, 1
	cmp	a,!_D_RfModuleID+2				;[INF] 3, 1
	bnz	$?L0057						;[INF] 2, 4
	mov	a,!_SetData+13					;[INF] 3, 1
	cmp	a,!_D_RfModuleID+3				;[INF] 3, 1
	bnz	$?L0057						;[INF] 2, 4
	mov	a,!_SetData+14					;[INF] 3, 1
	cmp	a,!_D_RfModuleID+4				;[INF] 3, 1
	bz	$?L0055						;[INF] 2, 4
?L0057:
??bb00_Eeprom_Block10_14:
; line   316
$DGL	0,6
	mov	a,!_D_RfModuleID				;[INF] 3, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0AH	; 10 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   317
$DGL	0,7
	mov	a,!_D_RfModuleID+1				;[INF] 3, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0BH	; 11 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   318
$DGL	0,8
	mov	a,!_D_RfModuleID+2				;[INF] 3, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0CH	; 12 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   319
$DGL	0,9
	mov	a,!_D_RfModuleID+3				;[INF] 3, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0DH	; 13 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   320
$DGL	0,10
	mov	a,!_D_RfModuleID+4				;[INF] 3, 1
	sarw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#0EH	; 14 					;[INF] 3, 1
	call	!!_EEL_Write					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   322
$DGL	0,12
	movw	ax,#0AH	; 10 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   323
$DGL	0,13
	movw	ax,#0BH	; 11 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   324
$DGL	0,14
	movw	ax,#0CH	; 12 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   325
$DGL	0,15
	movw	ax,#0DH	; 13 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
; line   326
$DGL	0,16
	movw	ax,#0EH	; 14 					;[INF] 3, 1
	call	!!_EEL_Read					;[INF] 4, 3
??eb00_Eeprom_Block10_14:
; line   327
?L0055:
; line   328
$DGL	0,18
??ef_Eeprom_Block10_14:
	ret							;[INF] 1, 6
??ee_Eeprom_Block10_14:
; line   338
_Eeprom_Block15:
$DGL	1,250
??bf_Eeprom_Block15:
; line   340
$DGL	0,3
??ef_Eeprom_Block15:
	ret							;[INF] 1, 6
??ee_Eeprom_Block15:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\FF_eeprom.c
;
; $FUNC Eeprom_Init(27)
;	void=(void)
;	CODE SIZE= 275 bytes, CLOCK_SIZE= 147 clocks, STACK_SIZE= 6 bytes
;
; $CALL EEL_init(32)
;	void=(void)
;
; $CALL EEL_Read(33)
;	void=(int:ax)
;
; $CALL EEL_Read(34)
;	void=(int:ax)
;
; $CALL EEL_Read(35)
;	void=(int:ax)
;
; $CALL EEL_Read(36)
;	void=(int:ax)
;
; $CALL EEL_Read(37)
;	void=(int:ax)
;
; $CALL EEL_Read(54)
;	void=(int:ax)
;
; $FUNC Eeprom_Control(110)
;	void=(void)
;	CODE SIZE= 31 bytes, CLOCK_SIZE= 29 clocks, STACK_SIZE= 4 bytes
;
; $CALL Eeprom_Block2(113)
;	void=(void)
;
; $CALL Eeprom_Block3(114)
;	void=(void)
;
; $CALL Eeprom_Block4(115)
;	void=(void)
;
; $CALL Eeprom_Block5(116)
;	void=(void)
;
; $CALL Eeprom_Block7(117)
;	void=(void)
;
; $CALL Eeprom_Block10_14(118)
;	void=(void)
;
; $FUNC Eeprom_Block1(132)
;	void=(void)
;	CODE SIZE= 1 bytes, CLOCK_SIZE= 6 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Eeprom_Block2(152)
;	void=(void)
;	CODE SIZE= 103 bytes, CLOCK_SIZE= 67 clocks, STACK_SIZE= 14 bytes
;
; $CALL EEL_Write(167)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Read(168)
;	void=(int:ax)
;
; $FUNC Eeprom_Block3(187)
;	void=(void)
;	CODE SIZE= 67 bytes, CLOCK_SIZE= 51 clocks, STACK_SIZE= 8 bytes
;
; $CALL EEL_Write(194)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Read(195)
;	void=(int:ax)
;
; $FUNC Eeprom_Block4(214)
;	void=(void)
;	CODE SIZE= 67 bytes, CLOCK_SIZE= 51 clocks, STACK_SIZE= 8 bytes
;
; $CALL EEL_Write(221)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Read(222)
;	void=(int:ax)
;
; $FUNC Eeprom_Block5(242)
;	void=(void)
;	CODE SIZE= 67 bytes, CLOCK_SIZE= 51 clocks, STACK_SIZE= 8 bytes
;
; $CALL EEL_Write(250)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Read(251)
;	void=(int:ax)
;
; $FUNC Eeprom_Block6(271)
;	void=(void)
;	CODE SIZE= 1 bytes, CLOCK_SIZE= 6 clocks, STACK_SIZE= 0 bytes
;
; $FUNC Eeprom_Block7(286)
;	void=(void)
;	CODE SIZE= 67 bytes, CLOCK_SIZE= 51 clocks, STACK_SIZE= 8 bytes
;
; $CALL EEL_Write(293)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Read(294)
;	void=(int:ax)
;
; $FUNC Eeprom_Block10_14(311)
;	void=(void)
;	CODE SIZE= 146 bytes, CLOCK_SIZE= 96 clocks, STACK_SIZE= 6 bytes
;
; $CALL EEL_Write(316)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Write(317)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Write(318)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Write(319)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Write(320)
;	void=(int:ax, int:[sp+4])
;
; $CALL EEL_Read(322)
;	void=(int:ax)
;
; $CALL EEL_Read(323)
;	void=(int:ax)
;
; $CALL EEL_Read(324)
;	void=(int:ax)
;
; $CALL EEL_Read(325)
;	void=(int:ax)
;
; $CALL EEL_Read(326)
;	void=(int:ax)
;
; $FUNC Eeprom_Block15(338)
;	void=(void)
;	CODE SIZE= 1 bytes, CLOCK_SIZE= 6 clocks, STACK_SIZE= 0 bytes

; Target chip : R5F100LE
; Device file : V1.14 
