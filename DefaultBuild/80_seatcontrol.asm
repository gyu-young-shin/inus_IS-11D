; 78K0R C Compiler V2.71 Assembler Source        Date: 7 Apr 2022 Time:15:34:32

; Command   : -cf100le -yC:\Program Files (x86)\Renesas Electronics\CS+\CACX\De
;             vice\RL78\Devicefile Source\80_seatcontrol.c -oDefaultBuild -_msg
;             off -qx2 -iSource -iSource\smprl78\C -iSource\incrl78 -iSource -i
;             Source\smprl78 -zpn -mm -mi0 -aDefaultBuild -no -xDefaultBuild -g
;             2
; In-file   : Source\80_seatcontrol.c
; Asm-file  : DefaultBuild\80_seatcontrol.asm
; Para-file : 

$PROCESSOR(F100LE)
$DEBUG
$NODEBUGA
$KANJICODE NONE
$TOL_INF	03FH, 0271H, 00H, 04000H, 00H, 00H, 00H

$DGS	FIL_NAM, .file,		0D5H,	0FFFEH,	03FH,	067H,	01H,	00H
$DGS	AUX_FIL, 80_seatcontrol.c
$DGS	MOD_NAM, 80_seatcontrol,	00H,	0FFFEH,	00H,	077H,	00H,	00H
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
$DGS	STR_STR, .14fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 04H,		03EH
$DGS	MEB_STR, _Backup,	00H,	0FFFFH,	0EH,	08H,	00H,	00H
$DGS	MEB_STR, _cnt,		02H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	END_STR, .eos,		04H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 038H,		04H
$DGS	STR_STR, .7fake,	00H,	0FFFEH,	08H,	0AH,	01H,	00H
$DGS	AUX_TAG, 08H,		049H
$DGS	MEB_STR, _A,		00H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _B,		01H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _C,		02H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _Lo,		03H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _Ln,		04H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _En,		05H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	MEB_STR, _OnEn,		06H,	0FFFFH,	0CH,	08H,	00H,	00H
$DGS	END_STR, .eos,		08H,	0FFFFH,	00H,	066H,	01H,	00H
$DGS	AUX_EOS, 03EH,		08H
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
$DGS	GLV_SYM, _SeatControl,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	07AH,	01H,	00H
$DGS	BEG_FUN, ??bf_SeatControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	07AH
$DGS	END_FUN, ??ef_SeatControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 05H
$DGS	GLV_SYM, _SeatTempControl,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0B5H,	01H,	00H
$DGS	BEG_FUN, ??bf_SeatTempControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 02AH,		02H,	07FH
$DGS	REG_VAR, _data,		0103H,	0FFFFH,	010EH,	04H,	00H,	00H
$DGS	BEG_BLK, ??bb00_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	083H
$DGS	END_BLK, ??eb00_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 07H
$DGS	BEG_BLK, ??bb01_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 09H,		00H,	085H
$DGS	BEG_BLK, ??bb02_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0AH,		00H,	089H
$DGS	END_BLK, ??eb02_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0CH
$DGS	BEG_BLK, ??bb03_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0CH,		00H,	08FH
$DGS	END_BLK, ??eb03_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0EH
$DGS	END_BLK, ??eb01_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0FH
$DGS	BEG_BLK, ??bb04_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0FH,		00H,	093H
$DGS	END_BLK, ??eb04_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 011H
$DGS	BEG_BLK, ??bb05_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 011H,		00H,	095H
$DGS	BEG_BLK, ??bb06_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 017H,		00H,	099H
$DGS	END_BLK, ??eb06_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 019H
$DGS	BEG_BLK, ??bb07_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01BH,		00H,	09FH
$DGS	END_BLK, ??eb07_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01DH
$DGS	END_BLK, ??eb05_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01FH
$DGS	BEG_BLK, ??bb08_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 021H,		00H,	0A3H
$DGS	END_BLK, ??eb08_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 024H
$DGS	BEG_BLK, ??bb09_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 024H,		00H,	0A5H
$DGS	BEG_BLK, ??bb0A_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 028H,		00H,	0A9H
$DGS	END_BLK, ??eb0A_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02AH
$DGS	BEG_BLK, ??bb0B_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02CH,		00H,	0ADH
$DGS	END_BLK, ??eb0B_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 02EH
$DGS	BEG_BLK, ??bb0C_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 02EH,		00H,	00H
$DGS	END_BLK, ??eb0C_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 030H
$DGS	END_BLK, ??eb09_SeatTempControl,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 032H
$DGS	END_FUN, ??ef_SeatTempControl,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 033H
$DGS	GLV_SYM, _Seat_OnOff_Check,	U,	U,	01H,	026H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	0D5H,	01H,	00H
$DGS	BEG_FUN, ??bf_Seat_OnOff_Check,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_BEG, 065H,		02H,	0BBH
$DGS	AUT_VAR, _work,		01H,	0FFFFH,	09H,	01H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	BEG_BLK, ??bb00_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 04H,		00H,	0BFH
$DGS	END_BLK, ??eb00_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 06H
$DGS	BEG_BLK, ??bb01_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 0BH,		00H,	0C3H
$DGS	END_BLK, ??eb01_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 0DH
$DGS	BEG_BLK, ??bb02_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 015H,		00H,	0C7H
$DGS	END_BLK, ??eb02_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 017H
$DGS	BEG_BLK, ??bb03_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 019H,		00H,	0CBH
$DGS	END_BLK, ??eb03_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 01FH
$DGS	BEG_BLK, ??bb04_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 01FH,		00H,	0CFH
$DGS	END_BLK, ??eb04_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 023H
$DGS	BEG_BLK, ??bb05_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_BEG, 023H,		00H,	00H
$DGS	END_BLK, ??eb05_Seat_OnOff_Check,	U,	U,	00H,	064H,	01H,	00H
$DGS	AUX_END, 023H
$DGS	END_FUN, ??ef_Seat_OnOff_Check,	U,	U,	00H,	065H,	01H,	00H
$DGS	AUX_END, 024H
$DGS	GLV_SYM, _D_StOper,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _D_SeatTemp,	U,	U,	08H,	026H,	01H,	00H
$DGS	AUX_STR, 038H,		00H,	04H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _D_SeatSetTemp,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _D_RxSeatTempSetVal,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _C_SeatTracTotal,	U,	U,	06H,	026H,	00H,	00H
$DGS	GLV_SYM, _C_SHPwm,	U,	U,	06H,	026H,	00H,	00H
$DGS	GLV_SYM, _F_SeatPwmSet,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_SeatCheck,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_SeatTempControl,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _BI_SeatInput,	U,	U,	08H,	026H,	01H,	00H
$DGS	AUX_STR, 03EH,		00H,	08H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _DI_SeatLevel,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _DI_SeatOnEdge,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _DI_SeatOffEdge,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _SeatLowTempBPTimer,	U,	U,	0EH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_SSON_Time,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _T_SSOFF_Time,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _SSON_Step,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _SSOFF_Step,	U,	U,	0CH,	026H,	00H,	00H
$DGS	GLV_SYM, _F_SSON_Oper_Flag,	U,	U,	09H,	026H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _D_ErrorCode,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_HeaterOper,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _M_EcoMode,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _D_T_TempSensor,	U,	U,	0EH,	02H,	01H,	03H
$DGS	AUX_STR, 00H,		00H,	06H,	03H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _lib_itti3,	U,	U,	01H,	02H,	01H,	02H
$DGS	AUX_FUN, 00H,		U,	U,	00H,	01H,	00H
$DGS	GLV_SYM, _M_Program,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _ToneStep,	U,	U,	0CH,	02H,	00H,	00H
$DGS	GLV_SYM, _F_DeodorantFlag,	U,	U,	09H,	02H,	01H,	00H
$DGS	AUX_STR, 02FH,		00H,	01H,	00H,	00H,	00H,	00H,	00H
$DGS	GLV_SYM, _T_Kids_Timer,	U,	U,	0EH,	02H,	00H,	00H

	EXTRN	_D_ErrorCode
	EXTRN	_F_HeaterOper
	EXTRN	_M_EcoMode
	EXTRN	_D_T_TempSensor
	EXTRN	_lib_itti3
	EXTRN	_M_Program
	EXTRN	_ToneStep
	EXTRN	_F_DeodorantFlag
	EXTRN	_T_Kids_Timer
	PUBLIC	_D_StOper
	PUBLIC	_D_SeatTemp
	PUBLIC	_D_SeatSetTemp
	PUBLIC	_D_RxSeatTempSetVal
	PUBLIC	_C_SeatTracTotal
	PUBLIC	_C_SHPwm
	PUBLIC	_F_SeatPwmSet
	PUBLIC	_T_SeatCheck
	PUBLIC	_F_SeatTempControl
	PUBLIC	_BI_SeatInput
	PUBLIC	_DI_SeatLevel
	PUBLIC	_DI_SeatOnEdge
	PUBLIC	_DI_SeatOffEdge
	PUBLIC	_SeatLowTempBPTimer
	PUBLIC	_T_SSON_Time
	PUBLIC	_T_SSOFF_Time
	PUBLIC	_SSON_Step
	PUBLIC	_SSOFF_Step
	PUBLIC	_F_SSON_Oper_Flag
	PUBLIC	_SeatControl
	PUBLIC	_SeatTempControl
	PUBLIC	_Seat_OnOff_Check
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
_D_StOper:	DS	(1)
	DS	(1)
