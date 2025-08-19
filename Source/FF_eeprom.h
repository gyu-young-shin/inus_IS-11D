/*******************************************************************************
* Copyright(C) 2010, 2011 Renesas Electronics Corporation
********************************************************************************
**	SYSTEM명		:	IS-11D_Project
**	모델명		:	IS-11D_Project
**	업체명		:	The inus
**	Device		:	R5F100LE, ROM:64K, RAM:4KB, Dataflash: 4KB
**	Compiler	:	CA78K0R V1.71
**	kick up		:	2021. 12. 01 (수)
*******************************************************************************/
#ifdef	EEPROM_C
	#define	EXTERN
	#define	GLOBAL_VARIABLE_DEFINE
#else
	#define	EXTERN extern
#endif

/*==============================================================================================*/
/* unsigned type definitions                                                                    */
/*==============================================================================================*/
typedef unsigned char                       eel_u08;
typedef unsigned int                        eel_u16;
typedef unsigned long int                   eel_u32;

/*==============================================================================================*/
/* global type definitions                                                                      */
/*==============================================================================================*/
/* EEL command set  */
typedef enum  {                                             /* ---------------------------------------------------- */
                EEL_CMD_UNDEFINED         = (0x00 | 0x00),  /* 0x00, undefined command (initial value)              */
                EEL_CMD_STARTUP           = (0x00 | 0x01),  /* 0x01, plausibility check of the EEL data and driver  */
                EEL_CMD_WRITE             = (0x00 | 0x02),  /* 0x02, creates a new instance of EEL variable         */
                EEL_CMD_READ              = (0x00 | 0x03),  /* 0x03, reads last instance of the EEL variable        */
                EEL_CMD_REFRESH           = (0x00 | 0x04),  /* 0x04, copy all last instances into a new active block*/
                EEL_CMD_VERIFY            = (0x00 | 0x05),  /* 0x05, verifies electrically byte by byte the         */
                                                            /*       complete active block                          */
                EEL_CMD_FORMAT            = (0x00 | 0x06),  /* 0x06, format the EEL pool, all instances are lost    */
                EEL_CMD_SHUTDOWN          = (0x00 | 0x07)   /* 0x07, deactivates the EEL in secure state            */
              } eel_command_t;                              /* ---------------------------------------------------- */

/* type of the EEL driver operation status */
typedef enum  {                                             /* ---------------------------------------------------- */
                EEL_DRIVER_PASSIVE        = (0x00 | 0x00),  /* 0x00, when library is not yet started                */
                EEL_DRIVER_IDLE           = (0x30 | 0x01),  /* 0x31, no command is being executed                   */
                EEL_DRIVER_BUSY           = (0x30 | 0x02)   /* 0x32, any command is just being executed             */
              } eel_driver_status_t;                        /* ---------------------------------------------------- */

/* EEL status set  */
typedef enum  {                                             /* ---------------------------------------------------- */
                EEL_OK                    = (0x00 | 0x00),  /* 0x00, no error occurred                              */
                EEL_BUSY                  = (0x00 | 0x01),  /* 0x01, request is under processing                    */
                EEL_ERR_CONFIGURATION     = (0x80 | 0x02),  /* 0x82, bad FDL or EEL configuration                   */
                EEL_ERR_INITIALIZATION    = (0x80 | 0x03),  /* 0x83, EEL_Init(), EEL_Open missed                    */
                EEL_ERR_ACCESS_LOCKED     = (0x80 | 0x04),  /* 0x84, STARTUP missing or fatal operation error       */
                EEL_ERR_PARAMETER         = (0x80 | 0x05),  /* 0x85, wrong parameter (wrong command or identifier)  */
                EEL_ERR_VERIFY            = (0x80 | 0x06),  /* 0x86, verify error on any byte in active block       */
                EEL_ERR_REJECTED          = (0x80 | 0x07),  /* 0x87, another request already under processing       */
                EEL_ERR_NO_INSTANCE       = (0x80 | 0x08),  /* 0x88, no instance found (variable never written)     */
                EEL_ERR_POOL_FULL         = (0x80 | 0x09),  /* 0x89, no space for writing data                      */
                EEL_ERR_POOL_INCONSISTENT = (0x80 | 0x0A),  /* 0x8A, no active block found within EEL-pool          */
                EEL_ERR_POOL_EXHAUSTED    = (0x80 | 0x0B),  /* 0x8B, EEL pool to small for correct operation        */
                EEL_ERR_INTERNAL          = (0x80 | 0x0C)   /* 0x8C, internal error (should never occur)            */
              } eel_status_t;                               /* ---------------------------------------------------- */

