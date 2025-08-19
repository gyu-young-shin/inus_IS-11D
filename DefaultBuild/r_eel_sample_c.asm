; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:34

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\smprl78\C\r_eel_sample_c.c -oDefaultB
;             uild -_msgoff -qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -
;             iSource -iSource\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefau
;             ltBuild -g2
; In-file   : Source\smprl78\C\r_eel_sample_c.c
; Asm-file  : DefaultBuild\r_eel_sample_c.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		0BDH,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, r_eel_sample_c.c
$DGS	MOD_NAM, r_eel_sample_c,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	ENM_TAG, .18fake,	00H,	0FFFEH,	0AH,	0FH,	01H,	00H
$DGS	AUX_TAG, 01H,		024H
$DGS	MEB_ENM, _EEL_OK,	00H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_BUSY,	01H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_CONFIGURATION,	082H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_INITIALIZATION,	083H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_ACCESS_LOCKED,	084H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_PARAMETER,	085H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_VERIFY,	086H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_REJECTED,	087H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_NO_INSTANCE,	088H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_POOL_FULL,	089H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_POOL_INCONSISTENT,	08AH,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_POOL_EXHAUSTED,	08BH,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_ERR_INTERNAL,	08CH,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 013H,		01H
$DGS	ENM_TAG, .21fake,	00H,	0FFFEH,	0AH,	0FH,	01H,	00H
$DGS	AUX_TAG, 01H,		033H
$DGS	MEB_ENM, _FDL_OK,	00H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_BUSY,	0FFH,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_INITIALIZATION,	02H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_REJECTED,	03H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_ABORTED,	04H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_PARAMETER,	05H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_STANDBY,	06H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_ERASE,	01AH,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_BLANK_VERIFY,	01BH,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_WRITE,	01CH,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _FDL_ERR_CONFIGURATION,	01H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 024H,		01H
$DGS	STR_STR, .23fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 0AH,		03EH
$DGS	MEB_STR, _eel_pool_bytes_u16,	00H,	0FFFFH,	0EH,	08H,	00H,	00H
$DGS	MEB_STR, _fdl_pool_bytes_u16,	02H,	0FFFFH,	0EH,	08H,	00H,	00H
$DGS	MEB_STR, _fdl_delay_u16,	04H,	0FFFFH,	0EH,	08H,	00H,	00H
$DGS	MEB_STR, _eel_pool_blocks_u08,	06H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _fdl_pool_blocks_u08,	07H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _fx_MHz_u08,	08H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _wide_voltage_mode_u08,	09H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	END_STR, .eos,		0AH,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 033H,		0AH
$DGS	ENM_TAG, .16fake,	00H,	0FFFEH,	0AH,	0FH,	01H,	00H
$DGS	AUX_TAG, 01H,		04AH
$DGS	MEB_ENM, _EEL_CMD_UNDEFINED,	00H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_CMD_STARTUP,	01H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_CMD_WRITE,	02H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_CMD_READ,	03H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_CMD_REFRESH,	04H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_CMD_VERIFY,	05H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_CMD_FORMAT,	06H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	MEB_ENM, _EEL_CMD_SHUTDOWN,	07H,	0FFFFH,	04H,	010H,	00H,	00H
$DGS	END_STR, .eos,		01H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 03EH,		01H
$DGS	STR_STR, .19fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 06H,		055H
$DGS	MEB_STR, _address_pu08,	00H,	0FFFFH,	0CH,	08H,	01H,	01H
$DGS	AUX_STR, 00H,		00H,	02H,	00H,	00H,	00H,	00H,	01H
$DGS	MEB_STR, _identifier_u08,	02H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _command_enu,	03H,	0FFFFH,	0AH,	08H,	01H,	00H
$DGS	AUX_STR, 03EH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	MEB_STR, _status_enu,	04H,	0FFFFH,	0AH,	08H,	01H,	00H
$DGS	AUX_STR, 013H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	END_STR, .eos,		06H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 04AH,		06H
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
$DGS	GLV_SYM, _EEL_BusyCheck,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	08AH,	01H,	00H
$DGS	BEG_FUN, ??bf_EEL_BusyCheck,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 059H,		00H,	084H
$DGS	BEG_BLK, ??bb00_EEL_BusyCheck,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 06H,		00H,	00H
$DGS	END_BLK, ??eb00_EEL_BusyCheck,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 08H
$DGS	END_FUN, ??ef_EEL_BusyCheck,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 09H
$DGS	GLV_SYM, _EEL_init,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0A0H,	01H,	00H
$DGS	BEG_FUN, ??bf_EEL_init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 065H,		00H,	08EH
$DGS	BEG_BLK, ??bb00_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 010H,		00H,	092H
$DGS	END_BLK, ??eb00_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 012H
$DGS	BEG_BLK, ??bb01_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01AH,		00H,	096H
$DGS	END_BLK, ??eb01_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01DH
$DGS	BEG_BLK, ??bb02_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 027H,		00H,	098H
$DGS	BEG_BLK, ??bb03_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02FH,		00H,	00H
$DGS	END_BLK, ??eb03_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	END_BLK, ??eb02_EEL_init,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 038H
$DGS	END_FUN, ??ef_EEL_init,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 03AH
$DGS	GLV_SYM, _EEL_Write,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0B0H,	01H,	00H
$DGS	BEG_FUN, ??bf_EEL_Write,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0A2H,		02H,	0A6H
$DGS	REG_PAR, _ID,		06H,	0FFFFH,	0102H,	011H,	00H,	00H
$DGS	REG_PAR, _Data,		07H,	0FFFFH,	0102H,	011H,	00H,	00H
$DGS	BEG_BLK, ??bb00_EEL_Write,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02H,		00H,	0A8H
$DGS	BEG_BLK, ??bb01_EEL_Write,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 012H,		00H,	00H
$DGS	END_BLK, ??eb01_EEL_Write,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 016H
$DGS	END_BLK, ??eb00_EEL_Write,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01AH
$DGS	END_FUN, ??ef_EEL_Write,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 01CH
$DGS	GLV_SYM, _EEL_Read,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0B7H,	01H,	00H
$DGS	BEG_FUN, ??bf_EEL_Read,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0C0H,		02H,	0B7H
$DGS	REG_PAR, _ID,		06H,	0FFFFH,	0102H,	011H,	00H,	00H
$DGS	END_FUN, ??ef_EEL_Read,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	GLV_SYM, _EEL_Stop,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0BDH,	01H,	00H
$DGS	BEG_FUN, ??bf_EEL_Stop,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 0D0H,		00H,	0BDH
$DGS	END_FUN, ??ef_EEL_Stop,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	GLV_SYM, _dtyEelReq,	U,	U,	08H,	026H,	01H,	00H
$DGS	AUX_STR, 04AH,		00H,	06H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _dubWriteBuffer,	U,	U,	0CH,	026H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0AH,	0AH,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _dubReadBuffer,	U,	U,	0CH,	026H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	0AH,	0AH,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _fdlStatus,	U,	U,	0AH,	026H,	01H,	00H
$DGS	AUX_STR, 024H,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _EEL_Execute,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _EEL_Handler,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _fdl_descriptor_str,	U,	U,	0D008H,	02H,	01H,	00H
$DGS	AUX_STR, 033H,		00H,	0AH,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _FDL_Init,	U,	U,	0AH,	02H,	01H,	02H
$DGS	AUX_FUN, 024H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _FDL_Open,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _EEL_Init,	U,	U,	0AH,	02H,	01H,	02H
$DGS	AUX_FUN, 013H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _EEL_Open,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _SetData,	U,	U,	0CH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	010H,	010H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _EEL_Close,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _FDL_Close,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H

	EXTRN	_EEL_Execute
	EXTRN	_EEL_Handler
	EXTRN	_fdl_descriptor_str
	EXTRN	_FDL_Init
	EXTRN	_FDL_Open
	EXTRN	_EEL_Init
	EXTRN	_EEL_Open
	EXTRN	_SetData
	EXTRN	_EEL_Close
	EXTRN	_FDL_Close
	PUBLIC	_dtyEelReq
	PUBLIC	_dubWriteBuffer
	PUBLIC	_dubReadBuffer
	PUBLIC	_fdlStatus
	PUBLIC	_EEL_BusyCheck
	PUBLIC	_EEL_init
	PUBLIC	_EEL_Write
	PUBLIC	_EEL_Read
	PUBLIC	_EEL_Stop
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
	DB	00H	; 0
	DB	(1)