_D_SeatTemp:	DS	(4)
_D_SeatSetTemp:	DS	(2)
_D_RxSeatTempSetVal:	DS	(1)
	DS	(1)
_C_SeatTracTotal:	DS	(4)
_C_SHPwm:	DS	(4)
_F_SeatPwmSet:	DS	(1)
_T_SeatCheck:	DS	(1)
_F_SeatTempControl:	DS	(1)
	DS	(1)
_BI_SeatInput:	DS	(8)
_DI_SeatLevel:	DS	(1)
_DI_SeatOnEdge:	DS	(1)
_DI_SeatOffEdge:	DS	(1)
	DS	(1)
_SeatLowTempBPTimer:	DS	(2)
_T_SSON_Time:	DS	(1)
_T_SSOFF_Time:	DS	(1)
_SSON_Step:	DS	(1)
_SSOFF_Step:	DS	(1)
_F_SSON_Oper_Flag:	DS	(1)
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
; line    44
; line    45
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
_SeatControl:
$DGL	1,116
??bf_SeatControl:
; line    29
$DGL	0,3
	call	!!_SeatTempControl				;[INF] 4, 3
; line    30
$DGL	0,4
	br	!!_Seat_OnOff_Check				;[INF] 4, 3
??ef_SeatControl:
??ee_SeatControl:
; line    42
_SeatTempControl:
$DGL	1,122
	push	hl						;[INF] 1, 1