/* EEL request type */
typedef struct {                                            /* ---------------------------------------------------- */
                  __near eel_u08*       address_pu08;       /* 2, r/w, source/destination RAM-address               */
                         eel_u08        identifier_u08;     /* 1, w,   variable identifier                          */
                         eel_command_t  command_enu;        /* 1, w,   command has to be processed                  */
                         eel_status_t   status_enu;         /* 1, r,   error code after command execution           */
                } eel_request_t;                            /* ---------------------------------------------------- */
                                                            /* 5 bytes in total                                     */
/*==============================================================================================*/
/* unsigned type definitions                                                                    */
/*==============================================================================================*/
typedef unsigned char                       fdl_u08;
typedef unsigned int                        fdl_u16;
typedef unsigned long int                   fdl_u32;


/*==============================================================================================*/
/* global constant definitions                                                                  */
/*==============================================================================================*/



/*==============================================================================================*/
/* global type definitions                                                                      */
/*==============================================================================================*/


/* FDL command code set */
typedef enum
{                                                         /* ---------------------------------------------- */
            FDL_CMD_READ_BYTES          = (0x00),         /* 0x00, reads data from flash memory             */
            FDL_CMD_IVERIFY_BYTES       = (0x01),         /* 0x01, verifies data if flash content is stable */
            FDL_CMD_BLANKCHECK_BYTES    = (0x02),         /* 0x02, checks if flash content is blank         */
            FDL_CMD_WRITE_BYTES         = (0x03),         /* 0x03, writes data into flash memory            */
            FDL_CMD_ERASE_BLOCK         = (0x04)          /* 0x04, erases one flash block                   */
} fdl_command_t;                                          /* ---------------------------------------------- */



/* FDL error code set */
typedef enum
{
            /* operation related status               */  /* ---------------------------------------------- */
            FDL_OK                      = (0x00),         /* 0x00, command finished without problems        */
            FDL_BUSY                    = (0xFF),         /* 0xFF, command is being processed               */
            FDL_ERR_INITIALIZATION      = (0x02),         /* 0x02, FDL_Init()/FDL_Open() missing            */
            FDL_ERR_REJECTED            = (0x03),         /* 0x03, request could not be accepted            */
            FDL_ERR_ABORTED             = (0x04),         /* 0x04, block oriented command has been aborted  */
            FDL_ERR_PARAMETER           = (0x05),         /* 0x05, parameter error                          */
            FDL_ERR_STANDBY             = (0x06),         /* 0x06, FDL_WakeUp missing                       */
            /* flash access related status            */  /* ---------------------------------------------- */
            FDL_ERR_ERASE               = (0x1A),         /* 0x1A, erase error                              */
            FDL_ERR_BLANK_VERIFY        = (0x1B),         /* 0x1B, blank(MRG12)-, verify(MRG01/MRG12)-error */
            FDL_ERR_WRITE               = (0x1C),         /* 0x1C, write error                              */
            /* configuration error related status     */  /* ---------------------------------------------- */
            FDL_ERR_CONFIGURATION       = (0x01)          /* 0x01, pool or frequency configuration wrong    */
} fdl_status_t;                                           /* ---------------------------------------------- */


/* FDL request type (base type for any FDL access) */
typedef struct
{                                                         /* ---------------------------------------------- */
            fdl_u16         index_u16;                    /* 2, W, virt. byte/block index inside FDL-pool   */
    __near  fdl_u08*        data_pu08;                    /* 2, W, pointer to the 1'st byte of data buffer  */
            fdl_u16         bytecount_u16;                /* 2, W, number of bytes to be transferred        */
            fdl_command_t   command_enu;                  /* 1, W, command code                             */
            fdl_status_t    status_enu;                   /* 1, R, status code                              */
} fdl_request_t;                                          /*------------------------------------------------*/
                                                          /* 8 bytes in total                               */
                                                          /*------------------------------------------------*/