@@INIT	DSEG	BASEP
_fdlStatus:	DS	(1)
	DS	(1)

@@DATA	DSEG	BASEP
_dtyEelReq:	DS	(6)
_dubWriteBuffer:	DS	(10)
_dubReadBuffer:	DS	(10)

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
; line    81
; line    82
; line    83
; line    84
; line    89

@@CODEL	CSEG
_EEL_BusyCheck:
$DGL	1,128
??bf_EEL_BusyCheck:
; line    90
$DGL	0,2
	movw	ax,#loww (_dtyEelReq)				;[INF] 3, 1
	call	!!_EEL_Execute					;[INF] 4, 3
; line    93
$DGL	0,5
?L0003:
	cmp	!_dtyEelReq+4,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0004						;[INF] 2, 4
; line    94
??bb00_EEL_BusyCheck:
; line    95
$DGL	0,7
	call	!!_EEL_Handler					;[INF] 4, 3
??eb00_EEL_BusyCheck:
; line    96
$DGL	0,8
	br	$?L0003						;[INF] 2, 3
?L0004:
; line    97
$DGL	0,9
??ef_EEL_BusyCheck:
	ret							;[INF] 1, 6
??ee_EEL_BusyCheck:
; line   101
_EEL_init:
$DGL	1,138
??bf_EEL_init:
; line   103
$DGL	0,3
	clrw	ax						;[INF] 1, 1
	movw	!_dtyEelReq,ax					;[INF] 3, 1