??bf_SeatTempControl:
; line    43
$DGL	0,2
	clrw	ax						;[INF] 1, 1
; line    45
$DGL	0,4
	cmp	!_D_ErrorCode,#020H	; 32 			;[INF] 4, 1
	bc	$?L0005						;[INF] 2, 4
	cmp	!_D_ErrorCode,#023H	; 35 			;[INF] 4, 1
	bnc	$?L0005						;[INF] 2, 4
??bb00_SeatTempControl:
; line    46
$DGL	0,5
	clr1	!_F_HeaterOper.1				;[INF] 4, 2
; line    47
$DGL	0,6
	br	$!?L0016					;[INF] 3, 3
??eb00_SeatTempControl:
; line    48
?L0005:
; line    50
$DGL	0,9
	cmp	!_M_EcoMode,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0007						;[INF] 2, 4
	mov	a,!_DI_SeatLevel				;[INF] 3, 1
	bt	a.0,$?L0007					;[INF] 3, 5
??bb01_SeatTempControl:
; line    51
$DGL	0,10
	cmp0	!_D_RxSeatTempSetVal				;[INF] 3, 1
	bz	$?L0009						;[INF] 2, 4
??bb02_SeatTempControl:
; line    52
$DGL	0,11
	movw	ax,!_DT_SsSetTemp+8				;[INF] 3, 1
	movw	!_D_SeatSetTemp,ax				;[INF] 3, 1