/* FDL descriptor type */
typedef struct
{                                                         /* ---------------------------------------------- */
            fdl_u16         eel_pool_bytes_u16;           /* 2, EEL-pool, size expressed in bytes           */
            fdl_u16         fdl_pool_bytes_u16;           /* 2, FDL-pool, size expressed in bytes           */
            fdl_u16         fdl_delay_u16;                /* 2, delay based on configured frequency         */
            fdl_u08         eel_pool_blocks_u08;          /* 1, EEL-pool, size expressed in blocks          */
            fdl_u08         fdl_pool_blocks_u08;          /* 1, FDL-pool, size expressed in blocks          */
            fdl_u08         fx_MHz_u08;                   /* 1, system frequency expressed in MHz           */
            fdl_u08         wide_voltage_mode_u08;        /* 1, programming voltage mode ( full/wide )      */
} fdl_descriptor_t;                                       /*------------------------------------------------*/
                                                          /* 10 bytes in total                              */
/*==============================================================================================*/
/* type definition plausibility check                                                           */
/*==============================================================================================*/

/* The following checks are implemented in order to check the correct size of the FDL type      */
/* definitions at compile time. In case of a compilation error in the following lines, please   */
/* check your compiler options for enumeration types and structures and contact your local      */
/* support, if necessary.                                                                       */

#define R_FDLT02_ASSERT_CONCAT_(a, b) a##b
#define R_FDLT02_ASSERT_CONCAT(a, b) R_FDLT02_ASSERT_CONCAT_(a, b)
#define R_FDLT02_STATIC_ASSERT(e) enum { R_FDLT02_ASSERT_CONCAT(R_FDLT02_ASSERT_LINE_, __LINE__) = 1/(!!(e)) }


/* assertion if unsigned data type size is not correct, please evaluate compiler settings for integer types */
R_FDLT02_STATIC_ASSERT(sizeof(fdl_u08)==1);
R_FDLT02_STATIC_ASSERT(sizeof(fdl_u16)==2);
R_FDLT02_STATIC_ASSERT(sizeof(fdl_u32)==4);

/* assertion if enumeration type size is not correct, please evaluate compiler settings for enumeration types */
R_FDLT02_STATIC_ASSERT(sizeof(fdl_command_t)==1);
R_FDLT02_STATIC_ASSERT(sizeof(fdl_status_t)==1);

/* assertion if structure type size is not correct, please evaluate compiler settings for structure types */
R_FDLT02_STATIC_ASSERT(sizeof(fdl_request_t)==8);
R_FDLT02_STATIC_ASSERT(sizeof(fdl_descriptor_t)==10);


EXTERN void Eeprom_Init(void);
EXTERN void Eeprom_Control(void);

/*******************************************************************************
 * Function name:  EEL_Init
 ******************************************************************************/
/**
 * Initialization of the EEPROM Emulation Library (EEL).
 *
 * @return         eel_status_t - Initialization status
 */
/******************************************************************************/
extern eel_status_t __far EEL_Init(void);

/*******************************************************************************
 * Function name:  EEL_Open
 ******************************************************************************/
/**
 * Activate the EEL environment.
 */
/******************************************************************************/
extern void __far EEL_Open(void);

/*******************************************************************************
 * Function name:  EEL_Close
 ******************************************************************************/
/**
 * Deactivate the EEL environment.
 *
 */
/******************************************************************************/
extern void __far EEL_Close(void);

/*******************************************************************************
 * Function name:  EEL_Execute
 ******************************************************************************/
/**
 * Starting of execution of the corresponding EEL request.
 *
 * @param[in,out]   request_pstr - Pointer to the EEL request variable
 */
/******************************************************************************/
extern void __far EEL_Execute(__near eel_request_t* request_pstr);

