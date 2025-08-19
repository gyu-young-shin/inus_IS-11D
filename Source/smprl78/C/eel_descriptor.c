/*******************************************************************************
* Library       : EEPROM Emulation Library (T02)
*
* File Name     : $Source: eel_descriptor.c $
* Lib. Version  : $RL78_EEL_LIB_VERSION_T02: V1.00 $
* Mod. Revision : $Revision: 1.8 $
* Mod. Date     : $Date: 2012/10/26 16:28:20JST $
* Device(s)     : RL78
* Description   : contains the user defined EEL-variable descriptor
*******************************************************************************
* DISCLAIMER
* This software is supplied by Renesas Electronics Corporation and is only
* intended for use with Renesas products. No other uses are authorized. This
* software is owned by Renesas Electronics Corporation and is protected under
* all applicable laws, including copyright laws.
* THIS SOFTWARE IS PROVIDED "AS IS" AND RENESAS MAKES NO WARRANTIES REGARDING
* THIS SOFTWARE, WHETHER EXPRESS, IMPLIED OR STATUTORY, INCLUDING BUT NOT
* LIMITED TO WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE
* AND NON-INFRINGEMENT. ALL SUCH WARRANTIES ARE EXPRESSLY DISCLAIMED.
* TO THE MAXIMUM EXTENT PERMITTED NOT PROHIBITED BY LAW, NEITHER RENESAS
* ELECTRONICS CORPORATION NOR ANY OF ITS AFFILIATED COMPANIES SHALL BE LIABLE
* FOR ANY DIRECT, INDIRECT, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES FOR
* ANY REASON RELATED TO THIS SOFTWARE, EVEN IF RENESAS OR ITS AFFILIATES HAVE
* BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.
* Renesas reserves the right, without notice, to make changes to this software
* and to discontinue the availability of this software. By using this software,
* you agree to the additional terms and conditions found by accessing the
* following link:
* http://www.renesas.com/disclaimer
*
* Copyright (C) 2012 Renesas Electronics Corporation. All rights reserved.
*******************************************************************************/



/*==============================================================================================*/
/* compiler settings                                                                            */
/*==============================================================================================*/
#pragma name EEL_DESCRIPTOR
#pragma sfr

#pragma section @@CNSTL EEL_CNST



/*==============================================================================================*/
/* include files list                                                                           */
/*==============================================================================================*/
#include "header.h"  						/* for include header file	*/


/*********************************************************************************************************/
/*******                                                                                           *******/
/*******      B E G I N    O F    C U S T O M I Z A B L E    D E C L A R A T I O N    A R E A      *******/
/*******                                                                                           *******/
/*********************************************************************************************************/

__far const eel_u08 eel_descriptor[EEL_VAR_NO+2] =
{
  (eel_u08)(EEL_VAR_NO),      /* variable count   	 */  \
  (eel_u08)(sizeof(type_A)),  /* Block=1             */  \
  (eel_u08)(sizeof(type_B)),  /* Block=2             */  \
  (eel_u08)(sizeof(type_C)),  /* Block=3             */  \
  (eel_u08)(sizeof(type_D)),  /* Block=4             */  \
  (eel_u08)(sizeof(type_E)),  /* Block=5             */  \
  (eel_u08)(sizeof(type_F)),  /* Block=6             */  \
  (eel_u08)(sizeof(type_G)),  /* Block=7             */  \
  (eel_u08)(sizeof(type_H)),  /* Block=8             */  \
  (eel_u08)(sizeof(type_I)),  /* Block=9             */  \
  (eel_u08)(sizeof(type_J)),  /* Block=10             */  \
  (eel_u08)(sizeof(type_K)),  /* Block=11             */  \
  (eel_u08)(sizeof(type_L)),  /* Block=12             */  \
  (eel_u08)(sizeof(type_M)),  /* Block=13             */  \
  (eel_u08)(sizeof(type_N)),  /* Block=14             */  \
  (eel_u08)(sizeof(type_X)),  /* Block=15             */  \
  (eel_u08)(sizeof(type_Z)),  /* Block=16             */ \
  (eel_u08)(0x00),            /* zero terminator  */  \
};

/*********************************************************************************************************/
/*******                                                                                           *******/
/*******      E N D    O F    C U S T O M I Z A B L E    D E C L A R A T I O N    A R E A          *******/
/*******                                                                                           *******/
/*********************************************************************************************************/




/*********************************************************************************************************/
/*******                                                                                           *******/
/*******      B E G I N    O F    U N T O U C H A B L E     D E C L A R A T I O N    A R E A       *******/
/*******                                                                                           *******/
/*********************************************************************************************************/
__far const eel_u08   eel_internal_cfg_cau08[]     = {0x40};
/*********************************************************************************************************/
/*******                                                                                           *******/
/*******      E N D    O F    U N T O U C H A B L E     D E C L A R A T I O N    A R E A           *******/
/*******                                                                                           *******/
/*********************************************************************************************************/