??eb02_SeatTempControl:
; line    53
$DGL	0,12
	br	$?L0014						;[INF] 2, 3
?L0009:
??bb03_SeatTempControl:
; line    54
$DGL	0,13
	clrw	ax						;[INF] 1, 1
	movw	!_D_SeatSetTemp,ax				;[INF] 3, 1
??eb03_SeatTempControl:
; line    55
??eb01_SeatTempControl:
; line    56
$DGL	0,15
	br	$?L0014						;[INF] 2, 3
?L0007:
	cmp	!_M_EcoMode,#02H	; 2 			;[INF] 4, 1
	bnz	$?L0011						;[INF] 2, 4
	mov	a,!_DI_SeatLevel				;[INF] 3, 1
	bt	a.0,$?L0011					;[INF] 3, 5
??bb04_SeatTempControl:
; line    57
$DGL	0,16
	clrw	ax						;[INF] 1, 1
	movw	!_D_SeatSetTemp,ax				;[INF] 3, 1
??eb04_SeatTempControl:
; line    58
$DGL	0,17
	br	$?L0014						;[INF] 2, 3
?L0011:
??bb05_SeatTempControl:
; line    62
$DGL	0,21
	mov	a,!_DI_SeatLevel				;[INF] 3, 1
	bf	a.0,$?L0013					;[INF] 3, 5
	clrw	ax						;[INF] 1, 1
	cmpw	ax,!_SeatLowTempBPTimer				;[INF] 3, 1
	bnz	$?L0013						;[INF] 2, 4
; line    64
??bb06_SeatTempControl:
; line    65
$DGL	0,24
	movw	!_D_SeatSetTemp,ax				;[INF] 3, 1
??eb06_SeatTempControl:
; line    67
$DGL	0,26
	br	$?L0014						;[INF] 2, 3
?L0013:
; line    68
??bb07_SeatTempControl:
; line    69
$DGL	0,28
	mov	c,!_D_RxSeatTempSetVal				;[INF] 3, 1
	clrb	b						;[INF] 1, 1
	shlw	bc,1						;[INF] 2, 1
	movw	ax,_DT_SsSetTemp[bc]				;[INF] 3, 1
	movw	!_D_SeatSetTemp,ax				;[INF] 3, 1
??eb07_SeatTempControl:
; line    70
?L0014:
??eb05_SeatTempControl:
; line    72
; line    74
$DGL	0,33
	movw	ax,!_D_T_TempSensor				;[INF] 3, 1
	cmpw	ax,!_D_SeatSetTemp				;[INF] 3, 1
	bc	$?L0015						;[INF] 2, 4
??bb08_SeatTempControl:
; line    75
$DGL	0,34
	clr1	!_F_HeaterOper.1				;[INF] 4, 2
; line    76
$DGL	0,35
	clrw	ax						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
	movw	!_C_SHPwm,ax					;[INF] 3, 1
	xchw	ax,bc						;[INF] 1, 1
	movw	!_C_SHPwm+2,ax					;[INF] 3, 1
??eb08_SeatTempControl:
; line    77
$DGL	0,36
	br	$?L0016						;[INF] 2, 3
?L0015:
??bb09_SeatTempControl:
; line    78
$DGL	0,37
	set1	!_F_HeaterOper.1				;[INF] 4, 2
; line    79
$DGL	0,38
	movw	ax,!_D_SeatSetTemp				;[INF] 3, 1
	subw	ax,!_D_T_TempSensor				;[INF] 3, 1
	movw	hl,ax						;[INF] 1, 1