/*******************************************************************************
 * Function name:  EEL_Handler
 ******************************************************************************/
/**
 * This function takes care for the execution of the running command
 *
 */
/******************************************************************************/
extern void __far EEL_Handler(void);

/*******************************************************************************
 * Function name:  EEL_GetDriverStatus
 ******************************************************************************/
/**
 * This function provides the internal status of the EEL.
 *
 * @param[in,out]   eel_driver_status_penu - modified data
 */
/******************************************************************************/
extern void __far EEL_GetDriverStatus(__near eel_driver_status_t* eel_driver_status_penu);

/*******************************************************************************
 * Function name:  EEL_GetSpace
 ******************************************************************************/
/**
 * Provides the currently available space inside the active block.
 *
 * @param[in,out]   __near eel_u16* - address of the space variable
 * @return          eel_status_t    - Return status of the function.
 */
/******************************************************************************/
extern eel_status_t __far EEL_GetSpace(__near eel_u16* space_pu16);

/*******************************************************************************
 * Function name:  EEL_GetVersionString
 ******************************************************************************/
/**
 * This function returns the pointer to the "zero-terminated" version string.
 *
 * @return          __far  eel_u08* - address of the version string
 */
/******************************************************************************/
extern __far eel_u08* __far EEL_GetVersionString(void);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      Initialization of the Flash Data Library.                                                       */
/*                Several checks are performed during the initialization:                                         */
/*                - plausibility check of the pool configuration                                                  */
/*                - frequency parameter check against supported device-specific range                             */
/*                - initialization of all internal variables                                                      */
/*                - initialization of the flash firmware                                                          */
/*                - configuration of HOCO                                                                         */
/*                After initialization the FDL remains passive.                                                   */
/*                FDL_Open() has to be executed to open access to the FDL pool.                                   */
/*  Input:        &descriptor_pstr far pointer to the descriptor                                                  */
/*  Output:       -                                                                                               */
/*  Return:       status: configuration related error code                                                        */
/*                - FDL_OK:                 initialization done without problems                                  */
/*                - FDL_ERR_CONFIGURATION:  FDL pool-configuration error or HOCO isn't started                    */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  fdl_status_t  __far FDL_Init(const __far fdl_descriptor_t* descriptor_pstr);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      Enable data flash access.                                                                       */
/*                Pre-condition: The initialization must be done before however no check is performed here.       */
/*                If FDL is not yet initialized, FDL_Open() has no functionality.                                 */
/*  Input:        -                                                                                               */
/*  Output:       -                                                                                               */
/*  Return:       -                                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  void  __far FDL_Open(void);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      Disable data flash access.                                                                      */
/*                Pre-condition: The initialization of the library must "opened" by the function FDL_Open.        */
/*                If FDL is not yet "opened", the FDL_Close() has no functionality.                               */
/*                If any firmware command is just executed, FDL_Close will stop it by FW command first.           */
/*                After that the flash clock is switched OFF.                                                     */
/*  Input:        -                                                                                               */
/*  Output:       -                                                                                               */
/*  Return:       -                                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  void  __far FDL_Close(void);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      Initiating execution of the FDL request related to the FDL pool part only.                      */
/*                The corresponding request variable has to be parameterized before.                              */
/*                                                                                                                */
/*                my_request->index_u16        :   byte-index or block-number within FDL-pool                     */
/*                my_request->data_pu08        :   start address of the RAM data that should be read/written      */
/*                my_request->bytecount_u16    :   number of bytes has to be passed in case of byte               */
/*                                                 oriented commands                                              */
/*                my_request->command_enu      :   command code                                                   */
/*                my_request->status_enu       :   request status                                                 */
/*                                                                                                                */
/*  Input:        &my_request_pstr - pointer to FDL request variable                                              */
/*  Output:       status inside the request variable                                                              */
/*  Return:       -                                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  void  __far FDL_Execute(__near fdl_request_t* request_pstr);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      Continuation and status update of requests being under execution.                               */
/*                When no FDL request is being executed, this function has no functionality (idle).               */
/*  Input:        -                                                                                               */
/*  Output:       Status inside the request variable for command executed via FDL_Execute                         */
/*  Return:       -                                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  void  __far FDL_Handler(void);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      This function aborts immediately a potentially running block command (ERASE) independent        */
/*                of the affected pool.                                                                           */
/*  Input:        -                                                                                               */
/*  Output:       -                                                                                               */
/*  Return:       status: configuration related error code                                                        */
/*                - FDL_OK:                 Either no command is running or erase has been aborted.               */
/*                - FDL_BUSY:               Byte oriented command is still running.                               */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  fdl_status_t  __far FDL_Abort(void);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      This function stops the clock of the data flash and enters the library into StandBy mode.       */
/*                Note :  It is not allowed to call any FDL function other than FDL_WakeUp when FDL is in         */
/*                        StandBy mode.                                                                           */
/*  Input:        -                                                                                               */
/*  Output:       -                                                                                               */
/*  Return:       status: configuration related error code                                                        */
/*                - FDL_OK:                 FDL entered StandBy mode.                                             */
/*                - FDL_BUSY:               Any command is still running.                                         */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  fdl_status_t  __far FDL_StandBy(void);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      Continuation and status update of requests being under execution.                               */
/*                When no FDL request is being executed, this function has no functionality (idle).               */
/*  Input:        -                                                                                               */
/*  Output:       -                                                                                               */
/*  Return:       status: configuration related error code                                                        */
/*                - FDL_OK:                 FDL is up and running.                                                */
/*                - FDL_ERR_REJECTED:       WakeUp cannot be performed.                                           */
/*                                          REASON: Library isn't in StandBy mode.                                */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  fdl_status_t  __far FDL_WakeUp(void);

