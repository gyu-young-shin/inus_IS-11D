/*******************************************************************************
* DISCLAIMER                                                                   *
* This software is supplied by Renesas Electronics Corporation and is only     *
* intended for use with Renesas products. No other uses are authorized. This   *
* software is owned by Renesas Electronics Corporation and is protected under  *
* all applicable laws, including copyright laws.                               *
* THIS SOFTWARE IS PROVIDED "AS IS" AND RENESAS MAKES NO WARRANTIES REGARDING  *
* THIS SOFTWARE, WHETHER EXPRESS, IMPLIED OR STATUTORY, INCLUDING BUT NOT      *
* LIMITED TO WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE   *
* AND NON-INFRINGEMENT. ALL SUCH WARRANTIES ARE EXPRESSLY DISCLAIMED.          *
* TO THE MAXIMUM EXTENT PERMITTED NOT PROHIBITED BY LAW, NEITHER RENESAS       *
* ELECTRONICS CORPORATION NOR ANY OF ITS AFFILIATED COMPANIES SHALL BE LIABLE  *
* FOR ANY DIRECT, INDIRECT, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES FOR   *
* ANY REASON RELATED TO THIS SOFTWARE, EVEN IF RENESAS OR ITS AFFILIATES HAVE  *
* BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.                             *
* Renesas reserves the right, without notice, to make changes to this software *
* and to discontinue the availability of this software. By using this software,*
* you agree to the additional terms and conditions found by accessing the      *
* following link:                                                              *
* http://www.renesas.com/disclaimer                                            *
*                                                                              *
* Copyright (C) 2013 Renesas Electronics Corporation. All rights reserved.     *
*******************************************************************************/
/*******************************************************************************
* File Name     : r_eel_sample_c.c                                                   *
* Version       : 1.00                                                         *
* Device(s)     : RL78/G13   ( R5F100LEA )                                     *
* Tool-Chain    : CubeSuite+ ( V2.00 )                                         *
* OS            : none                                                         *
* H/W Platform  : QB-R5F100LE-TB                                               *
* Description   : This is the EEL sample code.                                 *
* Operation     :                                                              *
* Limitations   :                                                              *
*******************************************************************************/
/*******************************************************************************
* History       : Version Description                                          *
*               : 05.31.2013 1.00 First Releases                               *
*******************************************************************************/

/******************************************************************************
 Expanded function
******************************************************************************/
#pragma sfr                          /* declare sfr area                     */
#pragma DI                           /* declare disable interrupt function   */
#pragma EI                           /* declare enable interrupt function    */
#pragma NOP                          /* declare CPU control instruction(NOP) */


/******************************************************************************
 Interrupt function
******************************************************************************/

/******************************************************************************
 Include <System Includes>, "Project Includes"
******************************************************************************/
/* Header file for standard Library */
#include "header.h"  						/* for include header file	*/
#include <string.h>             

/******************************************************************************
 Macro definitions
******************************************************************************/

#define SAM_WRITE_SIZE 10   /* Declare write data size */

/*==============================================================================*/
/* Function name : main                                                         */
/* IN            : void                                                         */
/* OUT           : void                                                         */
/* Description   : Main function                                                */
/* Date          : 05,31,2013                                                   */
/*==============================================================================*/

void	EEL_BusyCheck(void);
void	EEL_init(void);
void	EEL_Write(char ID ,char Data);
void	EEL_Read(char ID);
void 	EEL_Stop(void);

/* Definition of variables */
 eel_request_t   dtyEelReq;
 eel_u08         dubWriteBuffer[ SAM_WRITE_SIZE ];
 eel_u08         dubReadBuffer[ SAM_WRITE_SIZE ];
 fdl_status_t    fdlStatus = 0; 
	