; line    81
$DGL	0,40
	cmp	!_F_SeatPwmSet,#01H	; 1 			;[INF] 4, 1
	bnz	$?L0016						;[INF] 2, 4
??bb0A_SeatTempControl:
; line    82
??eb0A_SeatTempControl:
; line    83
; line    85
$DGL	0,44
	movw	ax,hl						;[INF] 1, 1
	cmpw	ax,#010H	; 16 				;[INF] 3, 1
	bc	$?L0019						;[INF] 2, 4
??bb0B_SeatTempControl:
; line    86
$DGL	0,45
	clrw	ax						;[INF] 1, 1
	movw	bc,#042C8H	; 17096 			;[INF] 3, 1
	movw	!_C_SHPwm,ax					;[INF] 3, 1
	xchw	ax,bc						;[INF] 1, 1
	movw	!_C_SHPwm+2,ax					;[INF] 3, 1
??eb0B_SeatTempControl:
; line    87
$DGL	0,46
	br	$?L0021						;[INF] 2, 3
?L0019:
	movw	ax,hl						;[INF] 1, 1
	cmpw	ax,#0AH	; 10 					;[INF] 3, 1
	bnc	$?L0021						;[INF] 2, 4
??bb0C_SeatTempControl:
; line    88
$DGL	0,47
	clrw	ax						;[INF] 1, 1
	movw	bc,ax						;[INF] 1, 1
	movw	!_C_SHPwm,ax					;[INF] 3, 1
	xchw	ax,bc						;[INF] 1, 1
	movw	!_C_SHPwm+2,ax					;[INF] 3, 1
??eb0C_SeatTempControl:
; line    89
?L0021:
; line    90
$DGL	0,49
	clrb	!_F_SeatPwmSet					;[INF] 3, 1
??eb09_SeatTempControl:
; line    91
?L0016:
; line    92
; line    92
$DGL	0,51
??ef_SeatTempControl:
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_SeatTempControl:
; line   101
_Seat_OnOff_Check:
$DGL	1,181
	push	hl						;[INF] 1, 1
	push	ax						;[INF] 1, 1
	movw	hl,sp						;[INF] 3, 1
??bf_Seat_OnOff_Check:
; line   104
$DGL	0,4
	cmp0	!_T_SeatCheck					;[INF] 3, 1
	bnz	$?L0033						;[INF] 2, 4
??bb00_Seat_OnOff_Check:
; line   105
??eb00_Seat_OnOff_Check:
; line   106
; line   107
$DGL	0,7
	mov	!_T_SeatCheck,#014H	; 20 			;[INF] 4, 1
; line   109
$DGL	0,9
	mov	[hl+1],#00H	; work,0 			;[INF] 3, 1
; line   111
$DGL	0,11
	bt	P0.4,$?L0027					;[INF] 4, 5
??bb01_Seat_OnOff_Check:
; line   112
$DGL	0,12
	incw	hl						;[INF] 1, 1
	set1	[hl].0						;[INF] 2, 2
	decw	hl						;[INF] 1, 1
??eb01_Seat_OnOff_Check:
; line   113
?L0027:
; line   115
$DGL	0,15
	mov	a,[hl+1]	; work 				;[INF] 2, 1
	xor	a,#0FFH	; 255 					;[INF] 2, 1
	shrw	ax,8						;[INF] 2, 1
	push	ax						;[INF] 1, 1
	movw	ax,#loww (_BI_SeatInput)			;[INF] 3, 1
	call	!!_lib_itti3					;[INF] 4, 3
	pop	ax						;[INF] 1, 1
; line   117
$DGL	0,17
	mov	a,!_BI_SeatInput+4				;[INF] 3, 1
	xor	a,#0FFH	; 255 					;[INF] 2, 1
	and	a,#01H	; 1 					;[INF] 2, 1
	mov	!_DI_SeatLevel,a				;[INF] 3, 1
; line   118
$DGL	0,18
	mov	a,!_BI_SeatInput+5				;[INF] 3, 1
	and	a,#01H	; 1 					;[INF] 2, 1
	mov	!_DI_SeatOffEdge,a				;[INF] 3, 1