/* ---------------------------------------------------------------------------------------------------------------*/
/*  Block type:   standard function                                                                               */
/* ---------------------------------------------------------------------------------------------------------------*/
/*  Purpose:      Returns the start address of the library version string                                         */
/*                                                                                                                */
/*  Input:        -                                                                                               */
/*  Output:       -                                                                                               */
/*  Return:       starting address of the zero-terminated version string                                          */
/* ---------------------------------------------------------------------------------------------------------------*/
extern  __far fdl_u08* __far FDL_GetVersionString(void);

/*==============================================================================================*/
/* constant definitions   (USER CONFIGURABLE PART)                                              */
/*==============================================================================================*/

/* specifies the number of abstract variables the EEL should handle           */
//#define   EEL_VAR_NO                    8
//#define   EEL_VAR_NO                    10
#define   EEL_VAR_NO                    16
enum{
	Z_eep_block_00 = 0,					//미사용
	Z_eep_block_01 = 1,					//Block 1
	Z_eep_block_02,	
	Z_eep_block_03,	
	Z_eep_block_04,	
	Z_eep_block_05,
	Z_eep_block_06,
	Z_eep_block_07,
	Z_eep_block_08,
	Z_eep_block_09,
	Z_eep_block_10,
	Z_eep_block_11,
	Z_eep_block_12,
	Z_eep_block_13,
	Z_eep_block_14,
	Z_eep_block_15,
	Z_eep_block_16,						//미사용
};

/* EEPROM 초기화 값 설정 */

#define	Z_eep_block_00_Init  			(0b00000000)			//Block 0 미사용
#define	Z_eep_block_01_Init  			(0b00000000)			//Block 1
#define	Z_eep_block_02_Init	 			(0x80)					//Block 2	(부저온)
#define	Z_eep_block_03_Init	 			(0x22)					//Block 3	(수압 3단, 노즐 3단)
#define	Z_eep_block_04_Init	 			(0x22)					//Block 4	(수압 3단, 노즐 3단)
#define	Z_eep_block_05_Init 			(0x22)					//Block 5	(수압 3단, 노즐 3단)
#define	Z_eep_block_06_Init 			(0b10000000)			//Block 6	
#define	Z_eep_block_07_Init 			(0x35)					//Block 7	(일단, 0단)
#define	Z_eep_block_08_Init 			(0b01000000)			//Block 8
#define	Z_eep_block_09_Init 			(0b10000000)			//Block 9
#define	Z_eep_block_10_Init 			(0b00000000)			//Block 10
#define	Z_eep_block_11_Init 			(0b00100000)			//Block 11
#define	Z_eep_block_12_Init 			(0b00010000)			//Block 12
#define	Z_eep_block_13_Init 			(0b00001000)			//Block 13
#define	Z_eep_block_14_Init 			(0b00000100)			//Block 14
#define	Z_eep_block_15_Init 			(0b00000010)			//Block 15
#define	Z_eep_block_16_Init 			(0b00000010)			//Block 16 미사용