void	EEL_BusyCheck(void)
{
    EEL_Execute( &dtyEelReq ); 
    
    /* Wait of command processing end */
    while( dtyEelReq.status_enu == EEL_BUSY )
    {
         EEL_Handler(); /* Check of command end */
    }	
}
 
 
void	EEL_init(void)
{
   /* Initialize EEL requester */
    dtyEelReq.address_pu08   = 0;
    dtyEelReq.identifier_u08 = 0;
    dtyEelReq.command_enu    = 0;
    dtyEelReq.status_enu     = 0;
    
    /*== EEL / uninitialized =*/
    /***************************************************************************/
    /* FDL initialization processing                                           */
    /***************************************************************************/
    /* Initialize FDL parameters */

	fdlStatus = FDL_Init( &fdl_descriptor_str );
    if( fdlStatus != FDL_OK )	
	{
		return;		/* CONFIGURATION err(#define or oco )*/	
	}
	

    FDL_Open();
	

    dtyEelReq.status_enu = EEL_Init();
    if( dtyEelReq.status_enu != EEL_OK )	
	{
		return;		/* CONFIGURATION err(#define or oco )*/	
	
	}	
	
		
   EEL_Open();	

     /*== ->  EEL / opened -> ( Change EEL state ) ===============*/
            /***************************************************************************/
            /* EEL execution start processing ( state : EEL / opened -> EEL / started )*/
            /***************************************************************************/
	
   do {
	 /* Set parameter of EEL_CMD_STARTUP command   */
	   dtyEelReq.command_enu = EEL_CMD_STARTUP;
		EEL_BusyCheck();
 
		
	/* EEPROM emulation block inconsistency error */
        if( dtyEelReq.status_enu == EEL_ERR_POOL_INCONSISTENT )
        {
	   /* Set parameter of EEL_CMD_FORMAT command   */
            dtyEelReq.command_enu = EEL_CMD_FORMAT;
  		    EEL_BusyCheck();          
        }
	
	/* If EEL_CMD_FORMAT command is successful,       */
        /* re-execute EEL_CMD_STARTUP command.            */
		
    } while( ( dtyEelReq.command_enu == EEL_CMD_FORMAT ) &&
             ( dtyEelReq.status_enu  == EEL_OK         )  );   
}
 
 
void	EEL_Write(char ID, char Data)
{
	do {
	/**************************/
        /* data write processing  */
        /**************************/
        /* Set of write data */
        dubWriteBuffer[0] = Data;
 
        /* Set parameter of EEL_CMD_WRITE command */
        dtyEelReq.address_pu08   = dubWriteBuffer; 
        dtyEelReq.identifier_u08 = ID; 
        dtyEelReq.command_enu    = EEL_CMD_WRITE;
 
		EEL_BusyCheck();
       
         /* Pool full error */
        if (dtyEelReq.status_enu == EEL_ERR_POOL_FULL)
        {
           /* Set parameter of EEL_CMD_REFRESH command */
            dtyEelReq.command_enu    = EEL_CMD_REFRESH;
            EEL_BusyCheck();
        }

    /* If EEL_CMD_REFRESH command is  successful, */
    /* re-execute EEL_CMD_WRITE command..         */
    } while( ( dtyEelReq.command_enu == EEL_CMD_REFRESH ) &&
             ( dtyEelReq.status_enu  == EEL_OK          )  );
}

void	EEL_Read(char ID)
{
    /************************/
    /* data read processing */
    /************************/
    /* Definition for loop variables*/
 
    dtyEelReq.address_pu08   = dubReadBuffer;
    dtyEelReq.identifier_u08 = ID;
    dtyEelReq.command_enu    = EEL_CMD_READ;
	    
    EEL_BusyCheck();
	
	SetData[ID] = *dtyEelReq.address_pu08;				//	Data Read
}

void	EEL_Stop(void)
{
	dtyEelReq.command_enu = EEL_CMD_SHUTDOWN;
	EEL_BusyCheck();  
	
    EEL_Close();
 	FDL_Close();
}