; line   119
$DGL	0,19
	mov	a,!_BI_SeatInput+6				;[INF] 3, 1
	and	a,#01H	; 1 					;[INF] 2, 1
	mov	!_DI_SeatOnEdge,a				;[INF] 3, 1
; line   121
$DGL	0,21
	cmp	!_M_Program,#022H	; 34 			;[INF] 4, 1
	bnz	$?L0033						;[INF] 2, 4
??bb02_Seat_OnOff_Check:
; line   122
??eb02_Seat_OnOff_Check:
; line   123
; line   125
$DGL	0,25
	mov	a,!_DI_SeatOnEdge				;[INF] 3, 1
	bf	a.0,$?L0031					;[INF] 3, 5
	mov	a,!_DI_SeatLevel				;[INF] 3, 1
	bf	a.0,$?L0031					;[INF] 3, 5
??bb03_Seat_OnOff_Check:
; line   126
$DGL	0,26
	oneb	!_ToneStep					;[INF] 3, 1
; line   127
$DGL	0,27
	set1	!_F_SSON_Oper_Flag.0				;[INF] 4, 2
; line   128
$DGL	0,28
	set1	!_F_DeodorantFlag.0				;[INF] 4, 2
; line   129
$DGL	0,29
	movw	ax,#02EE0H	; 12000 			;[INF] 3, 1
	movw	!_SeatLowTempBPTimer,ax				;[INF] 3, 1
; line   130
$DGL	0,30
	movw	ax,#01770H	; 6000 				;[INF] 3, 1
	movw	!_T_Kids_Timer,ax				;[INF] 3, 1
??eb03_Seat_OnOff_Check:
; line   131
$DGL	0,31
	br	$?L0033						;[INF] 2, 3
?L0031:
	mov	a,!_DI_SeatOffEdge				;[INF] 3, 1
	bf	a.0,$?L0033					;[INF] 3, 5
	mov	a,!_DI_SeatLevel				;[INF] 3, 1
	bt	a.0,$?L0033					;[INF] 3, 5
??bb04_Seat_OnOff_Check:
; line   132
$DGL	0,32
	mov	!_ToneStep,#03H	; 3 				;[INF] 4, 1
; line   133
$DGL	0,33
	clr1	!_F_SSON_Oper_Flag.0				;[INF] 4, 2
??eb04_Seat_OnOff_Check:
; line   135
?L0033:
??bb05_Seat_OnOff_Check:
??eb05_Seat_OnOff_Check:
; line   136
; line   136
$DGL	0,36
??ef_Seat_OnOff_Check:
	pop	ax						;[INF] 1, 1
	pop	hl						;[INF] 1, 1
	ret							;[INF] 1, 6
??ee_Seat_OnOff_Check:

@@CODE	CSEG	BASE

@@BASE	CSEG	BASE
	END


; *** Code Information ***
;
; $FILE D:\THEinus_CK\1. ING\3. MCU CHANGE\3. IS-11D_RENESAS\PROGRAM\IS-11D_REN
;	ESAS\Source\80_seatcontrol.c
;
; $FUNC SeatControl(27)
;	void=(void)
;	CODE SIZE= 8 bytes, CLOCK_SIZE= 6 clocks, STACK_SIZE= 4 bytes
;
; $CALL SeatTempControl(29)
;	void=(void)
;
; $CALL Seat_OnOff_Check(30)
;	void=(void)
;
; $FUNC SeatTempControl(42)
;	void=(void)
;	CODE SIZE= 178 bytes, CLOCK_SIZE= 139 clocks, STACK_SIZE= 2 bytes
;
; $FUNC Seat_OnOff_Check(101)
;	void=(void)
;	CODE SIZE= 132 bytes, CLOCK_SIZE= 90 clocks, STACK_SIZE= 10 bytes
;
; $CALL lib_itti3(115)
;	void=(pointer:ax, int:[sp+4])

; Target chip : R5F100LE
; Device file : V1.14 