/* type definitions     */
/* ----------------     */
typedef   eel_u08   type_A[1];										//	Block 1
typedef   eel_u08   type_B[1];										//	Block 2
typedef   eel_u08   type_C[1];										//	Block 3
typedef   eel_u08   type_D[1];										//	Block 4
typedef   eel_u08   type_E[1];										//	Block 5
typedef   eel_u08   type_F[1];										//	Block 6
typedef   eel_u08   type_G[1];										//	Block 7
typedef   eel_u08   type_H[1];										//	Block 8
typedef   eel_u08   type_I[1];										//	Block 9
typedef   eel_u08   type_J[1];										//	Block 10
typedef   eel_u08   type_K[1];										//	Block 11
typedef   eel_u08   type_L[1];										//	Block 12
typedef   eel_u08   type_M[1];										//	Block 13
typedef   eel_u08   type_N[1];										//	Block 14
typedef   eel_u08   type_X[1];										//	Block 15
typedef   eel_u08   type_Z[1];										//	Block 16

/* specify the CPU frequency in [Hz]                                                              */
#define   FDL_SYSTEM_FREQUENCY      32000000

/* programming voltage mode                                                                       */
/* #define   FDL_WIDE_VOLTAGE_MODE  */

/* specify the size of the FDL pool expressed in number of blocks                                 */
#define   FDL_POOL_BLOCKS               0

/* specify the size of the EEL pool inside the FDL pool expressed in blocks (min. value is 2)     */
#define   EEL_POOL_BLOCKS               4

/* external reference to descriptor */
extern    __far const fdl_descriptor_t  fdl_descriptor_str;

/*------ Eeprom library ------*/
extern void eep_exe_busy_wait(void);
extern void EEL_init(void);
extern void EEL_Write(char ID,char Data);
extern void EEL_Read(char ID);
extern void EEL_Stop();

EXTERN void Eeprom_Block1(void);
EXTERN void Eeprom_Block2(void);
EXTERN void Eeprom_Block3(void);
EXTERN void Eeprom_Block4(void);
EXTERN void Eeprom_Block5(void);
EXTERN void Eeprom_Block6(void);
EXTERN void Eeprom_Block7(void);
EXTERN void Eeprom_Block10_14(void);
EXTERN void Eeprom_Block15(void);

#define ZT_EepOper						(60)
//EXTERN BYTE_BIT F_EEPROM;
//	#define F_60MinCehck	(F_EEPROM.Bit.b0)

const static u8_t DT_EepBlockInit[] = 
{
	Z_eep_block_00_Init, Z_eep_block_01_Init, Z_eep_block_02_Init, Z_eep_block_03_Init,	Z_eep_block_04_Init,
	Z_eep_block_05_Init, Z_eep_block_06_Init, Z_eep_block_07_Init, Z_eep_block_08_Init,	Z_eep_block_09_Init,
	Z_eep_block_10_Init, Z_eep_block_11_Init, Z_eep_block_12_Init, Z_eep_block_13_Init,	Z_eep_block_14_Init,
	Z_eep_block_15_Init, Z_eep_block_16_Init,
};

EXTERN u8_t SetData[EEL_VAR_NO];
EXTERN u8_t T_EepOper;
EXTERN u8_t T_EepBlock2;
EXTERN u8_t T_EepBlock3;
EXTERN u8_t T_EepBlock4;
EXTERN u8_t T_EepBlock5;
EXTERN u8_t T_EepBlock7;

/*=============================================================================*/
#undef	EXTERN
#undef	GLOBAL_VARIABLE_DEFINE
/*=============================================================================*/