; line   104
$DGL	0,4
	clrb	!_dtyEelReq+2					;[INF] 3, 1
; line   105
$DGL	0,5
	clrb	!_dtyEelReq+3					;[INF] 3, 1
; line   106
$DGL	0,6
	clrb	!_dtyEelReq+4					;[INF] 3, 1
; line   114
$DGL	0,14
	movw	ax,#loww (_fdl_descriptor_str)			;[INF] 3, 1
	mov	c,#highw (_fdl_descriptor_str)			;[INF] 2, 1
	clrb	b						;[INF] 1, 1
	call	!!_FDL_Init					;[INF] 4, 3
	mov	a,c						;[INF] 1, 1
	mov	!_fdlStatus,a					;[INF] 3, 1
; line   115
$DGL	0,15
	cmp0	!_fdlStatus					;[INF] 3, 1
	bnz	$?L0016						;[INF] 2, 4
; line   116
??bb00_EEL_init:
; line   117
??eb00_EEL_init:
; line   118
; line   121
$DGL	0,21
	call	!!_FDL_Open					;[INF] 4, 3
; line   124
$DGL	0,24
	call	!!_EEL_Init					;[INF] 4, 3
	mov	a,c						;[INF] 1, 1
	mov	!_dtyEelReq+4,a					;[INF] 3, 1
; line   125
$DGL	0,25
	cmp0	!_dtyEelReq+4					;[INF] 3, 1
	bnz	$?L0016						;[INF] 2, 4
; line   126
??bb01_EEL_init:
; line   127
??eb01_EEL_init:
; line   129
; line   132
$DGL	0,32
	call	!!_EEL_Open					;[INF] 4, 3
; line   139
?L0011:
??bb02_EEL_init:
; line   141
$DGL	0,41
	oneb	!_dtyEelReq+3					;[INF] 3, 1
; line   142
$DGL	0,42
	call	!!_EEL_BusyCheck				;[INF] 4, 3
; line   146
$DGL	0,46
	cmp	!_dtyEelReq+4,#08AH	; 138 			;[INF] 4, 1
	bnz	$?L0014						;[INF] 2, 4
; line   147
??bb03_EEL_init:
; line   149
$DGL	0,49
	mov	!_dtyEelReq+3,#06H	; 6 			;[INF] 4, 1
; line   150
$DGL	0,50
	call	!!_EEL_BusyCheck				;[INF] 4, 3
??eb03_EEL_init:
; line   151
?L0014:
??eb02_EEL_init:
; line   156
; line   157
$DGL	0,57
	cmp	!_dtyEelReq+3,#06H	; 6 			;[INF] 4, 1
	bnz	$?L0016						;[INF] 2, 4
	cmp0	!_dtyEelReq+4					;[INF] 3, 1
	bz	$?L0011						;[INF] 2, 4
?L0016:
; line   158
; line   158
$DGL	0,58
??ef_EEL_init:
	ret							;[INF] 1, 6
??ee_EEL_init:
; line   162
_EEL_Write:
$DGL	1,160
	push	hl						;[INF] 1, 1
	mov	a,[sp+6]					;[INF] 2, 1
	movw	hl,ax						;[INF] 1, 1
??bf_EEL_Write:
; line   163
?L0019:
??bb00_EEL_Write:
; line   168
$DGL	0,7
	mov	a,h						;[INF] 1, 1
	mov	!_dubWriteBuffer,a				;[INF] 3, 1
; line   171
$DGL	0,10
	movw	ax,#loww (_dubWriteBuffer)			;[INF] 3, 1
	movw	!_dtyEelReq,ax					;[INF] 3, 1
; line   172
$DGL	0,11
	mov	a,l						;[INF] 1, 1
	mov	!_dtyEelReq+2,a					;[INF] 3, 1
; line   173
$DGL	0,12
	mov	!_dtyEelReq+3,#02H	; 2 			;[INF] 4, 1
; line   175
$DGL	0,14
	call	!!_EEL_BusyCheck				;[INF] 4, 3
; line   178
$DGL	0,17
	cmp	!_dtyEelReq+4,#089H	; 137 			;[INF] 4, 1
	bnz	$?L0022						;[INF] 2, 4
; line   179
??bb01_EEL_Write:
; line   181
$DGL	0,20
	mov	!_dtyEelReq+3,#04H	; 4 			;[INF] 4, 1
