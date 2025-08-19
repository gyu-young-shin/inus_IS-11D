; Copyright(c) 2006-2010 Renesas Electronics Corporation
; RENESAS ELECTRONICS CONFIDENTIAL AND PROPRIETARY.
; This program must be used solely for the purpose for which
; it was furnished by Renesas Electronics Corporation. No part of this
; program may be reproduced or disclosed to others, in any
; form, without the prior written permission of Renesas Electronics
; Corporation.
;-------------------------------------
;
;-------------------------------------
;ROM BOTTOM AREA
;
$INCLUDE (def.inc)

$_IF(_FLASH)
	NAME	@rome
;
	PUBLIC	E?R_INIT,E?RLINIT,E?R_INIS
	PUBLIC	E?INIT,E?INITL,E?DATA,E?DATAL,E?INIS,E?DATS
;
@ER_INIT	CSEG	UNIT64KP
E?R_INIT:
@ERLINIT	CSEG	UNIT64KP
E?RLINIT:
@ER_INIS	CSEG	UNIT64KP
E?R_INIS:
@EINIT	DSEG	BASEP
E?INIT:
@EINITL	DSEG	UNIT64KP
E?INITL:
@EDATA	DSEG	BASEP
E?DATA:
@EDATAL	DSEG	UNIT64KP
E?DATAL:
@EINIS	DSEG	SADDRP
E?INIS:
@EDATS	DSEG	SADDRP
E?DATS:
$ELSE
	NAME	@rom
;
	PUBLIC	_?R_INIT,_?RLINIT,_?R_INIS
	PUBLIC	_?INIT,_?INITL,_?DATA,_?DATAL,_?INIS,_?DATS
;
@@R_INIT	CSEG	UNIT64KP
_?R_INIT:
@@RLINIT	CSEG	UNIT64KP
_?RLINIT:
@@R_INIS	CSEG	UNIT64KP
_?R_INIS:
@@INIT	DSEG	BASEP
_?INIT:
@@INITL	DSEG	UNIT64KP
_?INITL:
@@DATA	DSEG	BASEP
_?DATA:
@@DATAL	DSEG	UNIT64KP
_?DATAL:
@@INIS	DSEG	SADDRP
_?INIS:
@@DATS	DSEG	SADDRP
_?DATS:
$ENDIF

	END