; line   182
$DGL	0,21
	call	!!_EEL_BusyCheck				;[INF] 4, 3
??eb01_EEL_Write:
; line   183
?L0022:
??eb00_EEL_Write:
; line   187
; line   188
$DGL	0,27
	cmp	!_dtyEelReq+3,#04H	; 4 			;[INF] 4, 1
	bnz	$?L0024						;[INF] 2, 4
	cmp0	!_dtyEelReq+4					;[INF] 3, 1
	bz	$?L0019						;[INF] 2, 4
?L0024:
; line   189
$DGL	0,28
??ef_EEL_Write:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_EEL_Write:
; line   192
_EEL_Read:
$DGL	1,176
	push	hl						;[INF] 1, 1
	movw	hl,ax						;[INF] 1, 1
??bf_EEL_Read:
; line   198
$DGL	0,7
	movw	ax,#loww (_dubReadBuffer)			;[INF] 3, 1
	movw	!_dtyEelReq,ax					;[INF] 3, 1
; line   199
$DGL	0,8
	mov	a,l						;[INF] 1, 1
	mov	!_dtyEelReq+2,a					;[INF] 3, 1
; line   200
$DGL	0,9
	mov	!_dtyEelReq+3,#03H	; 3 			;[INF] 4, 1
; line   202
$DGL	0,11
	call	!!_EEL_BusyCheck				;[INF] 4, 3
; line   204
$DGL	0,13
	movw	de,!_dtyEelReq					;[INF] 3, 1
	mov	a,[de]						;[INF] 1, 1
	mov	c,a						;[INF] 1, 1
	mov	a,l						;[INF] 1, 1
	sarw	ax,8						;[INF] 2, 1
	addw	ax,#loww (_SetData)				;[INF] 3, 1
	movw	de,ax						;[INF] 1, 1
	mov	a,c						;[INF] 1, 1
	mov	[de],a						;[INF] 1, 1
; line   205
$DGL	0,14
??ef_EEL_Read:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_EEL_Read:
; line   208
_EEL_Stop:
$DGL	1,183
??bf_EEL_Stop:
; line   209
$DGL	0,2
	mov	!_dtyEelReq+3,#07H	; 7 			;[INF] 4, 1
; line   210
$DGL	0,3
	call	!!_EEL_BusyCheck				;[INF] 4, 3
; line   212
$DGL	0,5
	call	!!_EEL_Close					;[INF] 4, 3
; line   213
$DGL	0,6
	br	!!_FDL_Close					;[INF] 4, 3
??ef_EEL_Stop:
??ee_EEL_Stop:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\smprl78\C\r_eel_sample_c.c
;
; $FUNC EEL_BusyCheck(89)
;	void=(void)
;	CODE SIZE= 20 bytes, CLOCK_SIZE= 21 clocks, STACK_SIZE= 4 bytes
;
; $CALL EEL_Execute(90)
;	void=(pointer:ax)
;
; $CALL EEL_Handler(95)
;	void=(void)
;
; $FUNC EEL_init(101)
;	void=(void)
;	CODE SIZE= 86 bytes, CLOCK_SIZE= 63 clocks, STACK_SIZE= 4 bytes
;
; $CALL FDL_Init(114)
;	bc=(pointer:ax,bc)
;
; $CALL FDL_Open(121)
;	void=(void)
;
; $CALL EEL_Init(124)
;	bc=(void)
;
; $CALL EEL_Open(132)
;	void=(void)
;
; $CALL EEL_BusyCheck(142)
;	void=(void)
;
; $CALL EEL_BusyCheck(150)
;	void=(void)
;
; $FUNC EEL_Write(162)
;	void=(char ID:x, char Data:[sp+6])
;	CODE SIZE= 53 bytes, CLOCK_SIZE= 39 clocks, STACK_SIZE= 6 bytes
;
; $CALL EEL_BusyCheck(175)
;	void=(void)
;
; $CALL EEL_BusyCheck(182)
;	void=(void)
;
; $FUNC EEL_Read(192)
;	void=(char ID:x)
;	CODE SIZE= 36 bytes, CLOCK_SIZE= 26 clocks, STACK_SIZE= 6 bytes
;
; $CALL EEL_BusyCheck(202)
;	void=(void)
;
; $FUNC EEL_Stop(208)
;	void=(void)
;	CODE SIZE= 16 bytes, CLOCK_SIZE= 10 clocks, STACK_SIZE= 4 bytes
;
; $CALL EEL_BusyCheck(210)
;	void=(void)
;
; $CALL EEL_Close(212)
;	void=(void)
;
; $CALL FDL_Close(213)
;	void=(void)

; Target chip : R5F100LE
; Device file : V1.14 
