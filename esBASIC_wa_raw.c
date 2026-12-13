typedef   signed char       int8;
typedef unsigned char      uint8;
typedef   signed short      int16;
typedef unsigned short     uint16;
typedef   signed int        int32;
typedef unsigned int       uint32;
typedef   signed long long  int64;
typedef unsigned long long uint64;
typedef struct { char *data; int64 len; int64 size; } FBSTRING;
typedef int8 boolean;
struct $6VALUET {
	boolean ISNUM;
	boolean ISBOOL;
	boolean ISCOMPLEX;
	boolean ISRATIONAL;
	int64 RATNUM;
	int64 RATDEN;
	double NUMVAL;
	FBSTRING STRVAL;
	double IMAGVAL;
};
#define __FB_STATIC_ASSERT( expr ) extern int __$fb_structsizecheck[(expr) ? 1 : -1]
__FB_STATIC_ASSERT( sizeof( struct $6VALUET ) == 64 );
struct $16__FB_ARRAYDIMTB$ {
	int64 ELEMENTS;
	int64 LBOUND;
	int64 UBOUND;
};
__FB_STATIC_ASSERT( sizeof( struct $16__FB_ARRAYDIMTB$ ) == 24 );
struct $7FBARRAYI8FBSTRINGE {
	FBSTRING* DATA;
	FBSTRING* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYI8FBSTRINGE ) == 240 );
struct $7FBARRAYIKvE {
	void* DATA;
	void* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYIKvE ) == 240 );
typedef int64 $9TOKENTYPE;
struct $6TOKENT {
	FBSTRING TXT;
	$9TOKENTYPE TYP;
};
__FB_STATIC_ASSERT( sizeof( struct $6TOKENT ) == 32 );
struct $10TOKENLISTT {
	int64 CNT;
	int64 CAPACITY;
	struct $6TOKENT* TOKENS;
};
__FB_STATIC_ASSERT( sizeof( struct $10TOKENLISTT ) == 24 );
typedef int64 $10TOKENIZEST;
struct $9MAPENTRYT {
	FBSTRING KEY;
	FBSTRING VALUE;
	boolean INUSE;
};
__FB_STATIC_ASSERT( sizeof( struct $9MAPENTRYT ) == 56 );
struct $4MAPT {
	struct $9MAPENTRYT* BUCKETS;
	int64 CAPACITY;
	int64 CNT;
};
__FB_STATIC_ASSERT( sizeof( struct $4MAPT ) == 24 );
struct $10ARRAYITEMT {
	FBSTRING NOMBRE;
	boolean ISSTR;
	int64 DIMS;
	int64 LOWERBOUND;
	int64 UPPERBOUND;
	int64 LOWERBOUND2;
	int64 UPPERBOUND2;
	double* NUMDATA;
	FBSTRING* STRDATA;
};
__FB_STATIC_ASSERT( sizeof( struct $10ARRAYITEMT ) == 88 );
struct $10ARRAYLISTT {
	int64 CNT;
	int64 CAPACITY;
	struct $10ARRAYITEMT* ITEMS;
};
__FB_STATIC_ASSERT( sizeof( struct $10ARRAYLISTT ) == 24 );
struct $7FBARRAYIdE {
	double* DATA;
	double* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYIdE ) == 240 );
union $12IEEEDOUBLE64 {
	double D;
	uint64 U;
};
__FB_STATIC_ASSERT( sizeof( union $12IEEEDOUBLE64 ) == 8 );
struct $7FBARRAYIvE {
	void* DATA;
	void* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYIvE ) == 240 );
struct $8FBARRAY1IdE {
	double* DATA;
	double* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[1];
};
__FB_STATIC_ASSERT( sizeof( struct $8FBARRAY1IdE ) == 72 );
struct $9DICTITEMT {
	FBSTRING NOMBRE;
	struct $4MAPT* MAPPTR;
};
__FB_STATIC_ASSERT( sizeof( struct $9DICTITEMT ) == 32 );
struct $9DICTLISTT {
	int64 CNT;
	int64 CAPACITY;
	struct $9DICTITEMT* ITEMS;
};
__FB_STATIC_ASSERT( sizeof( struct $9DICTLISTT ) == 24 );
struct $8FBARRAY1I8FBSTRINGE {
	FBSTRING* DATA;
	FBSTRING* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[1];
};
__FB_STATIC_ASSERT( sizeof( struct $8FBARRAY1I8FBSTRINGE ) == 72 );
#define fb_D2L( value ) ((int64)__builtin_nearbyint( value ))
int32 fb_ArrayRedimEx( struct $7FBARRAYIvE*, uint64, int32, int32, uint64, ... );
int32 fb_ArrayRedimPresvEx( struct $7FBARRAYIvE*, uint64, int32, int32, uint64, ... );
int32 fb_ArrayRedimObj( struct $7FBARRAYIvE*, uint64, void*, void*, uint64, ... );
int32 fb_ArrayRedimPresvObj( struct $7FBARRAYIvE*, uint64, void*, void*, uint64, ... );
void fb_ArrayDestructStr( struct $7FBARRAYIvE* );
int32 fb_ArrayErase( struct $7FBARRAYIvE* );
int32 fb_ArrayEraseObj( struct $7FBARRAYIvE*, void*, void* );
int64 fb_ArrayUBound( struct $7FBARRAYIKvE*, int64 );
int32 fb_Locate( int32, int32, int32, int32, int32 );
void fb_Cls( int32 );
uint32 fb_Color( int32, int32, uint32 );
FBSTRING* fb_Inkey( void );
int32 fb_FileOpen( FBSTRING*, uint32, uint32, uint32, int32, int32 );
int32 fb_FileOpenPipe( FBSTRING*, uint32, uint32, uint32, int32, int32, char* );
int32 fb_FileClose( int32 );
int32 fb_FilePutLarge( int32, int64, void*, uint64 );
int32 fb_FilePutStrLarge( int32, int64, void*, int64 );
int32 fb_FileGetLarge( int32, int64, void*, uint64 );
int32 fb_FileGetStrLarge( int32, int64, void*, int64 );
int64 fb_FileTell( int32 );
int32 fb_FileSeekLarge( int32, int64 );
int32 fb_FileLineInput( int32, void*, int64, int32 );
int32 fb_LineInput( FBSTRING*, void*, int64, int32, int32, int32 );
int32 fb_FileInput( int32 );
int32 fb_InputDouble( double* );
int32 fb_InputString( void*, int64, int32 );
int32 rename( char*, char* );
int32 fb_FileFree( void );
int32 fb_FileEof( int32 );
int32 fb_FileKill( FBSTRING* );
int64 fb_FileSize( int32 );
double pow( double, double );
void fb_Randomize( double, int32 );
double fb_Rnd( float );
int32 fb_SGNDouble( double );
double fb_FIXDouble( double );
double atan2( double, double );
void* malloc( uint64 );
void* calloc( uint64, uint64 );
void* realloc( void*, uint64 );
void free( void* );
void fb_PrintVoid( int32, int32 );
void fb_PrintLongint( int32, int64, int32 );
void fb_PrintULongint( int32, uint64, int32 );
void fb_PrintString( int32, FBSTRING*, int32 );
void fb_PrintTab( int32, int32 );
FBSTRING* fb_StrInit( void*, int64, void*, int64, int32 );
FBSTRING* fb_StrAssign( void*, int64, void*, int64, int32 );
void fb_StrDelete( FBSTRING* );
FBSTRING* fb_StrConcat( FBSTRING*, void*, int64, void*, int64 );
int32 fb_StrCompare( void*, int64, void*, int64 );
FBSTRING* fb_StrConcatAssign( void*, int64, void*, int64, int32 );
FBSTRING* fb_StrAllocTempResult( FBSTRING* );
FBSTRING* fb_StrAllocTempDescZEx( char*, int64 );
FBSTRING* fb_LongintToStr( int64 );
FBSTRING* fb_DoubleToStr( double );
FBSTRING* fb_StrMid( FBSTRING*, int64, int64 );
void fb_StrAssignMid( FBSTRING*, int64, int64, FBSTRING* );
FBSTRING* fb_StrFill2( int64, FBSTRING* );
int64 fb_StrLen( void*, int64 );
uint32 fb_ASC( FBSTRING*, int64 );
FBSTRING* fb_CHR( int32, ... );
int64 fb_StrInstr( int64, FBSTRING*, FBSTRING* );
int64 fb_StrInstrRev( FBSTRING*, FBSTRING*, int64 );
FBSTRING* fb_TRIM( FBSTRING* );
FBSTRING* fb_RTRIM( FBSTRING* );
FBSTRING* fb_LTRIM( FBSTRING* );
void fb_StrSwap( void*, int64, int32, void*, int64, int32 );
double fb_VAL( FBSTRING* );
int64 fb_VALLNG( FBSTRING* );
FBSTRING* fb_HEX_l( uint64 );
FBSTRING* fb_HEXEx_l( uint64, int32 );
FBSTRING* fb_OCT_l( uint64 );
FBSTRING* fb_OCTEx_l( uint64, int32 );
FBSTRING* fb_BIN_l( uint64 );
FBSTRING* fb_BINEx_l( uint64, int32 );
FBSTRING* fb_LEFT( FBSTRING*, int64 );
FBSTRING* fb_RIGHT( FBSTRING*, int64 );
FBSTRING* fb_SPACE( int64 );
FBSTRING* fb_StrLcase2( FBSTRING*, int32 );
FBSTRING* fb_StrUcase2( FBSTRING*, int32 );
void fb_End( int32 );
int32 atexit( void* );
FBSTRING* fb_Command( int32 );
FBSTRING* fb_CurDir( void );
double fb_Timer( void );
FBSTRING* fb_Time( void );
FBSTRING* fb_Date( void );
int32 fb_Shell( FBSTRING* );
FBSTRING* fb_GetEnviron( FBSTRING* );
int32 fb_SetEnviron( FBSTRING* );
void fb_Sleep( int32 );
int32 fb_SleepEx( int32, int32 );
FBSTRING* fb_Dir( FBSTRING*, int32, int32* );
typedef void (*tmp$1)( void* );
void* fb_ThreadCreate( tmp$1, void*, int64 );
void fb_ThreadWait( void* );
void fb_Beep( void );
static void fb_ctor__esBASIC_wa_raw( void ) __attribute__(( constructor ));
int64 PROCFIND_( FBSTRING* );
void EVALERROR_( FBSTRING* );
boolean EVALHASERROR_( void );
FBSTRING* LOADEMBEDDEDCODE( void );
void CREATESTANDALONEEXE( FBSTRING*, FBSTRING* );
static void _ZN6TOKENTaSERKS_( struct $6TOKENT*, struct $6TOKENT* );
static void _ZN9MAPENTRYTaSERKS_( struct $9MAPENTRYT*, struct $9MAPENTRYT* );
static void _ZN6VALUETC1Ev( struct $6VALUET* );
static void _ZN6VALUETaSERKS_( struct $6VALUET*, struct $6VALUET* );
static void _ZN6VALUETC1ERKS_( struct $6VALUET*, struct $6VALUET* );
static void _ZN6VALUETD1Ev( struct $6VALUET* );
static void _ZN10ARRAYITEMTaSERKS_( struct $10ARRAYITEMT*, struct $10ARRAYITEMT* );
static void _ZN9DICTITEMTaSERKS_( struct $9DICTITEMT*, struct $9DICTITEMT* );
struct $7EXPRTYP {
	int64 TYP;
};
__FB_STATIC_ASSERT( sizeof( struct $7EXPRTYP ) == 8 );
struct $10STRINGEXPR {
	struct $7EXPRTYP BBASE;
	FBSTRING VALOR;
};
__FB_STATIC_ASSERT( sizeof( struct $10STRINGEXPR ) == 32 );
static void _ZN10STRINGEXPRaSERKS_( struct $10STRINGEXPR*, struct $10STRINGEXPR* );
struct $7VAREXPR {
	struct $7EXPRTYP BBASE;
	FBSTRING NOMBRE;
};
__FB_STATIC_ASSERT( sizeof( struct $7VAREXPR ) == 32 );
static void _ZN7VAREXPRaSERKS_( struct $7VAREXPR*, struct $7VAREXPR* );
struct $6OPEXPR {
	struct $7EXPRTYP BBASE;
	FBSTRING OPER;
	void* IZDA;
	void* DCHA;
};
__FB_STATIC_ASSERT( sizeof( struct $6OPEXPR ) == 48 );
static void _ZN6OPEXPRaSERKS_( struct $6OPEXPR*, struct $6OPEXPR* );
struct $8FUNCEXPR {
	struct $7EXPRTYP BBASE;
	FBSTRING NOMBRE;
	void** ARGS;
	int64 ARGCNT;
	int64 ARGCAP;
};
__FB_STATIC_ASSERT( sizeof( struct $8FUNCEXPR ) == 56 );
static void _ZN8FUNCEXPRaSERKS_( struct $8FUNCEXPR*, struct $8FUNCEXPR* );
struct $7STMTTYP {
	int64 TYP;
};
__FB_STATIC_ASSERT( sizeof( struct $7STMTTYP ) == 8 );
struct $9INPUTSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING PROMPT;
	FBSTRING VARS[32];
	int64 VARCNT;
	boolean ISLINEINPUT;
	boolean SHOWQUESTION;
	boolean SAMELINE;
	void* FILECHANEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $9INPUTSTMT ) == 824 );
static void _ZN9INPUTSTMTaSERKS_( struct $9INPUTSTMT*, struct $9INPUTSTMT* );
struct $10ASSIGNSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING NOMBRE;
	void* INDEXEXPR;
	void* INDEXEXPR2;
	FBSTRING COMPOUNDOP;
	void* EXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $10ASSIGNSTMT ) == 80 );
static void _ZN10ASSIGNSTMTaSERKS_( struct $10ASSIGNSTMT*, struct $10ASSIGNSTMT* );
struct $16SUBSTRASSIGNSTMT {
	struct $7STMTTYP BBASE;
	int64 FUNCMODE;
	FBSTRING VARNAME;
	void* ARG1EXPR;
	void* ARG2EXPR;
	void* VALEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $16SUBSTRASSIGNSTMT ) == 64 );
static void _ZN16SUBSTRASSIGNSTMTaSERKS_( struct $16SUBSTRASSIGNSTMT*, struct $16SUBSTRASSIGNSTMT* );
struct $8GOTOSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING LABEL;
};
__FB_STATIC_ASSERT( sizeof( struct $8GOTOSTMT ) == 32 );
static void _ZN8GOTOSTMTaSERKS_( struct $8GOTOSTMT*, struct $8GOTOSTMT* );
struct $10IFTHENSTMT {
	struct $7STMTTYP BBASE;
	void* CONDITION;
	FBSTRING LABEL;
	void* INLINESTMT;
	void* ELSESTMT;
	int64 NEXTBRANCHPOS;
	int64 ENDIFPOS;
};
__FB_STATIC_ASSERT( sizeof( struct $10IFTHENSTMT ) == 72 );
static void _ZN10IFTHENSTMTaSERKS_( struct $10IFTHENSTMT*, struct $10IFTHENSTMT* );
struct $9GOSUBSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING LABEL;
};
__FB_STATIC_ASSERT( sizeof( struct $9GOSUBSTMT ) == 32 );
static void _ZN9GOSUBSTMTaSERKS_( struct $9GOSUBSTMT*, struct $9GOSUBSTMT* );
struct $7FORSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING NOMBRE;
	void* FROMEXPR;
	void* TOEXPR;
	void* STEPEXPR;
	int64 ENDPOS;
};
__FB_STATIC_ASSERT( sizeof( struct $7FORSTMT ) == 64 );
static void _ZN7FORSTMTaSERKS_( struct $7FORSTMT*, struct $7FORSTMT* );
struct $9FORINSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING VARNAME;
	FBSTRING ARRNAME;
	int64 ENDPOS;
};
__FB_STATIC_ASSERT( sizeof( struct $9FORINSTMT ) == 64 );
static void _ZN9FORINSTMTaSERKS_( struct $9FORINSTMT*, struct $9FORINSTMT* );
struct $7DIMDECL {
	FBSTRING NOMBRE;
	void* LOWEXPR;
	void* SIZEEXPR;
	void* LOWEXPR2;
	void* SIZEEXPR2;
	void* INITEXPRS[128];
	int64 INITCNT;
};
__FB_STATIC_ASSERT( sizeof( struct $7DIMDECL ) == 1088 );
static void _ZN7DIMDECLC1Ev( struct $7DIMDECL* );
static void _ZN7DIMDECLaSERKS_( struct $7DIMDECL*, struct $7DIMDECL* );
static void _ZN7DIMDECLD1Ev( struct $7DIMDECL* );
struct $7DIMSTMT {
	struct $7STMTTYP BBASE;
	struct $7DIMDECL DECLS[16];
	int64 DECLCNT;
};
__FB_STATIC_ASSERT( sizeof( struct $7DIMSTMT ) == 17424 );
static void _ZN7DIMSTMTaSERKS_( struct $7DIMSTMT*, struct $7DIMSTMT* );
struct $9REDIMSTMT {
	struct $7STMTTYP BBASE;
	boolean PRESERVA;
	FBSTRING NOMBRE;
	void* SIZEEXPR1;
	void* SIZEEXPR2;
};
__FB_STATIC_ASSERT( sizeof( struct $9REDIMSTMT ) == 56 );
static void _ZN9REDIMSTMTaSERKS_( struct $9REDIMSTMT*, struct $9REDIMSTMT* );
struct $9ERASESTMT {
	struct $7STMTTYP BBASE;
	FBSTRING NAMES[16];
	int64 NAMECNT;
};
__FB_STATIC_ASSERT( sizeof( struct $9ERASESTMT ) == 400 );
static void _ZN9ERASESTMTaSERKS_( struct $9ERASESTMT*, struct $9ERASESTMT* );
struct $8SWAPSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING LEFTNAME;
	void* LEFTIDXEXPR;
	FBSTRING RIGHTNAME;
	void* RIGHTIDXEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $8SWAPSTMT ) == 72 );
static void _ZN8SWAPSTMTaSERKS_( struct $8SWAPSTMT*, struct $8SWAPSTMT* );
struct $10LISTOPSTMT {
	struct $7STMTTYP BBASE;
	int64 OPMODE;
	FBSTRING ARRNAME;
	FBSTRING TARGETVAR;
	void* ARG1EXPR;
	void* ARG2EXPR;
	void* ARG3EXPR;
	boolean HASRANGE;
};
__FB_STATIC_ASSERT( sizeof( struct $10LISTOPSTMT ) == 96 );
static void _ZN10LISTOPSTMTaSERKS_( struct $10LISTOPSTMT*, struct $10LISTOPSTMT* );
struct $10INCDECSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING VARNAME;
	void* IDXEXPR1;
	void* IDXEXPR2;
	void* STEPEXPR;
	boolean ISDEC;
};
__FB_STATIC_ASSERT( sizeof( struct $10INCDECSTMT ) == 64 );
static void _ZN10INCDECSTMTaSERKS_( struct $10INCDECSTMT*, struct $10INCDECSTMT* );
struct $9SPLITSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING ARRNAME;
	void* STREXPR;
	void* SEPEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $9SPLITSTMT ) == 48 );
static void _ZN9SPLITSTMTaSERKS_( struct $9SPLITSTMT*, struct $9SPLITSTMT* );
struct $12MATPRINTSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING ARRNAME;
	void* FMTEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $12MATPRINTSTMT ) == 40 );
static void _ZN12MATPRINTSTMTaSERKS_( struct $12MATPRINTSTMT*, struct $12MATPRINTSTMT* );
struct $8DICTSTMT {
	struct $7STMTTYP BBASE;
	int64 MODE;
	FBSTRING DICTNAME;
	FBSTRING ARRNAME;
	void* KEYEXPR;
	void* VALEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $8DICTSTMT ) == 80 );
static void _ZN8DICTSTMTaSERKS_( struct $8DICTSTMT*, struct $8DICTSTMT* );
struct $9CASEITEMT {
	int64 ITEMTYP;
	FBSTRING RELOP;
	void* EXPR1;
	void* EXPR2;
};
__FB_STATIC_ASSERT( sizeof( struct $9CASEITEMT ) == 48 );
static void _ZN9CASEITEMTC1Ev( struct $9CASEITEMT* );
static void _ZN9CASEITEMTaSERKS_( struct $9CASEITEMT*, struct $9CASEITEMT* );
static void _ZN9CASEITEMTD1Ev( struct $9CASEITEMT* );
struct $8CASESTMT {
	struct $7STMTTYP BBASE;
	struct $9CASEITEMT ITEMS[16];
	int64 ITEMCNT;
	boolean ISELSE;
	int64 NEXTCASEPOS;
	int64 ENDSELECTPOS;
};
__FB_STATIC_ASSERT( sizeof( struct $8CASESTMT ) == 808 );
static void _ZN8CASESTMTaSERKS_( struct $8CASESTMT*, struct $8CASESTMT* );
struct $8OPENSTMT {
	struct $7STMTTYP BBASE;
	void* PATHEXPR;
	FBSTRING MODESTR;
	void* CHANEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $8OPENSTMT ) == 48 );
static void _ZN8OPENSTMTaSERKS_( struct $8OPENSTMT*, struct $8OPENSTMT* );
struct $10PUTGETSTMT {
	struct $7STMTTYP BBASE;
	boolean ISGET;
	void* CHANEXPR;
	void* POSEXPR;
	FBSTRING TARGETNAME;
	boolean ISWHOLEARR;
	void* IDX1EXPR;
	void* IDX2EXPR;
	void* VALEXPR;
};
__FB_STATIC_ASSERT( sizeof( struct $10PUTGETSTMT ) == 88 );
static void _ZN10PUTGETSTMTaSERKS_( struct $10PUTGETSTMT*, struct $10PUTGETSTMT* );
struct $9DATAITEMT {
	boolean ISNUM;
	boolean ISBOOL;
	boolean ISCOMPLEX;
	boolean ISRATIONAL;
	int64 RATNUM;
	int64 RATDEN;
	double NUMVAL;
	double IMAGVAL;
	FBSTRING STRVAL;
};
__FB_STATIC_ASSERT( sizeof( struct $9DATAITEMT ) == 64 );
static void _ZN9DATAITEMTC1Ev( struct $9DATAITEMT* );
static void _ZN9DATAITEMTaSERKS_( struct $9DATAITEMT*, struct $9DATAITEMT* );
static void _ZN9DATAITEMTC1ERKS_( struct $9DATAITEMT*, struct $9DATAITEMT* );
static void _ZN9DATAITEMTD1Ev( struct $9DATAITEMT* );
struct $8READSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING VARS[32];
	void* IDX1EXPRS[32];
	void* IDX2EXPRS[32];
	int64 VARCNT;
};
__FB_STATIC_ASSERT( sizeof( struct $8READSTMT ) == 1296 );
static void _ZN8READSTMTaSERKS_( struct $8READSTMT*, struct $8READSTMT* );
struct $11RESTORESTMT {
	struct $7STMTTYP BBASE;
	FBSTRING TARGETLABEL;
};
__FB_STATIC_ASSERT( sizeof( struct $11RESTORESTMT ) == 32 );
static void _ZN11RESTORESTMTaSERKS_( struct $11RESTORESTMT*, struct $11RESTORESTMT* );
struct $10TYPEFIELDT {
	FBSTRING FIELDNAME;
	boolean ISSTR;
	FBSTRING DEFAULTVAL;
};
__FB_STATIC_ASSERT( sizeof( struct $10TYPEFIELDT ) == 56 );
static void _ZN10TYPEFIELDTC1Ev( struct $10TYPEFIELDT* );
static void _ZN10TYPEFIELDTaSERKS_( struct $10TYPEFIELDT*, struct $10TYPEFIELDT* );
static void _ZN10TYPEFIELDTD1Ev( struct $10TYPEFIELDT* );
struct $8TYPEDEFT {
	FBSTRING TYPENAME;
	struct $10TYPEFIELDT FIELDS[32];
	int64 FIELDCNT;
};
__FB_STATIC_ASSERT( sizeof( struct $8TYPEDEFT ) == 1824 );
static void _ZN8TYPEDEFTC1Ev( struct $8TYPEDEFT* );
static void _ZN8TYPEDEFTaSERKS_( struct $8TYPEDEFT*, struct $8TYPEDEFT* );
static void _ZN8TYPEDEFTD1Ev( struct $8TYPEDEFT* );
struct $11DIMTYPESTMT {
	struct $7STMTTYP BBASE;
	FBSTRING VARNAME;
	FBSTRING TYPENAME;
	boolean ISARRAY;
	void* LBEXPR;
	void* UBEXPR;
	void* LBEXPR2;
	void* UBEXPR2;
};
__FB_STATIC_ASSERT( sizeof( struct $11DIMTYPESTMT ) == 96 );
static void _ZN11DIMTYPESTMTaSERKS_( struct $11DIMTYPESTMT*, struct $11DIMTYPESTMT* );
struct $9PARAMDEFT {
	FBSTRING PARAMNAME;
	boolean ISBYREF;
	boolean ISARRAY;
};
__FB_STATIC_ASSERT( sizeof( struct $9PARAMDEFT ) == 32 );
static void _ZN9PARAMDEFTC1Ev( struct $9PARAMDEFT* );
static void _ZN9PARAMDEFTaSERKS_( struct $9PARAMDEFT*, struct $9PARAMDEFT* );
static void _ZN9PARAMDEFTD1Ev( struct $9PARAMDEFT* );
struct $8PROCDEFT {
	FBSTRING PROCNAME;
	FBSTRING ORIGNAME;
	boolean ISFUNC;
	struct $9PARAMDEFT PARAMS[16];
	int64 PARAMCNT;
	void* BODYSTMTS;
	struct $4MAPT* LOCALLBLS;
};
__FB_STATIC_ASSERT( sizeof( struct $8PROCDEFT ) == 592 );
static void _ZN8PROCDEFTC1Ev( struct $8PROCDEFT* );
static void _ZN8PROCDEFTaSERKS_( struct $8PROCDEFT*, struct $8PROCDEFT* );
static void _ZN8PROCDEFTD1Ev( struct $8PROCDEFT* );
struct $11CALLSUBSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING PROCNAME;
	int64 ARGCNT;
	void* ARGS[16];
};
__FB_STATIC_ASSERT( sizeof( struct $11CALLSUBSTMT ) == 168 );
static void _ZN11CALLSUBSTMTaSERKS_( struct $11CALLSUBSTMT*, struct $11CALLSUBSTMT* );
struct $9LOCALSTMT {
	struct $7STMTTYP BBASE;
	FBSTRING VARS[32];
	int64 VARCNT;
};
__FB_STATIC_ASSERT( sizeof( struct $9LOCALSTMT ) == 784 );
static void _ZN9LOCALSTMTaSERKS_( struct $9LOCALSTMT*, struct $9LOCALSTMT* );
struct $9SAVEDVART {
	FBSTRING VARNAME;
	boolean EXISTED;
	FBSTRING OLDVAL;
};
__FB_STATIC_ASSERT( sizeof( struct $9SAVEDVART ) == 56 );
static void _ZN9SAVEDVARTaSERKS_( struct $9SAVEDVART*, struct $9SAVEDVART* );
struct $11SAVEDALIAST {
	FBSTRING ALIASNAME;
	boolean EXISTED;
	FBSTRING OLDTARGET;
};
__FB_STATIC_ASSERT( sizeof( struct $11SAVEDALIAST ) == 56 );
static void _ZN11SAVEDALIASTaSERKS_( struct $11SAVEDALIAST*, struct $11SAVEDALIAST* );
struct $9FORSTATET {
	boolean ISFORIN;
	FBSTRING NOMBRE;
	FBSTRING ARRNAME;
	int64 CURRIDX;
	double LIMIT;
	double STEPV;
	int64 RETURNSTMT;
};
__FB_STATIC_ASSERT( sizeof( struct $9FORSTATET ) == 88 );
static void _ZN9FORSTATETaSERKS_( struct $9FORSTATET*, struct $9FORSTATET* );
int64 PARSECOLORVAL_( struct $6VALUET* );
int32 Beep( uint32, uint32 );
int32 PlaySoundA( char*, void*, uint32 );
uint32 mciSendStringA( char*, char*, uint32, void* );
struct $6VALUET* CALLUSERPROC_( int64, struct $6VALUET**, int64 );
boolean EXECUTESINGLESTMT( void* );
FBSTRING* GETDIRPATH_( FBSTRING* );
FBSTRING* READFILE_( FBSTRING* );
FBSTRING* PREPROCESSINCLUDES_( FBSTRING*, FBSTRING*, struct $7FBARRAYI8FBSTRINGE*, int64* );
static void ADDTOKEN_( struct $10TOKENLISTT*, $9TOKENTYPE, FBSTRING* );
void FREETOKENLIST_( struct $10TOKENLISTT* );
static boolean ISALPHA_( FBSTRING* );
static boolean ISDIGIT_( FBSTRING* );
struct $10TOKENLISTT* TOKENIZE_( FBSTRING* );
static int64 HASHKEY_( FBSTRING*, int64 );
struct $4MAPT* MAPNEW_( void );
static boolean MAPRESIZE_( struct $4MAPT* );
void MAPPUT_( struct $4MAPT*, FBSTRING*, FBSTRING* );
FBSTRING* MAPGET_( struct $4MAPT*, FBSTRING* );
boolean MAPHASKEY_( struct $4MAPT*, FBSTRING* );
void MAPDELETE_( struct $4MAPT* );
struct $10ARRAYLISTT* ARRAYLISTNEW_( void );
void ARRAYLISTDELETE_( struct $10ARRAYLISTT* );
struct $10ARRAYITEMT* ARRAYFIND_( struct $10ARRAYLISTT*, FBSTRING* );
boolean ARRAYCREATE_( struct $10ARRAYLISTT*, FBSTRING*, int64, int64, int64, int64, int64 );
void ARRAYERASE_( struct $10ARRAYLISTT*, FBSTRING* );
boolean ARRAYREDIM_( struct $10ARRAYLISTT*, FBSTRING*, boolean, int64, int64, int64 );
void ARRAYINSERTAT_( struct $10ARRAYITEMT*, int64, double, FBSTRING*, FBSTRING* );
boolean ARRAYUNIQUE_( struct $10ARRAYLISTT*, FBSTRING*, FBSTRING* );
int64 ARRAYCOUNT_( struct $10ARRAYLISTT*, FBSTRING*, boolean, double, FBSTRING* );
void ARRAYSETNUMELEM_( struct $10ARRAYITEMT*, int64, double, FBSTRING*, boolean );
void ARRAYDELETEAT_( struct $10ARRAYITEMT*, int64 );
static void ARRAYFREEDATA_( struct $10ARRAYITEMT* );
FBSTRING* ARRAYRESOLVENAME_( FBSTRING* );
void FILEINITALL_( void );
int64 FILEFREECHANNEL_( void );
static int64 FILEGETHANDLE_( int64, boolean, boolean );
boolean FILEOPEN_( FBSTRING*, FBSTRING*, int64 );
void FILECLOSE_( int64 );
void FILECLOSEALL_( void );
boolean FILEISEOF_( int64 );
int64 FILELOF_( int64 );
int64 FILETELL_( int64 );
boolean FILESEEK_( int64, int64 );
boolean FILEPUTNUM_( int64, int64, double );
boolean FILEGETNUM_( int64, int64, double* );
boolean FILEPUTSTR_( int64, int64, FBSTRING* );
boolean FILEGETSTR_( int64, int64, FBSTRING* );
boolean FILEEXISTS_( FBSTRING* );
boolean FILEKILL_( FBSTRING* );
boolean FILERENAME_( FBSTRING*, FBSTRING* );
int64 SYSSHELLEXEC_( FBSTRING* );
FBSTRING* SYSEXECCAPTURE_( FBSTRING* );
FBSTRING* SYSENVIRONGET_( FBSTRING* );
void SYSENVIRONSET_( FBSTRING* );
FBSTRING* STRLEFT_( FBSTRING*, int64 );
FBSTRING* STRRIGHT_( FBSTRING*, int64 );
FBSTRING* STRMID_( FBSTRING*, int64, int64 );
FBSTRING* STRSLICE_( FBSTRING*, int64, int64, boolean );
int64 STRRINSTR_( FBSTRING*, FBSTRING*, int64 );
FBSTRING* STRREPLACE_( FBSTRING*, FBSTRING*, FBSTRING* );
FBSTRING* STRREPEAT_( int64, FBSTRING* );
FBSTRING* STRWORD_( FBSTRING*, int64, FBSTRING* );
boolean STRSPLIT_( FBSTRING*, FBSTRING*, FBSTRING* );
FBSTRING* STRJOIN_( FBSTRING*, FBSTRING* );
FBSTRING* STRTOBASE_( double, int64, int64 );
static FBSTRING* STRPADLEFT_( FBSTRING*, int64 );
static FBSTRING* STRGROUP3_( FBSTRING* );
FBSTRING* STRFORMAT_( double, FBSTRING* );
double MATHINF_( void );
double MATHNAN_( void );
boolean MATHISNAN_( double );
boolean MATHISINF_( double );
boolean MATHISFINITE_( double );
double MATHSGN_( double );
double MATHSQRT_( double );
double MATHFLOOR_( double );
double MATHCEIL_( double );
double MATHFIX_( double );
double MATHFRAC_( double );
double MATHREMAINDER_( double, double );
double MATHROUND_( double, int64 );
double MATHSIN_( double );
double MATHCOS_( double );
double MATHTAN_( double );
double MATHASIN_( double );
double MATHACOS_( double );
double MATHATAN_( double );
double MATHATAN2_( double, double );
double MATHEXP_( double );
double MATHLOG_( double, double, boolean );
double MATHLOG10_( double );
double MATHTANH_( double );
static void MATHSORTPTR_( double*, int64 );
double MATHMEAN_( double*, int64 );
double MATHMEDIAN_( double*, int64 );
double MATHSTDEV_( double*, int64 );
double MATHFACT_( double );
double MATHPERM_( double, double );
double MATHCOMB_( double, double );
double MATHPOLYVAL_( double, double*, int64 );
double MATHVAR_( double*, int64 );
double MATHMODE_( double*, int64 );
double MATHPERCENTILE_( double, double*, int64 );
double MATHQUARTILE_( double, double*, int64 );
double MATHIQR_( double*, int64 );
static void MATHLINREGCORE_( double*, double*, int64, double*, double*, double* );
double MATHLINREGM_( double*, double*, int64 );
double MATHLINREGB_( double*, double*, int64 );
double MATHLINREGR_( double*, double*, int64 );
double MATHLINREGY_( double, double*, double*, int64 );
static int64 MATHGCD2_( int64, int64 );
double MATHGCD_( double*, int64 );
double MATHLCM_( double*, int64 );
boolean MATHISPRIME_( double );
double MATHNEXTPRIME_( double );
double MATHMODPOW_( double, double, double );
double MATHTOTIENT_( double );
double MATHMODINV_( double, double );
double MATHFIB_( double );
int64 MATHPRIMEFACTORSRAW_( double, struct $7FBARRAYIdE* );
double MATHTRAPZUNIFORM_( double*, int64, double );
double MATHTRAPZXY_( double*, double*, int64 );
double MATHLGAMMA_( double );
double MATHGAMMA_( double );
double MATHERF_( double );
double MATHERFC_( double );
double MATHNORMPDF_( double, double, double );
double MATHNORMCDF_( double, double, double );
double MATHNORMINV_( double, double, double );
double MATHLBETA_( double, double );
double MATHBETA_( double, double );
double MATHBINOMPDF_( double, double, double );
double MATHBINOMCDF_( double, double, double );
double MATHPOISSPDF_( double, double );
double MATHPOISSCDF_( double, double );
double MATHLERP_( double, double, double );
double MATHCLAMP_( double, double, double );
void CEXP_( double, double, double*, double* );
void CLOG_( double, double, double*, double* );
FBSTRING* CENCODE_( double, double );
static boolean CISNUMERIC_( FBSTRING* );
boolean CDECODE_( FBSTRING*, double*, double* );
FBSTRING* CFORMAT_( double, double );
double CABS_( double, double );
void CADD_( double, double, double, double, double*, double* );
void CSUB_( double, double, double, double, double*, double* );
void CMUL_( double, double, double, double, double*, double* );
void CDIV_( double, double, double, double, double*, double* );
void CPOW_( double, double, double, double, double*, double* );
void CLOG10_( double, double, double*, double* );
void CSQRT_( double, double, double*, double* );
void CSIN_( double, double, double*, double* );
void CCOS_( double, double, double*, double* );
void CTAN_( double, double, double*, double* );
double MATHDEG_( double );
double MATHRAD_( double );
void CSINH_( double, double, double*, double* );
void CCOSH_( double, double, double*, double* );
void CTANH_( double, double, double*, double* );
void CASIN_( double, double, double*, double* );
void CACOS_( double, double, double*, double* );
void CATAN_( double, double, double*, double* );
double CPOLAR_( double, double, int64 );
int64 RGCD_( int64, int64 );
void RNORMALIZE_( int64*, int64* );
FBSTRING* RENCODE_( int64, int64 );
boolean RISINTEGER_( FBSTRING* );
boolean RDECODE_( FBSTRING*, int64*, int64* );
FBSTRING* RFORMAT_( int64, int64 );
void RFROMDOUBLE_( double, int64*, int64*, double );
void RADD_( int64, int64, int64, int64, int64*, int64* );
void RSUB_( int64, int64, int64, int64, int64*, int64* );
void RMUL_( int64, int64, int64, int64, int64*, int64* );
void RDIV_( int64, int64, int64, int64, int64*, int64* );
boolean RMULOVERFLOW_( int64, int64 );
void RPOW_( int64, int64, int64, int64*, int64* );
void RMOD_( int64, int64, int64, int64, int64*, int64* );
struct $9DICTLISTT* DICTLISTNEW_( void );
struct $9DICTITEMT* DICTFIND_( struct $9DICTLISTT*, FBSTRING* );
void DICTCREATE_( struct $9DICTLISTT*, FBSTRING* );
void DICTLISTDELETE_( struct $9DICTLISTT* );
int64 DICTLEN_( struct $9DICTLISTT*, FBSTRING* );
boolean DICTHASKEY_( struct $9DICTLISTT*, FBSTRING*, FBSTRING* );
void DICTDELKEY_( struct $9DICTLISTT*, FBSTRING*, FBSTRING* );
void DICTCLEAR_( struct $9DICTLISTT*, FBSTRING* );
boolean DICTKEYSTOARRAY_( struct $9DICTLISTT*, FBSTRING*, FBSTRING* );
boolean DICTVALSTOARRAY_( struct $9DICTLISTT*, FBSTRING*, FBSTRING* );
boolean DICTMERGE_( struct $9DICTLISTT*, FBSTRING*, FBSTRING* );
static boolean MXVALIDNUM_( struct $10ARRAYITEMT*, int64 );
static void MXSHAPE_( struct $10ARRAYITEMT*, int64*, int64* );
static struct $10ARRAYITEMT* MXENSURE2D_( FBSTRING*, int64, int64 );
struct $10ARRAYITEMT* MXENSURE1D_( FBSTRING*, int64 );
double MXID_( FBSTRING*, int64 );
double MXONES_( FBSTRING*, int64, int64 );
double MXZEROS_( FBSTRING*, int64, int64 );
double MXRND_( FBSTRING*, int64, int64 );
double MXCOPY_( FBSTRING*, FBSTRING* );
double MXOUTER_( FBSTRING*, FBSTRING*, FBSTRING* );
double MXRESHAPE_( FBSTRING*, int64, int64, FBSTRING* );
double MXLINSPACE_( FBSTRING*, double, double, int64 );
double MXDIAG_( FBSTRING*, FBSTRING* );
double MXTRACE_( FBSTRING* );
double MXNORM_( FBSTRING* );
double MXSUM_( FBSTRING* );
double MXMEAN_( FBSTRING* );
double MXMIN_( FBSTRING* );
double MXMAX_( FBSTRING* );
double MXEQUAL_( FBSTRING*, FBSTRING*, double );
double MXROW_( FBSTRING*, int64, FBSTRING* );
double MXCOL_( FBSTRING*, int64, FBSTRING* );
double MXADDSUB_( FBSTRING*, FBSTRING*, FBSTRING*, int64 );
double MXSCALE_( FBSTRING*, double, FBSTRING* );
double MXTRANS_( FBSTRING*, FBSTRING* );
double MXPROD_( FBSTRING*, FBSTRING*, FBSTRING* );
static double MXELEMOP_( FBSTRING*, FBSTRING*, FBSTRING*, boolean );
double MXHADAMARD_( FBSTRING*, FBSTRING*, FBSTRING* );
double MXDIVEL_( FBSTRING*, FBSTRING*, FBSTRING* );
double MXINNEROP_( FBSTRING*, boolean );
double MXDIM_( FBSTRING*, int64, int64 );
int64 MXROWSCOUNT_( struct $10ARRAYITEMT* );
int64 MXCOLSCOUNT_( struct $10ARRAYITEMT* );
double MXPOWEL_( FBSTRING*, double, FBSTRING* );
double MXDOT_( FBSTRING*, FBSTRING* );
boolean MXCROSS_( FBSTRING*, FBSTRING*, FBSTRING* );
double MXDET_( FBSTRING* );
double MXINV_( FBSTRING*, FBSTRING* );
double MXSOLVE_( FBSTRING*, FBSTRING*, FBSTRING* );
double MXLU_( FBSTRING*, FBSTRING*, FBSTRING* );
double MXQR_( FBSTRING*, FBSTRING*, FBSTRING* );
double MXRANK_( FBSTRING* );
double MXPOW_( FBSTRING*, int64, FBSTRING* );
double MXSYM_( FBSTRING*, double );
double MXJACOBI_( FBSTRING*, FBSTRING*, FBSTRING* );
void MXPRINT_( FBSTRING*, FBSTRING* );
double MXVANDER_( FBSTRING*, int64, FBSTRING* );
double MXCHOLESKY_( FBSTRING*, FBSTRING* );
double MXDIST_( FBSTRING*, FBSTRING* );
double MXANGLE_( FBSTRING*, FBSTRING* );
boolean MXNORMALIZE_( FBSTRING*, FBSTRING* );
double MXPRIMEFACTORS_( double, FBSTRING* );
boolean MXPOLYDER_( FBSTRING*, FBSTRING* );
boolean MXPOLYINT_( FBSTRING*, double, FBSTRING* );
static boolean STRISNUMERIC_( FBSTRING* );
boolean EVALCONDITION( void* );
struct $6VALUET* EVALUATE( void* );
void FREEEXPR_( void* );
struct $6VALUET* EVALFUNCREF_( FBSTRING*, struct $6VALUET**, int64 );
static double EVALMATHCALLBACK1D( FBSTRING*, double );
static FBSTRING* DICTARGNAME_( struct $6VALUET*, void* );
static void LABEL$3976( void );
struct $7PARSERT {
	struct $10TOKENLISTT* TOKENS;
	int64 POSIC;
	int64 INPROCSCOPE;
};
__FB_STATIC_ASSERT( sizeof( struct $7PARSERT ) == 24 );
static void* EXPRESSION( struct $7PARSERT* );
static void* PARSESINGLESTMT( struct $7PARSERT* );
static void* UNARYEXPR( struct $7PARSERT* );
struct $9STMTLISTT {
	int64 CNT;
	int64 CAPACITY;
	void** STMTS;
};
__FB_STATIC_ASSERT( sizeof( struct $9STMTLISTT ) == 24 );
static void RESOLVEBLOCKS_( struct $9STMTLISTT*, struct $4MAPT* );
void FREESTMT_( void* );
void FREESTMTLIST_( struct $9STMTLISTT* );
void FUNCEXPRADDARG_( struct $8FUNCEXPR*, void* );
static void DATARESET_( void );
static void DATAADDEXPR_( void* );
void DATAADDVALUE_( struct $6VALUET* );
static void TYPERESET_( void );
int64 TYPEFINDDEF_( FBSTRING* );
static void PROCRESET_( void );
static struct $6TOKENT* GETTOKEN( struct $7PARSERT*, int64 );
static boolean MATCH( struct $7PARSERT*, $9TOKENTYPE );
static boolean MATCHWORD( struct $7PARSERT*, FBSTRING* );
static struct $6TOKENT* CONSUME( struct $7PARSERT*, $9TOKENTYPE );
static void ADDSTMT( struct $9STMTLISTT*, void* );
static boolean ISRESERVEDWORD( FBSTRING* );
static void* MAKEBINOP( FBSTRING*, void*, void* );
static void* ATOMIC( struct $7PARSERT* );
static void* POWEREXPR( struct $7PARSERT* );
static void* FACTOR( struct $7PARSERT* );
static void* TERM( struct $7PARSERT* );
static void* SHIFTEXPR( struct $7PARSERT* );
static void* CONCATEXPR( struct $7PARSERT* );
static void* COMPARISON( struct $7PARSERT* );
static void* BANDEXPR( struct $7PARSERT* );
static void* BXOREXPR( struct $7PARSERT* );
static void* BOREXPR( struct $7PARSERT* );
static void* NOTEXPR( struct $7PARSERT* );
static void* ANDEXPR( struct $7PARSERT* );
static void* XOREXPR( struct $7PARSERT* );
struct $9STMTLISTT* PARSER( struct $10TOKENLISTT* );
static void SOUNDTONE_( double, double );
static void SOUNDEXECMMLCORE_( FBSTRING* );
static void SOUNDBGWORKER_( void* );
void SOUNDEXECTONE_( int64, int64 );
void SOUNDPLAYFILE_( FBSTRING*, FBSTRING* );
void SOUNDPLAYMML_( FBSTRING*, FBSTRING* );
void SETWEBCOLOR_( int64 );
void FRAMESAVEANDSETVAR_( int64, FBSTRING*, FBSTRING* );
void FRAMESAVEANDSETALIAS_( int64, FBSTRING*, FBSTRING* );
FBSTRING* ENCODEVALUEFORVARS_( struct $6VALUET* );
void EXECUTESTMTS( struct $9STMTLISTT* );
void INTERPRET_( FBSTRING* );
void MAIN( void );
static FBSTRING G_SCRIPTARGV$[65];
static int64 G_CURRSTMT$ = 0ll;
static boolean G_EVALERROR$ = (boolean)0;
static FBSTRING G_EVALERRORMSG$;
struct $7FBARRAYIPvE {
	void** DATA;
	void** PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYIPvE ) == 240 );
static struct $7FBARRAYIPvE G_DATAEXPRS$ = { (void**)0ull, (void**)0ull, 0ll, 8ll, 0ll, 8ll, {  } };
static int64 G_DATAEXPRCNT$;
static int64 G_DATAEXPRCAP$;
struct $7FBARRAYI9DATAITEMTE {
	struct $9DATAITEMT* DATA;
	struct $9DATAITEMT* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYI9DATAITEMTE ) == 240 );
static struct $7FBARRAYI9DATAITEMTE G_DATAITEMS$ = { (struct $9DATAITEMT*)0ull, (struct $9DATAITEMT*)0ull, 0ll, 64ll, 0ll, 8ll, {  } };
static int64 G_DATACNT$;
static int64 G_DATACAP$;
static int64 G_DATAPTR$;
static struct $4MAPT* G_DATALABELS$;
struct $7FBARRAYI8TYPEDEFTE {
	struct $8TYPEDEFT* DATA;
	struct $8TYPEDEFT* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYI8TYPEDEFTE ) == 240 );
static struct $7FBARRAYI8TYPEDEFTE G_TYPEDEFS$ = { (struct $8TYPEDEFT*)0ull, (struct $8TYPEDEFT*)0ull, 0ll, 1824ll, 0ll, 8ll, {  } };
static int64 G_TYPEDEFCNT$;
static int64 G_TYPEDEFCAP$;
static struct $4MAPT* G_VARTYPES$;
static struct $4MAPT* G_STRVARS$;
static struct $4MAPT* G_ARRAYALIASES$;
struct $7FBARRAYI8PROCDEFTE {
	struct $8PROCDEFT* DATA;
	struct $8PROCDEFT* PTR;
	int64 SIZE;
	int64 ELEMENT_LEN;
	int64 DIMENSIONS;
	int64 FLAGS;
	struct $16__FB_ARRAYDIMTB$ DIMTB[8];
};
__FB_STATIC_ASSERT( sizeof( struct $7FBARRAYI8PROCDEFTE ) == 240 );
static struct $7FBARRAYI8PROCDEFTE G_PROCS$ = { (struct $8PROCDEFT*)0ull, (struct $8PROCDEFT*)0ull, 0ll, 592ll, 0ll, 8ll, {  } };
static int64 G_PROCCNT$;
static int64 G_PROCCAP$;
struct $10CALLFRAMET {
	int64 PROCIDX;
	struct $9SAVEDVART* SAVEDVARS;
	int64 SAVEDCNT;
	int64 SAVEDCAP;
	struct $11SAVEDALIAST* SAVEDALIASES;
	int64 ALIASCNT;
	int64 ALIASCAP;
	boolean EXITREQUESTED;
};
__FB_STATIC_ASSERT( sizeof( struct $10CALLFRAMET ) == 64 );
static struct $10CALLFRAMET G_CALLSTACK$[256];
static int64 G_CALLDEPTH$;
static struct $4MAPT* G_VARS$;
static struct $4MAPT* G_LBLS$;
static struct $10ARRAYLISTT* G_ARRAYS$;
static struct $9DICTLISTT* G_DICTS$;
static struct $9STMTLISTT* G_STMTS$;
static int64 G_PARSEERROR$;
static struct $9FORSTATET FORSTACK$[256];
static int64 FORTOP$;
struct $10LOOPFRAMET {
	boolean ISFORTYPE;
	int64 ENDSTMT;
};
__FB_STATIC_ASSERT( sizeof( struct $10LOOPFRAMET ) == 16 );
static struct $10LOOPFRAMET LOOPSTACK$[256];
static int64 LOOPTOP$;
static int64 GOSUBSTACK$[256];
static int64 GOSUBFORTOP$[256];
static int64 GOSUBLOOPTOP$[256];
static int64 GOSUBTOP$;
static struct $6VALUET SELACTIVEVAL$[64];
static boolean SELMATCHED$[64];
static int64 G_FILEHANDLES$[32];
static int64 G_FILEMODES$[32];

void EVALERROR_( FBSTRING* ERRORMSG$1 )
{
	label$2:;
	if( G_EVALERROR$ == (boolean)0ll ) goto label$5;
	{
		goto label$3;
		label$5:;
	}
	G_EVALERROR$ = (boolean)1ll;
	fb_StrAssign( (void*)&G_EVALERRORMSG$, -1ll, (void*)ERRORMSG$1, -1ll, 0 );
	fb_Color( 12, 0, 2u );
	FBSTRING* vr$0 = fb_StrAllocTempDescZEx( (char*)"Runtime error: ", 15ll );
	fb_PrintString( 0, (FBSTRING*)vr$0, 0 );
	fb_PrintString( 0, (FBSTRING*)ERRORMSG$1, 1 );
	fb_Color( 7, 0, 2u );
	G_CURRSTMT$ = 99999999ll;
	label$3:;
}

boolean EVALHASERROR_( void )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$6:;
	fb$result$1 = G_EVALERROR$;
	goto label$7;
	label$7:;
	return fb$result$1;
}

void EVALCLEARERROR_( void )
{
	label$8:;
	G_EVALERROR$ = (boolean)0ll;
	fb_StrAssign( (void*)&G_EVALERRORMSG$, -1ll, (void*)"", 1ll, 0 );
	label$9:;
}

FBSTRING* EVALGETERRORMSG_( void )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$10:;
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&G_EVALERRORMSG$, -1ll, 0 );
	goto label$11;
	label$11:;
	FBSTRING* vr$3 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$3;
}

FBSTRING* LOADEMBEDDEDCODE( void )
{
	int64 TMP$6$1;
	int64 TMP$7$1;
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$12:;
	int64 FF$1;
	int32 vr$1 = fb_FileFree(  );
	FF$1 = (int64)vr$1;
	FBSTRING EXERUTA$1;
	FBSTRING* vr$3 = fb_Command( 0 );
	fb_StrInit( (void*)&EXERUTA$1, -1ll, (void*)vr$3, -1ll, 0 );
	int32 vr$7 = fb_FileOpen( (FBSTRING*)&EXERUTA$1, 0u, 1u, 0u, (int32)FF$1, 0 );
	if( (int64)vr$7 == 0ll ) goto label$15;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		fb_StrDelete( (FBSTRING*)&EXERUTA$1 );
		goto label$13;
		label$15:;
	}
	uint64 FILESIZE$1;
	int64 vr$12 = fb_FileSize( (int32)FF$1 );
	FILESIZE$1 = (uint64)vr$12;
	if( FILESIZE$1 > 20ull ) goto label$17;
	{
		fb_FileClose( (int32)FF$1 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		fb_StrDelete( (FBSTRING*)&EXERUTA$1 );
		goto label$13;
		label$17:;
	}
	uint64 CODELEN$1;
	CODELEN$1 = 0ull;
	FBSTRING MAGIC$1;
	FBSTRING* vr$16 = fb_SPACE( 12ll );
	fb_StrInit( (void*)&MAGIC$1, -1ll, (void*)vr$16, -1ll, 0 );
	fb_FileGetLarge( (int32)FF$1, (int64)(FILESIZE$1 + 18446744073709551597ull), (void*)&CODELEN$1, 8ull );
	fb_FileGetStrLarge( (int32)FF$1, 0ll, (void*)&MAGIC$1, -1ll );
	int32 vr$24 = fb_StrCompare( (void*)&MAGIC$1, -1ll, (void*)"ESBASIC_BND1", 13ll );
	if( (int64)vr$24 != 0ll ) goto label$18;
	TMP$6$1 = (int64)-(CODELEN$1 > 0ull);
	goto label$22;
	label$18:;
	TMP$6$1 = 0ll;
	label$22:;
	if( TMP$6$1 == 0ll ) goto label$19;
	TMP$7$1 = (int64)-(CODELEN$1 < (FILESIZE$1 + 18446744073709551596ull));
	goto label$23;
	label$19:;
	TMP$7$1 = 0ll;
	label$23:;
	if( TMP$7$1 == 0ll ) goto label$21;
	{
		FBSTRING CODEBUFFER$2;
		FBSTRING* vr$29 = fb_SPACE( (int64)CODELEN$1 );
		fb_StrInit( (void*)&CODEBUFFER$2, -1ll, (void*)vr$29, -1ll, 0 );
		fb_FileGetStrLarge( (int32)FF$1, (int64)((FILESIZE$1 - CODELEN$1) + 18446744073709551597ull), (void*)&CODEBUFFER$2, -1ll );
		fb_FileClose( (int32)FF$1 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&CODEBUFFER$2, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&CODEBUFFER$2 );
		fb_StrDelete( (FBSTRING*)&MAGIC$1 );
		fb_StrDelete( (FBSTRING*)&EXERUTA$1 );
		goto label$13;
		fb_StrDelete( (FBSTRING*)&CODEBUFFER$2 );
	}
	label$21:;
	label$20:;
	fb_FileClose( (int32)FF$1 );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
	fb_StrDelete( (FBSTRING*)&MAGIC$1 );
	fb_StrDelete( (FBSTRING*)&EXERUTA$1 );
	goto label$13;
	fb_StrDelete( (FBSTRING*)&MAGIC$1 );
	fb_StrDelete( (FBSTRING*)&EXERUTA$1 );
	label$13:;
	FBSTRING* vr$49 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$49;
}

void CREATESTANDALONEEXE( FBSTRING* FULLCODE$1, FBSTRING* OUTPUTEXE$1 )
{
	label$24:;
	uint64 CODELEN$1;
	int64 vr$0 = fb_StrLen( (void*)FULLCODE$1, -1ll );
	CODELEN$1 = (uint64)vr$0;
	if( CODELEN$1 != 0ull ) goto label$27;
	{
		fb_Color( 12, 0, 2u );
		FBSTRING* vr$1 = fb_StrAllocTempDescZEx( (char*)"Error [--bind]: El codigo fuente esta vacio.", 44ll );
		fb_PrintString( 0, (FBSTRING*)vr$1, 1 );
		fb_Color( 7, 0, 2u );
		goto label$25;
	}
	label$27:;
	label$26:;
	FBSTRING SELFPATH$1;
	FBSTRING* vr$2 = fb_Command( 0 );
	fb_StrInit( (void*)&SELFPATH$1, -1ll, (void*)vr$2, -1ll, 0 );
	FBSTRING OUTPATH$1;
	FBSTRING* vr$5 = fb_TRIM( (FBSTRING*)&OUTPATH$1 );
	fb_StrInit( (void*)&OUTPATH$1, -1ll, (void*)vr$5, -1ll, 0 );
	FBSTRING* vr$8 = fb_StrLcase2( (FBSTRING*)&SELFPATH$1, 0 );
	FBSTRING* vr$10 = fb_StrLcase2( (FBSTRING*)&OUTPATH$1, 0 );
	int32 vr$11 = fb_StrCompare( (void*)vr$10, -1ll, (void*)vr$8, -1ll );
	if( (int64)vr$11 != 0ll ) goto label$29;
	{
		fb_Color( 12, 0, 2u );
		FBSTRING* vr$13 = fb_StrAllocTempDescZEx( (char*)"Error [--bind]: La salida no puede ser el propio interprete: ", 61ll );
		fb_PrintString( 0, (FBSTRING*)vr$13, 0 );
		fb_PrintString( 0, (FBSTRING*)&OUTPATH$1, 1 );
		fb_Color( 7, 0, 2u );
		fb_StrDelete( (FBSTRING*)&OUTPATH$1 );
		fb_StrDelete( (FBSTRING*)&SELFPATH$1 );
		goto label$25;
	}
	label$29:;
	label$28:;
	int64 FIN$1;
	int32 vr$17 = fb_FileFree(  );
	FIN$1 = (int64)vr$17;
	int32 vr$21 = fb_FileOpen( (FBSTRING*)&SELFPATH$1, 0u, 1u, 0u, (int32)FIN$1, 0 );
	if( (int64)vr$21 == 0ll ) goto label$31;
	{
		fb_Color( 12, 0, 2u );
		FBSTRING* vr$23 = fb_StrAllocTempDescZEx( (char*)"Error [--bind]: No se pudo leer el binario del interprete.", 58ll );
		fb_PrintString( 0, (FBSTRING*)vr$23, 1 );
		fb_Color( 7, 0, 2u );
		fb_StrDelete( (FBSTRING*)&OUTPATH$1 );
		fb_StrDelete( (FBSTRING*)&SELFPATH$1 );
		goto label$25;
	}
	label$31:;
	label$30:;
	uint64 STUBSIZE$1;
	int64 vr$27 = fb_FileSize( (int32)FIN$1 );
	STUBSIZE$1 = (uint64)vr$27;
	uint64 PREVLEN$1;
	PREVLEN$1 = 0ull;
	FBSTRING PREVMAGIC$1;
	FBSTRING* vr$28 = fb_SPACE( 12ll );
	fb_StrInit( (void*)&PREVMAGIC$1, -1ll, (void*)vr$28, -1ll, 0 );
	if( STUBSIZE$1 <= 20ull ) goto label$33;
	{
		int64 TMP$11$2;
		fb_FileGetLarge( (int32)FIN$1, (int64)(STUBSIZE$1 + 18446744073709551597ull), (void*)&PREVLEN$1, 8ull );
		fb_FileGetStrLarge( (int32)FIN$1, 0ll, (void*)&PREVMAGIC$1, -1ll );
		int32 vr$36 = fb_StrCompare( (void*)&PREVMAGIC$1, -1ll, (void*)"ESBASIC_BND1", 13ll );
		if( (int64)vr$36 != 0ll ) goto label$34;
		TMP$11$2 = (int64)-(PREVLEN$1 < (STUBSIZE$1 + 18446744073709551596ull));
		goto label$43;
		label$34:;
		TMP$11$2 = 0ll;
		label$43:;
		if( TMP$11$2 == 0ll ) goto label$36;
		{
			STUBSIZE$1 = (STUBSIZE$1 + 18446744073709551596ull) - PREVLEN$1;
		}
		label$36:;
		label$35:;
	}
	label$33:;
	label$32:;
	int64 vr$44 = fb_FileSize( (int32)FIN$1 );
	if( ((int64)-(STUBSIZE$1 == 0ull) | (int64)-(STUBSIZE$1 > (uint64)vr$44)) == 0ll ) goto label$38;
	{
		fb_FileClose( (int32)FIN$1 );
		fb_Color( 12, 0, 2u );
		FBSTRING* vr$48 = fb_StrAllocTempDescZEx( (char*)"Error [--bind]: El binario del interprete parece corrupto o no contiene un stub valido.", 87ll );
		fb_PrintString( 0, (FBSTRING*)vr$48, 1 );
		fb_Color( 7, 0, 2u );
		fb_StrDelete( (FBSTRING*)&PREVMAGIC$1 );
		fb_StrDelete( (FBSTRING*)&OUTPATH$1 );
		fb_StrDelete( (FBSTRING*)&SELFPATH$1 );
		goto label$25;
	}
	label$38:;
	label$37:;
	FBSTRING STUBDATA$1;
	FBSTRING* vr$52 = fb_SPACE( (int64)STUBSIZE$1 );
	fb_StrInit( (void*)&STUBDATA$1, -1ll, (void*)vr$52, -1ll, 0 );
	fb_FileGetStrLarge( (int32)FIN$1, 1ll, (void*)&STUBDATA$1, -1ll );
	fb_FileClose( (int32)FIN$1 );
	int64 FOUT$1;
	int32 vr$57 = fb_FileFree(  );
	FOUT$1 = (int64)vr$57;
	int32 vr$61 = fb_FileOpen( (FBSTRING*)&OUTPATH$1, 0u, 2u, 0u, (int32)FOUT$1, 0 );
	if( (int64)vr$61 == 0ll ) goto label$40;
	{
		fb_Color( 12, 0, 2u );
		FBSTRING* vr$63 = fb_StrAllocTempDescZEx( (char*)"Error [--bind]: No se pudo crear: ", 34ll );
		fb_PrintString( 0, (FBSTRING*)vr$63, 0 );
		fb_PrintString( 0, (FBSTRING*)&OUTPATH$1, 1 );
		fb_Color( 7, 0, 2u );
		fb_StrDelete( (FBSTRING*)&STUBDATA$1 );
		fb_StrDelete( (FBSTRING*)&PREVMAGIC$1 );
		fb_StrDelete( (FBSTRING*)&OUTPATH$1 );
		fb_StrDelete( (FBSTRING*)&SELFPATH$1 );
		goto label$25;
	}
	label$40:;
	label$39:;
	fb_FilePutStrLarge( (int32)FOUT$1, 1ll, (void*)&STUBDATA$1, -1ll );
	fb_FilePutStrLarge( (int32)FOUT$1, 0ll, (void*)FULLCODE$1, -1ll );
	fb_FilePutLarge( (int32)FOUT$1, 0ll, (void*)&CODELEN$1, 8ull );
	fb_FilePutStrLarge( (int32)FOUT$1, 0ll, (void*)"ESBASIC_BND1", 13ll );
	fb_FileClose( (int32)FOUT$1 );
	uint64 WRITTENSIZE$1;
	int64 vr$77 = fb_FileSize( (int32)FOUT$1 );
	WRITTENSIZE$1 = (uint64)vr$77;
	fb_FileClose( (int32)FOUT$1 );
	if( WRITTENSIZE$1 == ((STUBSIZE$1 + CODELEN$1) + 20ull) ) goto label$42;
	{
		fb_Color( 12, 0, 2u );
		FBSTRING* vr$81 = fb_StrAllocTempDescZEx( (char*)"Error [--bind]: Escritura incompleta en: ", 41ll );
		fb_PrintString( 0, (FBSTRING*)vr$81, 0 );
		fb_PrintString( 0, (FBSTRING*)&OUTPATH$1, 1 );
		fb_Color( 7, 0, 2u );
		fb_StrDelete( (FBSTRING*)&STUBDATA$1 );
		fb_StrDelete( (FBSTRING*)&PREVMAGIC$1 );
		fb_StrDelete( (FBSTRING*)&OUTPATH$1 );
		fb_StrDelete( (FBSTRING*)&SELFPATH$1 );
		goto label$25;
	}
	label$42:;
	label$41:;
	fb_Color( 10, 0, 2u );
	FBSTRING* vr$87 = fb_StrAllocTempDescZEx( (char*)"Standalone executable created: ", 31ll );
	fb_PrintString( 0, (FBSTRING*)vr$87, 0 );
	fb_PrintString( 0, (FBSTRING*)&OUTPATH$1, 0 );
	FBSTRING* vr$89 = fb_StrAllocTempDescZEx( (char*)" (", 2ll );
	fb_PrintString( 0, (FBSTRING*)vr$89, 0 );
	fb_PrintULongint( 0, (STUBSIZE$1 + CODELEN$1) + 20ull, 0 );
	FBSTRING* vr$92 = fb_StrAllocTempDescZEx( (char*)" bytes)", 7ll );
	fb_PrintString( 0, (FBSTRING*)vr$92, 1 );
	fb_Color( 7, 0, 2u );
	fb_StrDelete( (FBSTRING*)&STUBDATA$1 );
	fb_StrDelete( (FBSTRING*)&PREVMAGIC$1 );
	fb_StrDelete( (FBSTRING*)&OUTPATH$1 );
	fb_StrDelete( (FBSTRING*)&SELFPATH$1 );
	label$25:;
}

int64 PARSECOLORVAL_( struct $6VALUET* V$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$420:;
	if( V$1 != (struct $6VALUET*)0ull ) goto label$423;
	{
		fb$result$1 = 7ll;
		goto label$421;
		label$423:;
	}
	if( *(boolean*)V$1 == (boolean)0ll ) goto label$425;
	{
		fb$result$1 = fb_D2L( __builtin_floor( *(double*)((uint8*)V$1 + 24ll) ) ) & 15ll;
		goto label$421;
		label$425:;
	}
	{
		FBSTRING TMP$90$2;
		FBSTRING* vr$8 = fb_TRIM( (FBSTRING*)((uint8*)V$1 + 32ll) );
		FBSTRING* vr$9 = fb_StrLcase2( (FBSTRING*)vr$8, 0 );
		fb_StrInit( (void*)&TMP$90$2, -1ll, (void*)vr$9, -1ll, 0 );
		int32 vr$12 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"black", 6ll );
		if( (int64)vr$12 != 0ll ) goto label$427;
		label$428:;
		{
			fb$result$1 = 0ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$427:;
		int32 vr$16 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"blue", 5ll );
		if( (int64)vr$16 != 0ll ) goto label$429;
		label$430:;
		{
			fb$result$1 = 1ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$429:;
		int32 vr$20 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"green", 6ll );
		if( (int64)vr$20 != 0ll ) goto label$431;
		label$432:;
		{
			fb$result$1 = 2ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$431:;
		int32 vr$24 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"cyan", 5ll );
		if( (int64)vr$24 != 0ll ) goto label$433;
		label$434:;
		{
			fb$result$1 = 3ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$433:;
		int32 vr$28 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"red", 4ll );
		if( (int64)vr$28 != 0ll ) goto label$435;
		label$436:;
		{
			fb$result$1 = 4ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$435:;
		int32 vr$32 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"magenta", 8ll );
		if( (int64)vr$32 != 0ll ) goto label$437;
		label$438:;
		{
			fb$result$1 = 5ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$437:;
		int32 vr$36 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"brown", 6ll );
		if( (int64)vr$36 != 0ll ) goto label$439;
		label$440:;
		{
			fb$result$1 = 6ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$439:;
		int32 vr$40 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"white", 6ll );
		if( (int64)vr$40 == 0ll ) goto label$442;
		label$443:;
		int32 vr$43 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"gray", 5ll );
		if( (int64)vr$43 != 0ll ) goto label$441;
		label$442:;
		{
			fb$result$1 = 7ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$441:;
		int32 vr$47 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"darkgray", 9ll );
		if( (int64)vr$47 != 0ll ) goto label$444;
		label$445:;
		{
			fb$result$1 = 8ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$444:;
		int32 vr$51 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"lightblue", 10ll );
		if( (int64)vr$51 != 0ll ) goto label$446;
		label$447:;
		{
			fb$result$1 = 9ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$446:;
		int32 vr$55 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"lightgreen", 11ll );
		if( (int64)vr$55 != 0ll ) goto label$448;
		label$449:;
		{
			fb$result$1 = 10ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$448:;
		int32 vr$59 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"lightcyan", 10ll );
		if( (int64)vr$59 != 0ll ) goto label$450;
		label$451:;
		{
			fb$result$1 = 11ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$450:;
		int32 vr$63 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"lightred", 9ll );
		if( (int64)vr$63 != 0ll ) goto label$452;
		label$453:;
		{
			fb$result$1 = 12ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$452:;
		int32 vr$67 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"lightmagenta", 13ll );
		if( (int64)vr$67 != 0ll ) goto label$454;
		label$455:;
		{
			fb$result$1 = 13ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$454:;
		int32 vr$71 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"yellow", 7ll );
		if( (int64)vr$71 != 0ll ) goto label$456;
		label$457:;
		{
			fb$result$1 = 14ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$456:;
		int32 vr$75 = fb_StrCompare( (void*)&TMP$90$2, -1ll, (void*)"brightwhite", 12ll );
		if( (int64)vr$75 != 0ll ) goto label$458;
		label$459:;
		{
			fb$result$1 = 15ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		goto label$426;
		label$458:;
		{
			fb$result$1 = 7ll;
			fb_StrDelete( (FBSTRING*)&TMP$90$2 );
			goto label$421;
		}
		label$460:;
		label$426:;
		fb_StrDelete( (FBSTRING*)&TMP$90$2 );
	}
	label$421:;
	return fb$result$1;
}

FBSTRING* GETDIRPATH_( FBSTRING* FILEPATH$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$461:;
	int64 LASTSLASH$1;
	LASTSLASH$1 = 0ll;
	{
		int64 I$2;
		int64 vr$1 = fb_StrLen( (void*)FILEPATH$1, -1ll );
		I$2 = vr$1;
		goto label$463;
		label$466:;
		{
			FBSTRING CH$3;
			FBSTRING* vr$2 = fb_StrMid( (FBSTRING*)FILEPATH$1, I$2, 1ll );
			fb_StrInit( (void*)&CH$3, -1ll, (void*)vr$2, -1ll, 0 );
			int32 vr$5 = fb_StrCompare( (void*)&CH$3, -1ll, (void*)"/", 2ll );
			int32 vr$9 = fb_StrCompare( (void*)&CH$3, -1ll, (void*)"\x5C", 2ll );
			if( ((int64)-((int64)vr$5 == 0ll) | (int64)-((int64)vr$9 == 0ll)) == 0ll ) goto label$468;
			{
				LASTSLASH$1 = I$2;
				fb_StrDelete( (FBSTRING*)&CH$3 );
				goto label$465;
			}
			label$468:;
			label$467:;
			fb_StrDelete( (FBSTRING*)&CH$3 );
		}
		label$464:;
		I$2 = I$2 + -1ll;
		label$463:;
		if( I$2 >= 1ll ) goto label$466;
		label$465:;
	}
	if( LASTSLASH$1 <= 0ll ) goto label$470;
	{
		FBSTRING* vr$16 = fb_LEFT( (FBSTRING*)FILEPATH$1, LASTSLASH$1 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$16, -1ll, 0 );
		goto label$462;
		label$470:;
	}
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
	goto label$462;
	label$462:;
	FBSTRING* vr$20 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$20;
}

FBSTRING* READFILE_( FBSTRING* FILEPATH$1 )
{
	int64 TMP$110$1;
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$471:;
	int64 FF$1;
	int32 vr$1 = fb_FileFree(  );
	FF$1 = (int64)vr$1;
	int32 vr$4 = fb_FileOpen( (FBSTRING*)FILEPATH$1, 0u, 1u, 0u, (int32)FF$1, 0 );
	if( (int64)vr$4 == 0ll ) goto label$474;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$472;
		label$474:;
	}
	int64 FSIZE$1;
	int64 vr$8 = fb_FileSize( (int32)FF$1 );
	FSIZE$1 = vr$8;
	if( FSIZE$1 <= 0ll ) goto label$475;
	TMP$110$1 = (int64)-(FSIZE$1 > 2147483647ll);
	goto label$478;
	label$475:;
	TMP$110$1 = -1ll;
	label$478:;
	if( TMP$110$1 == 0ll ) goto label$477;
	{
		fb_FileClose( (int32)FF$1 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$472;
	}
	label$477:;
	label$476:;
	FBSTRING BUF$1;
	FBSTRING* vr$12 = fb_SPACE( FSIZE$1 );
	fb_StrInit( (void*)&BUF$1, -1ll, (void*)vr$12, -1ll, 0 );
	fb_FileGetStrLarge( (int32)FF$1, 0ll, (void*)&BUF$1, -1ll );
	fb_FileClose( (int32)FF$1 );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&BUF$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&BUF$1 );
	goto label$472;
	fb_StrDelete( (FBSTRING*)&BUF$1 );
	label$472:;
	FBSTRING* vr$22 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$22;
}

FBSTRING* PREPROCESSINCLUDES_( FBSTRING* SRC$1, FBSTRING* BASEDIR$1, struct $7FBARRAYI8FBSTRINGE* INCLUDEDFILES$1, int64* INCCOUNT$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$479:;
	FBSTRING RESULT$1;
	fb_StrInit( (void*)&RESULT$1, -1ll, (void*)"", 1ll, 0 );
	int64 POSIC$1;
	POSIC$1 = 1ll;
	int64 TOTALLEN$1;
	int64 vr$2 = fb_StrLen( (void*)SRC$1, -1ll );
	TOTALLEN$1 = vr$2;
	label$481:;
	if( POSIC$1 > TOTALLEN$1 ) goto label$482;
	{
		int64 TMP$117$2;
		int64 NLPOS$2;
		FBSTRING* vr$3 = fb_StrAllocTempDescZEx( (char*)"\x0A", 1ll );
		int64 vr$4 = fb_StrInstr( POSIC$1, (FBSTRING*)SRC$1, (FBSTRING*)vr$3 );
		NLPOS$2 = vr$4;
		FBSTRING RAWLINE$2;
		__builtin_memset( &RAWLINE$2, 0, 24ll );
		if( NLPOS$2 <= 0ll ) goto label$484;
		{
			FBSTRING* vr$7 = fb_StrMid( (FBSTRING*)SRC$1, POSIC$1, NLPOS$2 - POSIC$1 );
			fb_StrAssign( (void*)&RAWLINE$2, -1ll, (void*)vr$7, -1ll, 0 );
			POSIC$1 = NLPOS$2 + 1ll;
		}
		goto label$483;
		label$484:;
		{
			FBSTRING* vr$10 = fb_StrMid( (FBSTRING*)SRC$1, POSIC$1, -1ll );
			fb_StrAssign( (void*)&RAWLINE$2, -1ll, (void*)vr$10, -1ll, 0 );
			POSIC$1 = TOTALLEN$1 + 1ll;
		}
		label$483:;
		FBSTRING* vr$14 = fb_RIGHT( (FBSTRING*)&RAWLINE$2, 1ll );
		int32 vr$15 = fb_StrCompare( (void*)vr$14, -1ll, (void*)"\x0D", 2ll );
		if( (int64)vr$15 != 0ll ) goto label$486;
		{
			int64 vr$18 = fb_StrLen( (void*)&RAWLINE$2, -1ll );
			FBSTRING* vr$21 = fb_LEFT( (FBSTRING*)&RAWLINE$2, vr$18 + -1ll );
			fb_StrAssign( (void*)&RAWLINE$2, -1ll, (void*)vr$21, -1ll, 0 );
			label$486:;
		}
		FBSTRING TRIMMED$2;
		FBSTRING* vr$24 = fb_TRIM( (FBSTRING*)&RAWLINE$2 );
		fb_StrInit( (void*)&TRIMMED$2, -1ll, (void*)vr$24, -1ll, 0 );
		FBSTRING* vr$27 = fb_LEFT( (FBSTRING*)&TRIMMED$2, 6ll );
		FBSTRING* vr$28 = fb_StrLcase2( (FBSTRING*)vr$27, 0 );
		int32 vr$29 = fb_StrCompare( (void*)vr$28, -1ll, (void*)"import", 7ll );
		if( (int64)vr$29 != 0ll ) goto label$487;
		int64 vr$32 = fb_StrLen( (void*)&TRIMMED$2, -1ll );
		FBSTRING* vr$35 = fb_StrMid( (FBSTRING*)&TRIMMED$2, 7ll, 1ll );
		int32 vr$36 = fb_StrCompare( (void*)vr$35, -1ll, (void*)" ", 2ll );
		FBSTRING* vr$41 = fb_StrMid( (FBSTRING*)&TRIMMED$2, 7ll, 1ll );
		int32 vr$42 = fb_StrCompare( (void*)vr$41, -1ll, (void*)"\x09", 2ll );
		FBSTRING* vr$47 = fb_StrMid( (FBSTRING*)&TRIMMED$2, 7ll, 1ll );
		int32 vr$48 = fb_StrCompare( (void*)vr$47, -1ll, (void*)"\x22", 2ll );
		TMP$117$2 = (int64)-(((((int64)-(vr$32 == 6ll) | (int64)-((int64)vr$36 == 0ll)) | (int64)-((int64)vr$42 == 0ll)) | (int64)-((int64)vr$48 == 0ll)) != 0ll);
		goto label$507;
		label$487:;
		TMP$117$2 = 0ll;
		label$507:;
		if( TMP$117$2 == 0ll ) goto label$489;
		{
			int64 TMP$118$3;
			int64 TMP$119$3;
			FBSTRING RESTLINE$3;
			FBSTRING* vr$54 = fb_StrMid( (FBSTRING*)&TRIMMED$2, 7ll, -1ll );
			FBSTRING* vr$55 = fb_TRIM( (FBSTRING*)vr$54 );
			fb_StrInit( (void*)&RESTLINE$3, -1ll, (void*)vr$55, -1ll, 0 );
			FBSTRING* vr$58 = fb_LEFT( (FBSTRING*)&RESTLINE$3, 1ll );
			int32 vr$59 = fb_StrCompare( (void*)vr$58, -1ll, (void*)"\x22", 2ll );
			if( (int64)vr$59 != 0ll ) goto label$490;
			FBSTRING* vr$62 = fb_RIGHT( (FBSTRING*)&RESTLINE$3, 1ll );
			int32 vr$63 = fb_StrCompare( (void*)vr$62, -1ll, (void*)"\x22", 2ll );
			TMP$118$3 = (int64)-((int64)vr$63 == 0ll);
			goto label$508;
			label$490:;
			TMP$118$3 = 0ll;
			label$508:;
			if( TMP$118$3 == 0ll ) goto label$491;
			int64 vr$67 = fb_StrLen( (void*)&RESTLINE$3, -1ll );
			TMP$119$3 = (int64)-(vr$67 >= 2ll);
			goto label$509;
			label$491:;
			TMP$119$3 = 0ll;
			label$509:;
			if( TMP$119$3 == 0ll ) goto label$493;
			{
				FBSTRING TMP$121$4;
				FBSTRING TMP$122$4;
				FBSTRING INCREL$4;
				int64 vr$70 = fb_StrLen( (void*)&RESTLINE$3, -1ll );
				FBSTRING* vr$73 = fb_StrMid( (FBSTRING*)&RESTLINE$3, 2ll, vr$70 + -2ll );
				fb_StrInit( (void*)&INCREL$4, -1ll, (void*)vr$73, -1ll, 0 );
				FBSTRING FULLPATH$4;
				FBSTRING* vr$75 = fb_StrAllocTempDescZEx( (char*)":", 1ll );
				int64 vr$77 = fb_StrInstr( 1ll, (FBSTRING*)&INCREL$4, (FBSTRING*)vr$75 );
				FBSTRING* vr$80 = fb_LEFT( (FBSTRING*)&INCREL$4, 1ll );
				int32 vr$81 = fb_StrCompare( (void*)vr$80, -1ll, (void*)"/", 2ll );
				FBSTRING* vr$86 = fb_LEFT( (FBSTRING*)&INCREL$4, 1ll );
				int32 vr$87 = fb_StrCompare( (void*)vr$86, -1ll, (void*)"\x5C", 2ll );
				if( (((int64)-(vr$77 > 0ll) | (int64)-((int64)vr$81 == 0ll)) | (int64)-((int64)vr$87 == 0ll)) == 0ll ) goto label$494;
				fb_StrInit( (void*)&TMP$121$4, -1ll, (void*)&INCREL$4, -1ll, 0 );
				goto label$510;
				label$494:;
				__builtin_memset( &TMP$122$4, 0, 24ll );
				FBSTRING* vr$96 = fb_StrConcat( &TMP$122$4, (void*)BASEDIR$1, -1ll, (void*)&INCREL$4, -1ll );
				fb_StrInit( (void*)&TMP$121$4, -1ll, (void*)vr$96, -1ll, 0 );
				label$510:;
				fb_StrInit( (void*)&FULLPATH$4, -1ll, (void*)&TMP$121$4, -1ll, 0 );
				fb_StrDelete( (FBSTRING*)&TMP$121$4 );
				FBSTRING LOWPATH$4;
				FBSTRING* vr$102 = fb_StrLcase2( (FBSTRING*)&FULLPATH$4, 0 );
				fb_StrInit( (void*)&LOWPATH$4, -1ll, (void*)vr$102, -1ll, 0 );
				boolean ALREADYINC$4;
				ALREADYINC$4 = (boolean)0ll;
				{
					int64 K$5;
					K$5 = 0ll;
					int64 TMP$123$5;
					TMP$123$5 = *INCCOUNT$1 + -1ll;
					goto label$495;
					label$498:;
					{
						int32 vr$111 = fb_StrCompare( (void*)((K$5 * 24ll) + *(int64*)INCLUDEDFILES$1), -1ll, (void*)&LOWPATH$4, -1ll );
						if( (int64)vr$111 != 0ll ) goto label$500;
						{
							ALREADYINC$4 = (boolean)1ll;
							goto label$497;
							label$500:;
						}
					}
					label$496:;
					K$5 = K$5 + 1ll;
					label$495:;
					if( K$5 <= TMP$123$5 ) goto label$498;
					label$497:;
				}
				if( (boolean)(ALREADYINC$4 == 0ll) == (boolean)0ll ) goto label$502;
				{
					int64 vr$116 = fb_ArrayUBound( (struct $7FBARRAYIKvE*)INCLUDEDFILES$1, 1ll );
					if( *INCCOUNT$1 <= vr$116 ) goto label$504;
					{
						FBSTRING TMP$125$6;
						__builtin_memset( &TMP$125$6, 0, 24ll );
						fb_StrAssign( (void*)&TMP$125$6, -1ll, (void*)"Import error: too many nested imports", 38ll, 0 );
						EVALERROR_( &TMP$125$6 );
						fb_StrDelete( (FBSTRING*)&TMP$125$6 );
						fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&RESULT$1, -1ll, 0 );
						fb_StrDelete( (FBSTRING*)&LOWPATH$4 );
						fb_StrDelete( (FBSTRING*)&FULLPATH$4 );
						fb_StrDelete( (FBSTRING*)&INCREL$4 );
						fb_StrDelete( (FBSTRING*)&RESTLINE$3 );
						fb_StrDelete( (FBSTRING*)&TRIMMED$2 );
						fb_StrDelete( (FBSTRING*)&RAWLINE$2 );
						fb_StrDelete( (FBSTRING*)&RESULT$1 );
						goto label$480;
					}
					label$504:;
					label$503:;
					fb_StrAssign( (void*)((*INCCOUNT$1 * 24ll) + *(int64*)INCLUDEDFILES$1), -1ll, (void*)&LOWPATH$4, -1ll, 0 );
					*INCCOUNT$1 = *INCCOUNT$1 + 1ll;
					FBSTRING SUBSRC$5;
					FBSTRING* vr$140 = READFILE_( &FULLPATH$4 );
					fb_StrInit( (void*)&SUBSRC$5, -1ll, (void*)vr$140, -1ll, 0 );
					int64 vr$143 = fb_StrLen( (void*)&SUBSRC$5, -1ll );
					if( vr$143 != 0ll ) goto label$506;
					{
						FBSTRING TMP$128$6;
						FBSTRING TMP$129$6;
						FBSTRING TMP$130$6;
						__builtin_memset( &TMP$130$6, 0, 24ll );
						__builtin_memset( &TMP$128$6, 0, 24ll );
						FBSTRING* vr$148 = fb_StrConcat( &TMP$128$6, (void*)"Import error: Could not read file \x22", 36ll, (void*)&FULLPATH$4, -1ll );
						__builtin_memset( &TMP$129$6, 0, 24ll );
						FBSTRING* vr$151 = fb_StrConcat( &TMP$129$6, (void*)vr$148, -1ll, (void*)"\x22", 2ll );
						fb_StrAssign( (void*)&TMP$130$6, -1ll, (void*)vr$151, -1ll, 0 );
						EVALERROR_( &TMP$130$6 );
						fb_StrDelete( (FBSTRING*)&TMP$130$6 );
						fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&RESULT$1, -1ll, 0 );
						fb_StrDelete( (FBSTRING*)&SUBSRC$5 );
						fb_StrDelete( (FBSTRING*)&LOWPATH$4 );
						fb_StrDelete( (FBSTRING*)&FULLPATH$4 );
						fb_StrDelete( (FBSTRING*)&INCREL$4 );
						fb_StrDelete( (FBSTRING*)&RESTLINE$3 );
						fb_StrDelete( (FBSTRING*)&TRIMMED$2 );
						fb_StrDelete( (FBSTRING*)&RAWLINE$2 );
						fb_StrDelete( (FBSTRING*)&RESULT$1 );
						goto label$480;
					}
					goto label$505;
					label$506:;
					{
						FBSTRING TMP$131$6;
						FBSTRING TMP$132$6;
						FBSTRING TMP$133$6;
						__builtin_memset( &TMP$131$6, 0, 24ll );
						FBSTRING* vr$167 = GETDIRPATH_( &FULLPATH$4 );
						fb_StrAssign( (void*)&TMP$131$6, -1ll, (void*)vr$167, -1ll, 0 );
						FBSTRING* vr$171 = PREPROCESSINCLUDES_( &SUBSRC$5, &TMP$131$6, INCLUDEDFILES$1, INCCOUNT$1 );
						__builtin_memset( &TMP$132$6, 0, 24ll );
						FBSTRING* vr$174 = fb_StrConcat( &TMP$132$6, (void*)vr$171, -1ll, (void*)"\x0A", 2ll );
						__builtin_memset( &TMP$133$6, 0, 24ll );
						FBSTRING* vr$178 = fb_StrConcat( &TMP$133$6, (void*)&RESULT$1, -1ll, (void*)vr$174, -1ll );
						fb_StrAssign( (void*)&RESULT$1, -1ll, (void*)vr$178, -1ll, 0 );
						fb_StrDelete( (FBSTRING*)&TMP$131$6 );
					}
					label$505:;
					fb_StrDelete( (FBSTRING*)&SUBSRC$5 );
				}
				label$502:;
				label$501:;
				fb_StrDelete( (FBSTRING*)&LOWPATH$4 );
				fb_StrDelete( (FBSTRING*)&FULLPATH$4 );
				fb_StrDelete( (FBSTRING*)&INCREL$4 );
				fb_StrDelete( (FBSTRING*)&RESTLINE$3 );
				fb_StrDelete( (FBSTRING*)&TRIMMED$2 );
				fb_StrDelete( (FBSTRING*)&RAWLINE$2 );
				goto label$481;
				fb_StrDelete( (FBSTRING*)&LOWPATH$4 );
				fb_StrDelete( (FBSTRING*)&FULLPATH$4 );
				fb_StrDelete( (FBSTRING*)&INCREL$4 );
			}
			label$493:;
			label$492:;
			fb_StrDelete( (FBSTRING*)&RESTLINE$3 );
		}
		label$489:;
		label$488:;
		fb_StrConcatAssign( (void*)&RESULT$1, -1ll, (void*)&RAWLINE$2, -1ll, 0 );
		fb_StrConcatAssign( (void*)&RESULT$1, -1ll, (void*)"\x0A", 2ll, 0 );
		fb_StrDelete( (FBSTRING*)&TRIMMED$2 );
		fb_StrDelete( (FBSTRING*)&RAWLINE$2 );
	}
	goto label$481;
	label$482:;
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&RESULT$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&RESULT$1 );
	goto label$480;
	fb_StrDelete( (FBSTRING*)&RESULT$1 );
	label$480:;
	FBSTRING* vr$202 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$202;
}

void FREETOKENLIST_( struct $10TOKENLISTT* TL$1 )
{
	label$526:;
	if( TL$1 != (struct $10TOKENLISTT*)0ull ) goto label$529;
	{
		goto label$527;
		label$529:;
	}
	if( *(struct $6TOKENT**)((uint8*)TL$1 + 16ll) == (struct $6TOKENT*)0ull ) goto label$531;
	{
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$139$3;
			TMP$139$3 = *(int64*)TL$1 + -1ll;
			goto label$532;
			label$535:;
			{
				fb_StrAssign( (void*)((uint8*)*(struct $6TOKENT**)((uint8*)TL$1 + 16ll) + (I$3 << (5ll & 63ll))), -1ll, (void*)"", 1ll, 0 );
			}
			label$533:;
			I$3 = I$3 + 1ll;
			label$532:;
			if( I$3 <= TMP$139$3 ) goto label$535;
			label$534:;
		}
		free( *(void**)((uint8*)TL$1 + 16ll) );
	}
	label$531:;
	label$530:;
	free( (void*)TL$1 );
	label$527:;
}

struct $10TOKENLISTT* TOKENIZE_( FBSTRING* SRC$1 )
{
	FBSTRING TMP$253$1;
	struct $10TOKENLISTT* fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$544:;
	struct $10TOKENLISTT* TL$1;
	void* vr$1 = calloc( 24ull, 1ull );
	TL$1 = (struct $10TOKENLISTT*)vr$1;
	if( TL$1 != (struct $10TOKENLISTT*)0ull ) goto label$547;
	{
		fb$result$1 = (struct $10TOKENLISTT*)0ull;
		goto label$545;
		label$547:;
	}
	$10TOKENIZEST STATE$1;
	STATE$1 = 0ll;
	int64 I$1;
	I$1 = 1ll;
	int64 N$1;
	int64 vr$2 = fb_StrLen( (void*)SRC$1, -1ll );
	N$1 = vr$2;
	boolean ATLINESTART$1;
	ATLINESTART$1 = (boolean)1ll;
	boolean ATSTMTSTART$1;
	ATSTMTSTART$1 = (boolean)1ll;
	label$548:;
	if( I$1 > N$1 ) goto label$549;
	{
		FBSTRING TMP$140$2;
		FBSTRING CH$2;
		FBSTRING* vr$3 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
		fb_StrInit( (void*)&CH$2, -1ll, (void*)vr$3, -1ll, 0 );
		FBSTRING NXT$2;
		if( I$1 >= N$1 ) goto label$550;
		FBSTRING* vr$6 = fb_StrMid( (FBSTRING*)SRC$1, I$1 + 1ll, 1ll );
		fb_StrInit( (void*)&TMP$140$2, -1ll, (void*)vr$6, -1ll, 0 );
		goto label$713;
		label$550:;
		fb_StrInit( (void*)&TMP$140$2, -1ll, (void*)"", 1ll, 0 );
		label$713:;
		fb_StrInit( (void*)&NXT$2, -1ll, (void*)&TMP$140$2, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&TMP$140$2 );
		{
			if( STATE$1 != 3ll ) goto label$552;
			label$553:;
			{
				int32 vr$13 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"'", 2ll );
				int32 vr$17 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"/", 2ll );
				if( ((int64)-((int64)vr$13 == 0ll) & (int64)-((int64)vr$17 == 0ll)) == 0ll ) goto label$555;
				{
					STATE$1 = 0ll;
					I$1 = I$1 + 2ll;
				}
				goto label$554;
				label$555:;
				{
					int32 vr$23 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"\x0A", 2ll );
					if( (int64)vr$23 != 0ll ) goto label$557;
					{
						FBSTRING TMP$143$6;
						__builtin_memset( &TMP$143$6, 0, 24ll );
						fb_StrAssign( (void*)&TMP$143$6, -1ll, (void*)"\x5Cn", 3ll, 0 );
						ADDTOKEN_( TL$1, 10ll, &TMP$143$6 );
						fb_StrDelete( (FBSTRING*)&TMP$143$6 );
						ATLINESTART$1 = (boolean)1ll;
						ATSTMTSTART$1 = (boolean)1ll;
						label$557:;
					}
					I$1 = I$1 + 1ll;
				}
				label$554:;
			}
			goto label$551;
			label$552:;
			if( STATE$1 != 2ll ) goto label$558;
			label$559:;
			{
				int32 vr$31 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"\x0A", 2ll );
				if( (int64)vr$31 != 0ll ) goto label$561;
				{
					FBSTRING TMP$144$5;
					STATE$1 = 0ll;
					__builtin_memset( &TMP$144$5, 0, 24ll );
					fb_StrAssign( (void*)&TMP$144$5, -1ll, (void*)"\x5Cn", 3ll, 0 );
					ADDTOKEN_( TL$1, 10ll, &TMP$144$5 );
					fb_StrDelete( (FBSTRING*)&TMP$144$5 );
					ATLINESTART$1 = (boolean)1ll;
					ATSTMTSTART$1 = (boolean)1ll;
				}
				label$561:;
				label$560:;
				I$1 = I$1 + 1ll;
			}
			goto label$551;
			label$558:;
			if( STATE$1 != 1ll ) goto label$562;
			label$563:;
			{
				FBSTRING SBUF$4;
				fb_StrInit( (void*)&SBUF$4, -1ll, (void*)"", 1ll, 0 );
				boolean CLOSED$4;
				CLOSED$4 = (boolean)0ll;
				label$564:;
				if( I$1 > N$1 ) goto label$565;
				{
					int64 TMP$146$5;
					FBSTRING SC$5;
					FBSTRING* vr$39 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
					fb_StrInit( (void*)&SC$5, -1ll, (void*)vr$39, -1ll, 0 );
					int32 vr$42 = fb_StrCompare( (void*)&SC$5, -1ll, (void*)"\x22", 2ll );
					if( (int64)vr$42 != 0ll ) goto label$567;
					{
						int64 TMP$145$6;
						if( I$1 >= N$1 ) goto label$568;
						FBSTRING* vr$45 = fb_StrMid( (FBSTRING*)SRC$1, I$1 + 1ll, 1ll );
						int32 vr$46 = fb_StrCompare( (void*)vr$45, -1ll, (void*)"\x22", 2ll );
						TMP$145$6 = (int64)-((int64)vr$46 == 0ll);
						goto label$714;
						label$568:;
						TMP$145$6 = 0ll;
						label$714:;
						if( TMP$145$6 == 0ll ) goto label$570;
						{
							fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x22", 2ll, 0 );
							I$1 = I$1 + 2ll;
						}
						goto label$569;
						label$570:;
						{
							I$1 = I$1 + 1ll;
							STATE$1 = 0ll;
							CLOSED$4 = (boolean)1ll;
							fb_StrDelete( (FBSTRING*)&SC$5 );
							goto label$565;
						}
						label$569:;
					}
					goto label$566;
					label$567:;
					int32 vr$54 = fb_StrCompare( (void*)&SC$5, -1ll, (void*)"\x5C", 2ll );
					if( (int64)vr$54 != 0ll ) goto label$572;
					TMP$146$5 = (int64)-(I$1 < N$1);
					goto label$715;
					label$572:;
					TMP$146$5 = 0ll;
					label$715:;
					if( TMP$146$5 == 0ll ) goto label$571;
					{
						FBSTRING ESC$6;
						FBSTRING* vr$58 = fb_StrMid( (FBSTRING*)SRC$1, I$1 + 1ll, 1ll );
						fb_StrInit( (void*)&ESC$6, -1ll, (void*)vr$58, -1ll, 0 );
						{
							int32 vr$61 = fb_StrCompare( (void*)&ESC$6, -1ll, (void*)"n", 2ll );
							if( (int64)vr$61 != 0ll ) goto label$574;
							label$575:;
							{
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x0A", 2ll, 0 );
								I$1 = I$1 + 2ll;
							}
							goto label$573;
							label$574:;
							int32 vr$66 = fb_StrCompare( (void*)&ESC$6, -1ll, (void*)"r", 2ll );
							if( (int64)vr$66 != 0ll ) goto label$576;
							label$577:;
							{
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x0D", 2ll, 0 );
								I$1 = I$1 + 2ll;
							}
							goto label$573;
							label$576:;
							int32 vr$71 = fb_StrCompare( (void*)&ESC$6, -1ll, (void*)"t", 2ll );
							if( (int64)vr$71 != 0ll ) goto label$578;
							label$579:;
							{
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x09", 2ll, 0 );
								I$1 = I$1 + 2ll;
							}
							goto label$573;
							label$578:;
							int32 vr$76 = fb_StrCompare( (void*)&ESC$6, -1ll, (void*)"\x22", 2ll );
							if( (int64)vr$76 != 0ll ) goto label$580;
							label$581:;
							{
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x22", 2ll, 0 );
								I$1 = I$1 + 2ll;
							}
							goto label$573;
							label$580:;
							int32 vr$81 = fb_StrCompare( (void*)&ESC$6, -1ll, (void*)"\x5C", 2ll );
							if( (int64)vr$81 != 0ll ) goto label$582;
							label$583:;
							{
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x5C", 2ll, 0 );
								I$1 = I$1 + 2ll;
							}
							goto label$573;
							label$582:;
							int32 vr$86 = fb_StrCompare( (void*)&ESC$6, -1ll, (void*)"0", 2ll );
							if( (int64)vr$86 != 0ll ) goto label$584;
							label$585:;
							{
								FBSTRING* vr$88 = fb_CHR( 1, 0ll );
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)vr$88, -1ll, 0 );
								I$1 = I$1 + 2ll;
							}
							goto label$573;
							label$584:;
							int32 vr$92 = fb_StrCompare( (void*)&ESC$6, -1ll, (void*)"x", 2ll );
							if( (int64)vr$92 != 0ll ) goto label$586;
							label$587:;
							{
								if( (I$1 + 3ll) > N$1 ) goto label$589;
								{
									FBSTRING TMP$153$9;
									FBSTRING TMP$154$9;
									FBSTRING* vr$96 = fb_StrMid( (FBSTRING*)SRC$1, I$1 + 2ll, 2ll );
									__builtin_memset( &TMP$153$9, 0, 24ll );
									FBSTRING* vr$99 = fb_StrConcat( &TMP$153$9, (void*)"&H", 3ll, (void*)vr$96, -1ll );
									double vr$100 = fb_VAL( (FBSTRING*)vr$99 );
									FBSTRING* vr$102 = fb_CHR( 1, fb_D2L( vr$100 ) );
									__builtin_memset( &TMP$154$9, 0, 24ll );
									FBSTRING* vr$106 = fb_StrConcat( &TMP$154$9, (void*)&SBUF$4, -1ll, (void*)vr$102, -1ll );
									fb_StrAssign( (void*)&SBUF$4, -1ll, (void*)vr$106, -1ll, 0 );
									I$1 = I$1 + 4ll;
								}
								goto label$588;
								label$589:;
								{
									fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x5Cx", 3ll, 0 );
									I$1 = I$1 + 2ll;
								}
								label$588:;
							}
							goto label$573;
							label$586:;
							{
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)"\x5C", 2ll, 0 );
								fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)&ESC$6, -1ll, 0 );
								I$1 = I$1 + 2ll;
							}
							label$590:;
							label$573:;
						}
						fb_StrDelete( (FBSTRING*)&ESC$6 );
					}
					goto label$566;
					label$571:;
					{
						fb_StrConcatAssign( (void*)&SBUF$4, -1ll, (void*)&SC$5, -1ll, 0 );
						I$1 = I$1 + 1ll;
					}
					label$566:;
					fb_StrDelete( (FBSTRING*)&SC$5 );
				}
				goto label$564;
				label$565:;
				if( (boolean)(CLOSED$4 == 0ll) == (boolean)0ll ) goto label$592;
				{
					FBSTRING TMP$157$5;
					__builtin_memset( &TMP$157$5, 0, 24ll );
					fb_StrAssign( (void*)&TMP$157$5, -1ll, (void*)"Unterminated string literal", 28ll, 0 );
					EVALERROR_( &TMP$157$5 );
					fb_StrDelete( (FBSTRING*)&TMP$157$5 );
					label$592:;
				}
				ADDTOKEN_( TL$1, 2ll, &SBUF$4 );
				ATLINESTART$1 = (boolean)0ll;
				ATSTMTSTART$1 = (boolean)0ll;
				fb_StrDelete( (FBSTRING*)&SBUF$4 );
			}
			goto label$551;
			label$562:;
			if( STATE$1 != 0ll ) goto label$593;
			label$594:;
			{
				boolean TMP$160$4;
				boolean TMP$161$4;
				int32 vr$128 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"\x0D", 2ll );
				if( (int64)vr$128 != 0ll ) goto label$596;
				{
					I$1 = I$1 + 1ll;
				}
				goto label$595;
				label$596:;
				int32 vr$132 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"\x0A", 2ll );
				if( (int64)vr$132 != 0ll ) goto label$597;
				{
					FBSTRING TMP$158$5;
					__builtin_memset( &TMP$158$5, 0, 24ll );
					fb_StrAssign( (void*)&TMP$158$5, -1ll, (void*)"\x5Cn", 3ll, 0 );
					ADDTOKEN_( TL$1, 10ll, &TMP$158$5 );
					fb_StrDelete( (FBSTRING*)&TMP$158$5 );
					ATLINESTART$1 = (boolean)1ll;
					ATSTMTSTART$1 = (boolean)1ll;
					I$1 = I$1 + 1ll;
				}
				goto label$595;
				label$597:;
				int32 vr$140 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)" ", 2ll );
				int32 vr$144 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"\x09", 2ll );
				if( ((int64)-((int64)vr$140 == 0ll) | (int64)-((int64)vr$144 == 0ll)) == 0ll ) goto label$598;
				{
					I$1 = I$1 + 1ll;
				}
				goto label$595;
				label$598:;
				int32 vr$150 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"/", 2ll );
				int32 vr$154 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"'", 2ll );
				if( ((int64)-((int64)vr$150 == 0ll) & (int64)-((int64)vr$154 == 0ll)) == 0ll ) goto label$599;
				{
					STATE$1 = 3ll;
					I$1 = I$1 + 2ll;
				}
				goto label$595;
				label$599:;
				int32 vr$160 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"'", 2ll );
				if( (int64)vr$160 != 0ll ) goto label$600;
				{
					STATE$1 = 2ll;
					I$1 = I$1 + 1ll;
				}
				goto label$595;
				label$600:;
				int32 vr$164 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"\x22", 2ll );
				if( (int64)vr$164 != 0ll ) goto label$601;
				{
					STATE$1 = 1ll;
					I$1 = I$1 + 1ll;
				}
				goto label$595;
				label$601:;
				boolean vr$168 = ISDIGIT_( &CH$2 );
				if( vr$168 != (boolean)0ll ) goto label$604;
				int32 vr$170 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)".", 2ll );
				if( (boolean)((int64)-((int64)vr$170 == 0ll) != 0ll) == (boolean)0ll ) goto label$603;
				boolean vr$175 = ISDIGIT_( &NXT$2 );
				TMP$160$4 = (boolean)(vr$175 != (boolean)0ll);
				goto label$717;
				label$603:;
				TMP$160$4 = (boolean)0ll;
				label$717:;
				TMP$161$4 = (boolean)(TMP$160$4 != (boolean)0ll);
				goto label$716;
				label$604:;
				TMP$161$4 = (boolean)1ll;
				label$716:;
				if( TMP$161$4 == (boolean)0ll ) goto label$602;
				{
					int64 TMP$173$5;
					FBSTRING NUMSTR$5;
					fb_StrInit( (void*)&NUMSTR$5, -1ll, (void*)"", 1ll, 0 );
					boolean HASDOT$5;
					HASDOT$5 = (boolean)0ll;
					boolean HASEXP$5;
					HASEXP$5 = (boolean)0ll;
					boolean HASSLASH$5;
					HASSLASH$5 = (boolean)0ll;
					int64 EXPDIGITS$5;
					EXPDIGITS$5 = 0ll;
					label$605:;
					if( I$1 > N$1 ) goto label$606;
					{
						FBSTRING TMP$162$6;
						FBSTRING NC$6;
						FBSTRING* vr$179 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
						fb_StrInit( (void*)&NC$6, -1ll, (void*)vr$179, -1ll, 0 );
						FBSTRING NNEXT$6;
						if( I$1 >= N$1 ) goto label$607;
						FBSTRING* vr$182 = fb_StrMid( (FBSTRING*)SRC$1, I$1 + 1ll, 1ll );
						fb_StrInit( (void*)&TMP$162$6, -1ll, (void*)vr$182, -1ll, 0 );
						goto label$718;
						label$607:;
						fb_StrInit( (void*)&TMP$162$6, -1ll, (void*)"", 1ll, 0 );
						label$718:;
						fb_StrInit( (void*)&NNEXT$6, -1ll, (void*)&TMP$162$6, -1ll, 0 );
						fb_StrDelete( (FBSTRING*)&TMP$162$6 );
						boolean vr$189 = ISDIGIT_( &NC$6 );
						if( vr$189 == (boolean)0ll ) goto label$609;
						{
							fb_StrConcatAssign( (void*)&NUMSTR$5, -1ll, (void*)&NC$6, -1ll, 0 );
							I$1 = I$1 + 1ll;
							if( HASEXP$5 == (boolean)0ll ) goto label$611;
							{
								EXPDIGITS$5 = EXPDIGITS$5 + 1ll;
								label$611:;
							}
						}
						goto label$608;
						label$609:;
						int32 vr$195 = fb_StrCompare( (void*)&NC$6, -1ll, (void*)".", 2ll );
						if( (boolean)((boolean)((boolean)((boolean)((int64)-((int64)vr$195 == 0ll) != 0ll) & (boolean)(HASDOT$5 == 0ll)) & (boolean)(HASEXP$5 == 0ll)) & (boolean)(HASSLASH$5 == 0ll)) == (boolean)0ll ) goto label$612;
						{
							HASDOT$5 = (boolean)1ll;
							fb_StrConcatAssign( (void*)&NUMSTR$5, -1ll, (void*)&NC$6, -1ll, 0 );
							I$1 = I$1 + 1ll;
						}
						goto label$608;
						label$612:;
						FBSTRING* vr$209 = fb_StrLcase2( (FBSTRING*)&NC$6, 0 );
						int32 vr$210 = fb_StrCompare( (void*)vr$209, -1ll, (void*)"e", 2ll );
						if( (boolean)((boolean)((boolean)((int64)-((int64)vr$210 == 0ll) != 0ll) & (boolean)(HASEXP$5 == 0ll)) & (boolean)(HASSLASH$5 == 0ll)) == (boolean)0ll ) goto label$613;
						{
							int64 TMP$166$7;
							HASEXP$5 = (boolean)1ll;
							EXPDIGITS$5 = 0ll;
							fb_StrConcatAssign( (void*)&NUMSTR$5, -1ll, (void*)&NC$6, -1ll, 0 );
							I$1 = I$1 + 1ll;
							if( I$1 > N$1 ) goto label$614;
							FBSTRING* vr$221 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
							int32 vr$222 = fb_StrCompare( (void*)vr$221, -1ll, (void*)"+", 2ll );
							FBSTRING* vr$225 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
							int32 vr$226 = fb_StrCompare( (void*)vr$225, -1ll, (void*)"-", 2ll );
							TMP$166$7 = (int64)-(((int64)-((int64)vr$222 == 0ll) | (int64)-((int64)vr$226 == 0ll)) != 0ll);
							goto label$719;
							label$614:;
							TMP$166$7 = 0ll;
							label$719:;
							if( TMP$166$7 == 0ll ) goto label$616;
							{
								FBSTRING TMP$167$8;
								FBSTRING* vr$231 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
								__builtin_memset( &TMP$167$8, 0, 24ll );
								FBSTRING* vr$235 = fb_StrConcat( &TMP$167$8, (void*)&NUMSTR$5, -1ll, (void*)vr$231, -1ll );
								fb_StrAssign( (void*)&NUMSTR$5, -1ll, (void*)vr$235, -1ll, 0 );
								I$1 = I$1 + 1ll;
							}
							label$616:;
							label$615:;
						}
						goto label$608;
						label$613:;
						int32 vr$239 = fb_StrCompare( (void*)&NC$6, -1ll, (void*)"/", 2ll );
						boolean vr$250 = ISDIGIT_( &NNEXT$6 );
						if( (boolean)((boolean)((boolean)((boolean)((boolean)((int64)-((int64)vr$239 == 0ll) != 0ll) & (boolean)(HASDOT$5 == 0ll)) & (boolean)(HASEXP$5 == 0ll)) & (boolean)(HASSLASH$5 == 0ll)) & vr$250) == (boolean)0ll ) goto label$617;
						{
							FBSTRING TMP$168$7;
							int64 TMP$169$7;
							int64 TMP$170$7;
							int64 LOOK$7;
							LOOK$7 = I$1 + 1ll;
							label$618:;
							if( LOOK$7 > N$1 ) goto label$620;
							__builtin_memset( &TMP$168$7, 0, 24ll );
							FBSTRING* vr$254 = fb_StrMid( (FBSTRING*)SRC$1, LOOK$7, 1ll );
							fb_StrAssign( (void*)&TMP$168$7, -1ll, (void*)vr$254, -1ll, 0 );
							boolean vr$257 = ISDIGIT_( &TMP$168$7 );
							TMP$169$7 = (int64)-((int64)-vr$257 != 0ll);
							fb_StrDelete( (FBSTRING*)&TMP$168$7 );
							goto label$720;
							label$620:;
							TMP$169$7 = 0ll;
							label$720:;
							if( TMP$169$7 == 0ll ) goto label$619;
							{
								LOOK$7 = LOOK$7 + 1ll;
							}
							goto label$618;
							label$619:;
							if( LOOK$7 > N$1 ) goto label$621;
							FBSTRING* vr$262 = fb_StrMid( (FBSTRING*)SRC$1, LOOK$7, 1ll );
							FBSTRING* vr$263 = fb_StrLcase2( (FBSTRING*)vr$262, 0 );
							int32 vr$264 = fb_StrCompare( (void*)vr$263, -1ll, (void*)"r", 2ll );
							TMP$170$7 = (int64)-((int64)vr$264 == 0ll);
							goto label$721;
							label$621:;
							TMP$170$7 = 0ll;
							label$721:;
							if( TMP$170$7 == 0ll ) goto label$623;
							{
								HASSLASH$5 = (boolean)1ll;
								fb_StrConcatAssign( (void*)&NUMSTR$5, -1ll, (void*)&NC$6, -1ll, 0 );
								I$1 = I$1 + 1ll;
							}
							goto label$622;
							label$623:;
							{
								fb_StrDelete( (FBSTRING*)&NNEXT$6 );
								fb_StrDelete( (FBSTRING*)&NC$6 );
								goto label$606;
							}
							label$622:;
						}
						goto label$608;
						label$617:;
						FBSTRING* vr$273 = fb_StrLcase2( (FBSTRING*)&NC$6, 0 );
						int32 vr$274 = fb_StrCompare( (void*)vr$273, -1ll, (void*)"r", 2ll );
						FBSTRING* vr$278 = fb_StrLcase2( (FBSTRING*)&NC$6, 0 );
						int32 vr$279 = fb_StrCompare( (void*)vr$278, -1ll, (void*)"i", 2ll );
						FBSTRING* vr$284 = fb_StrLcase2( (FBSTRING*)&NC$6, 0 );
						int32 vr$285 = fb_StrCompare( (void*)vr$284, -1ll, (void*)"j", 2ll );
						if( (((int64)-((int64)vr$274 == 0ll) | (int64)-((int64)vr$279 == 0ll)) | (int64)-((int64)vr$285 == 0ll)) == 0ll ) goto label$624;
						{
							fb_StrConcatAssign( (void*)&NUMSTR$5, -1ll, (void*)&NC$6, -1ll, 0 );
							I$1 = I$1 + 1ll;
							fb_StrDelete( (FBSTRING*)&NNEXT$6 );
							fb_StrDelete( (FBSTRING*)&NC$6 );
							goto label$606;
						}
						goto label$608;
						label$624:;
						{
							fb_StrDelete( (FBSTRING*)&NNEXT$6 );
							fb_StrDelete( (FBSTRING*)&NC$6 );
							goto label$606;
						}
						label$608:;
						fb_StrDelete( (FBSTRING*)&NNEXT$6 );
						fb_StrDelete( (FBSTRING*)&NC$6 );
					}
					goto label$605;
					label$606:;
					if( (int64)-HASEXP$5 == 0ll ) goto label$625;
					TMP$173$5 = (int64)-(EXPDIGITS$5 == 0ll);
					goto label$722;
					label$625:;
					TMP$173$5 = 0ll;
					label$722:;
					if( TMP$173$5 == 0ll ) goto label$627;
					{
						FBSTRING TMP$175$6;
						FBSTRING TMP$176$6;
						__builtin_memset( &TMP$176$6, 0, 24ll );
						__builtin_memset( &TMP$175$6, 0, 24ll );
						FBSTRING* vr$304 = fb_StrConcat( &TMP$175$6, (void*)"Malformed number: ", 19ll, (void*)&NUMSTR$5, -1ll );
						fb_StrAssign( (void*)&TMP$176$6, -1ll, (void*)vr$304, -1ll, 0 );
						EVALERROR_( &TMP$176$6 );
						fb_StrDelete( (FBSTRING*)&TMP$176$6 );
						label$627:;
					}
					ADDTOKEN_( TL$1, 1ll, &NUMSTR$5 );
					ATLINESTART$1 = (boolean)0ll;
					ATSTMTSTART$1 = (boolean)0ll;
					fb_StrDelete( (FBSTRING*)&NUMSTR$5 );
				}
				goto label$595;
				label$602:;
				boolean vr$311 = ISALPHA_( &CH$2 );
				if( vr$311 == (boolean)0ll ) goto label$628;
				{
					int64 TMP$179$5;
					int64 TMP$180$5;
					int64 TMP$181$5;
					FBSTRING WORDSTR$5;
					fb_StrInit( (void*)&WORDSTR$5, -1ll, (void*)"", 1ll, 0 );
					label$629:;
					if( I$1 > N$1 ) goto label$630;
					{
						FBSTRING WC$6;
						FBSTRING* vr$313 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
						fb_StrInit( (void*)&WC$6, -1ll, (void*)vr$313, -1ll, 0 );
						boolean vr$316 = ISALPHA_( &WC$6 );
						boolean vr$318 = ISDIGIT_( &WC$6 );
						int32 vr$322 = fb_StrCompare( (void*)&WC$6, -1ll, (void*)"$", 2ll );
						if( ((int64)-(boolean)(vr$316 | vr$318) | (int64)-((int64)vr$322 == 0ll)) == 0ll ) goto label$632;
						{
							fb_StrConcatAssign( (void*)&WORDSTR$5, -1ll, (void*)&WC$6, -1ll, 0 );
							I$1 = I$1 + 1ll;
							int32 vr$330 = fb_StrCompare( (void*)&WC$6, -1ll, (void*)"$", 2ll );
							if( (int64)vr$330 != 0ll ) goto label$634;
							{
								fb_StrDelete( (FBSTRING*)&WC$6 );
								goto label$630;
								label$634:;
							}
						}
						goto label$631;
						label$632:;
						{
							fb_StrDelete( (FBSTRING*)&WC$6 );
							goto label$630;
						}
						label$631:;
						fb_StrDelete( (FBSTRING*)&WC$6 );
					}
					goto label$629;
					label$630:;
					FBSTRING* vr$336 = fb_StrLcase2( (FBSTRING*)&WORDSTR$5, 0 );
					int32 vr$337 = fb_StrCompare( (void*)vr$336, -1ll, (void*)"rem", 4ll );
					if( (int64)vr$337 != 0ll ) goto label$635;
					TMP$179$5 = (int64)-((int64)-ATSTMTSTART$1 != 0ll);
					goto label$723;
					label$635:;
					TMP$179$5 = 0ll;
					label$723:;
					if( TMP$179$5 == 0ll ) goto label$637;
					{
						STATE$1 = 2ll;
					}
					goto label$636;
					label$637:;
					if( (int64)-ATLINESTART$1 == 0ll ) goto label$639;
					TMP$180$5 = (int64)-(I$1 <= N$1);
					goto label$724;
					label$639:;
					TMP$180$5 = 0ll;
					label$724:;
					if( TMP$180$5 == 0ll ) goto label$640;
					FBSTRING* vr$343 = fb_StrMid( (FBSTRING*)SRC$1, I$1, 1ll );
					int32 vr$344 = fb_StrCompare( (void*)vr$343, -1ll, (void*)":", 2ll );
					TMP$181$5 = (int64)-((int64)vr$344 == 0ll);
					goto label$725;
					label$640:;
					TMP$181$5 = 0ll;
					label$725:;
					if( TMP$181$5 == 0ll ) goto label$638;
					{
						FBSTRING TMP$182$6;
						FBSTRING TMP$183$6;
						__builtin_memset( &TMP$183$6, 0, 24ll );
						__builtin_memset( &TMP$182$6, 0, 24ll );
						FBSTRING* vr$351 = fb_StrConcat( &TMP$182$6, (void*)&WORDSTR$5, -1ll, (void*)":", 2ll );
						fb_StrAssign( (void*)&TMP$183$6, -1ll, (void*)vr$351, -1ll, 0 );
						ADDTOKEN_( TL$1, 11ll, &TMP$183$6 );
						fb_StrDelete( (FBSTRING*)&TMP$183$6 );
						I$1 = I$1 + 1ll;
						ATLINESTART$1 = (boolean)0ll;
						ATSTMTSTART$1 = (boolean)1ll;
					}
					goto label$636;
					label$638:;
					{
						ADDTOKEN_( TL$1, 0ll, &WORDSTR$5 );
						ATLINESTART$1 = (boolean)0ll;
						ATSTMTSTART$1 = (boolean)1ll;
					}
					label$636:;
					fb_StrDelete( (FBSTRING*)&WORDSTR$5 );
				}
				goto label$595;
				label$628:;
				{
					boolean OPENSSTMT$5;
					OPENSSTMT$5 = (boolean)0ll;
					{
						int32 vr$359 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"(", 2ll );
						if( (int64)vr$359 != 0ll ) goto label$642;
						label$643:;
						{
							FBSTRING TMP$185$7;
							__builtin_memset( &TMP$185$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$185$7, -1ll, (void*)"(", 2ll, 0 );
							ADDTOKEN_( TL$1, 4ll, &TMP$185$7 );
							fb_StrDelete( (FBSTRING*)&TMP$185$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$642:;
						int32 vr$367 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)")", 2ll );
						if( (int64)vr$367 != 0ll ) goto label$644;
						label$645:;
						{
							FBSTRING TMP$187$7;
							__builtin_memset( &TMP$187$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$187$7, -1ll, (void*)")", 2ll, 0 );
							ADDTOKEN_( TL$1, 5ll, &TMP$187$7 );
							fb_StrDelete( (FBSTRING*)&TMP$187$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$644:;
						int32 vr$375 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"{", 2ll );
						if( (int64)vr$375 != 0ll ) goto label$646;
						label$647:;
						{
							FBSTRING TMP$189$7;
							__builtin_memset( &TMP$189$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$189$7, -1ll, (void*)"{", 2ll, 0 );
							ADDTOKEN_( TL$1, 13ll, &TMP$189$7 );
							fb_StrDelete( (FBSTRING*)&TMP$189$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$646:;
						int32 vr$383 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"}", 2ll );
						if( (int64)vr$383 != 0ll ) goto label$648;
						label$649:;
						{
							FBSTRING TMP$191$7;
							__builtin_memset( &TMP$191$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$191$7, -1ll, (void*)"}", 2ll, 0 );
							ADDTOKEN_( TL$1, 14ll, &TMP$191$7 );
							fb_StrDelete( (FBSTRING*)&TMP$191$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$648:;
						int32 vr$391 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)",", 2ll );
						if( (int64)vr$391 != 0ll ) goto label$650;
						label$651:;
						{
							FBSTRING TMP$193$7;
							__builtin_memset( &TMP$193$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$193$7, -1ll, (void*)",", 2ll, 0 );
							ADDTOKEN_( TL$1, 6ll, &TMP$193$7 );
							fb_StrDelete( (FBSTRING*)&TMP$193$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$650:;
						int32 vr$399 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)";", 2ll );
						if( (int64)vr$399 != 0ll ) goto label$652;
						label$653:;
						{
							FBSTRING TMP$195$7;
							__builtin_memset( &TMP$195$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$195$7, -1ll, (void*)";", 2ll, 0 );
							ADDTOKEN_( TL$1, 7ll, &TMP$195$7 );
							fb_StrDelete( (FBSTRING*)&TMP$195$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$652:;
						int32 vr$407 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)":", 2ll );
						if( (int64)vr$407 != 0ll ) goto label$654;
						label$655:;
						{
							FBSTRING TMP$196$7;
							__builtin_memset( &TMP$196$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$196$7, -1ll, (void*)":", 2ll, 0 );
							ADDTOKEN_( TL$1, 8ll, &TMP$196$7 );
							fb_StrDelete( (FBSTRING*)&TMP$196$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$654:;
						int32 vr$415 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"#", 2ll );
						if( (int64)vr$415 != 0ll ) goto label$656;
						label$657:;
						{
							FBSTRING TMP$198$7;
							__builtin_memset( &TMP$198$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$198$7, -1ll, (void*)"#", 2ll, 0 );
							ADDTOKEN_( TL$1, 17ll, &TMP$198$7 );
							fb_StrDelete( (FBSTRING*)&TMP$198$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$656:;
						int32 vr$423 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"=", 2ll );
						if( (int64)vr$423 != 0ll ) goto label$658;
						label$659:;
						{
							FBSTRING TMP$200$7;
							__builtin_memset( &TMP$200$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$200$7, -1ll, (void*)"=", 2ll, 0 );
							ADDTOKEN_( TL$1, 9ll, &TMP$200$7 );
							fb_StrDelete( (FBSTRING*)&TMP$200$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$658:;
						int32 vr$431 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"+", 2ll );
						if( (int64)vr$431 != 0ll ) goto label$660;
						label$661:;
						{
							int32 vr$434 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"+", 2ll );
							if( (int64)vr$434 != 0ll ) goto label$663;
							{
								FBSTRING TMP$202$8;
								__builtin_memset( &TMP$202$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$202$8, -1ll, (void*)"++", 3ll, 0 );
								ADDTOKEN_( TL$1, 16ll, &TMP$202$8 );
								fb_StrDelete( (FBSTRING*)&TMP$202$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$662;
							label$663:;
							int32 vr$442 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$442 != 0ll ) goto label$664;
							{
								FBSTRING TMP$204$8;
								__builtin_memset( &TMP$204$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$204$8, -1ll, (void*)"+=", 3ll, 0 );
								ADDTOKEN_( TL$1, 15ll, &TMP$204$8 );
								fb_StrDelete( (FBSTRING*)&TMP$204$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$662;
							label$664:;
							{
								FBSTRING TMP$205$8;
								__builtin_memset( &TMP$205$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$205$8, -1ll, (void*)"+", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$205$8 );
								fb_StrDelete( (FBSTRING*)&TMP$205$8 );
								I$1 = I$1 + 1ll;
							}
							label$662:;
						}
						goto label$641;
						label$660:;
						int32 vr$455 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"-", 2ll );
						if( (int64)vr$455 != 0ll ) goto label$665;
						label$666:;
						{
							int32 vr$458 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"-", 2ll );
							if( (int64)vr$458 != 0ll ) goto label$668;
							{
								FBSTRING TMP$207$8;
								__builtin_memset( &TMP$207$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$207$8, -1ll, (void*)"--", 3ll, 0 );
								ADDTOKEN_( TL$1, 16ll, &TMP$207$8 );
								fb_StrDelete( (FBSTRING*)&TMP$207$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$667;
							label$668:;
							int32 vr$466 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$466 != 0ll ) goto label$669;
							{
								FBSTRING TMP$209$8;
								__builtin_memset( &TMP$209$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$209$8, -1ll, (void*)"-=", 3ll, 0 );
								ADDTOKEN_( TL$1, 15ll, &TMP$209$8 );
								fb_StrDelete( (FBSTRING*)&TMP$209$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$667;
							label$669:;
							int32 vr$474 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)">", 2ll );
							if( (int64)vr$474 != 0ll ) goto label$670;
							{
								FBSTRING TMP$212$8;
								__builtin_memset( &TMP$212$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$212$8, -1ll, (void*)"->", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$212$8 );
								fb_StrDelete( (FBSTRING*)&TMP$212$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$667;
							label$670:;
							{
								FBSTRING TMP$213$8;
								__builtin_memset( &TMP$213$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$213$8, -1ll, (void*)"-", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$213$8 );
								fb_StrDelete( (FBSTRING*)&TMP$213$8 );
								I$1 = I$1 + 1ll;
							}
							label$667:;
						}
						goto label$641;
						label$665:;
						int32 vr$487 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"*", 2ll );
						if( (int64)vr$487 != 0ll ) goto label$671;
						label$672:;
						{
							int32 vr$490 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"*", 2ll );
							if( (int64)vr$490 != 0ll ) goto label$674;
							{
								FBSTRING TMP$216$8;
								__builtin_memset( &TMP$216$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$216$8, -1ll, (void*)"**", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$216$8 );
								fb_StrDelete( (FBSTRING*)&TMP$216$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$673;
							label$674:;
							int32 vr$498 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$498 != 0ll ) goto label$675;
							{
								FBSTRING TMP$218$8;
								__builtin_memset( &TMP$218$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$218$8, -1ll, (void*)"*=", 3ll, 0 );
								ADDTOKEN_( TL$1, 15ll, &TMP$218$8 );
								fb_StrDelete( (FBSTRING*)&TMP$218$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$673;
							label$675:;
							{
								FBSTRING TMP$219$8;
								__builtin_memset( &TMP$219$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$219$8, -1ll, (void*)"*", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$219$8 );
								fb_StrDelete( (FBSTRING*)&TMP$219$8 );
								I$1 = I$1 + 1ll;
							}
							label$673:;
						}
						goto label$641;
						label$671:;
						int32 vr$511 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"/", 2ll );
						if( (int64)vr$511 != 0ll ) goto label$676;
						label$677:;
						{
							int32 vr$514 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$514 != 0ll ) goto label$679;
							{
								FBSTRING TMP$221$8;
								__builtin_memset( &TMP$221$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$221$8, -1ll, (void*)"/=", 3ll, 0 );
								ADDTOKEN_( TL$1, 15ll, &TMP$221$8 );
								fb_StrDelete( (FBSTRING*)&TMP$221$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$678;
							label$679:;
							{
								FBSTRING TMP$222$8;
								__builtin_memset( &TMP$222$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$222$8, -1ll, (void*)"/", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$222$8 );
								fb_StrDelete( (FBSTRING*)&TMP$222$8 );
								I$1 = I$1 + 1ll;
							}
							label$678:;
						}
						goto label$641;
						label$676:;
						int32 vr$527 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"\x5C", 2ll );
						if( (int64)vr$527 != 0ll ) goto label$680;
						label$681:;
						{
							int32 vr$530 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$530 != 0ll ) goto label$683;
							{
								FBSTRING TMP$224$8;
								__builtin_memset( &TMP$224$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$224$8, -1ll, (void*)"\x5C=", 3ll, 0 );
								ADDTOKEN_( TL$1, 15ll, &TMP$224$8 );
								fb_StrDelete( (FBSTRING*)&TMP$224$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$682;
							label$683:;
							{
								FBSTRING TMP$225$8;
								__builtin_memset( &TMP$225$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$225$8, -1ll, (void*)"\x5C", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$225$8 );
								fb_StrDelete( (FBSTRING*)&TMP$225$8 );
								I$1 = I$1 + 1ll;
							}
							label$682:;
						}
						goto label$641;
						label$680:;
						int32 vr$543 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"^", 2ll );
						if( (int64)vr$543 != 0ll ) goto label$684;
						label$685:;
						{
							int32 vr$546 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$546 != 0ll ) goto label$687;
							{
								FBSTRING TMP$228$8;
								__builtin_memset( &TMP$228$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$228$8, -1ll, (void*)"^=", 3ll, 0 );
								ADDTOKEN_( TL$1, 15ll, &TMP$228$8 );
								fb_StrDelete( (FBSTRING*)&TMP$228$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$686;
							label$687:;
							{
								FBSTRING TMP$229$8;
								__builtin_memset( &TMP$229$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$229$8, -1ll, (void*)"^", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$229$8 );
								fb_StrDelete( (FBSTRING*)&TMP$229$8 );
								I$1 = I$1 + 1ll;
							}
							label$686:;
						}
						goto label$641;
						label$684:;
						int32 vr$559 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"&", 2ll );
						if( (int64)vr$559 != 0ll ) goto label$688;
						label$689:;
						{
							int32 vr$562 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$562 != 0ll ) goto label$691;
							{
								FBSTRING TMP$232$8;
								__builtin_memset( &TMP$232$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$232$8, -1ll, (void*)"&=", 3ll, 0 );
								ADDTOKEN_( TL$1, 15ll, &TMP$232$8 );
								fb_StrDelete( (FBSTRING*)&TMP$232$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$690;
							label$691:;
							{
								FBSTRING TMP$233$8;
								__builtin_memset( &TMP$233$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$233$8, -1ll, (void*)"&", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$233$8 );
								fb_StrDelete( (FBSTRING*)&TMP$233$8 );
								I$1 = I$1 + 1ll;
							}
							label$690:;
						}
						goto label$641;
						label$688:;
						int32 vr$575 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"%", 2ll );
						if( (int64)vr$575 != 0ll ) goto label$692;
						label$693:;
						{
							FBSTRING TMP$235$7;
							__builtin_memset( &TMP$235$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$235$7, -1ll, (void*)"%", 2ll, 0 );
							ADDTOKEN_( TL$1, 3ll, &TMP$235$7 );
							fb_StrDelete( (FBSTRING*)&TMP$235$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$692:;
						int32 vr$583 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"<", 2ll );
						if( (int64)vr$583 != 0ll ) goto label$694;
						label$695:;
						{
							int32 vr$586 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)">", 2ll );
							if( (int64)vr$586 != 0ll ) goto label$697;
							{
								FBSTRING TMP$238$8;
								__builtin_memset( &TMP$238$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$238$8, -1ll, (void*)"<>", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$238$8 );
								fb_StrDelete( (FBSTRING*)&TMP$238$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$696;
							label$697:;
							int32 vr$594 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$594 != 0ll ) goto label$698;
							{
								FBSTRING TMP$240$8;
								__builtin_memset( &TMP$240$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$240$8, -1ll, (void*)"<=", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$240$8 );
								fb_StrDelete( (FBSTRING*)&TMP$240$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$696;
							label$698:;
							int32 vr$602 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"<", 2ll );
							if( (int64)vr$602 != 0ll ) goto label$699;
							{
								FBSTRING TMP$242$8;
								__builtin_memset( &TMP$242$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$242$8, -1ll, (void*)"<<", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$242$8 );
								fb_StrDelete( (FBSTRING*)&TMP$242$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$696;
							label$699:;
							{
								FBSTRING TMP$243$8;
								__builtin_memset( &TMP$243$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$243$8, -1ll, (void*)"<", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$243$8 );
								fb_StrDelete( (FBSTRING*)&TMP$243$8 );
								I$1 = I$1 + 1ll;
							}
							label$696:;
						}
						goto label$641;
						label$694:;
						int32 vr$615 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)">", 2ll );
						if( (int64)vr$615 != 0ll ) goto label$700;
						label$701:;
						{
							int32 vr$618 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$618 != 0ll ) goto label$703;
							{
								FBSTRING TMP$245$8;
								__builtin_memset( &TMP$245$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$245$8, -1ll, (void*)">=", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$245$8 );
								fb_StrDelete( (FBSTRING*)&TMP$245$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$702;
							label$703:;
							int32 vr$626 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)">", 2ll );
							if( (int64)vr$626 != 0ll ) goto label$704;
							{
								FBSTRING TMP$247$8;
								__builtin_memset( &TMP$247$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$247$8, -1ll, (void*)">>", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$247$8 );
								fb_StrDelete( (FBSTRING*)&TMP$247$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$702;
							label$704:;
							{
								FBSTRING TMP$248$8;
								__builtin_memset( &TMP$248$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$248$8, -1ll, (void*)">", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$248$8 );
								fb_StrDelete( (FBSTRING*)&TMP$248$8 );
								I$1 = I$1 + 1ll;
							}
							label$702:;
						}
						goto label$641;
						label$700:;
						int32 vr$639 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)"!", 2ll );
						if( (int64)vr$639 != 0ll ) goto label$705;
						label$706:;
						{
							int32 vr$642 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"=", 2ll );
							if( (int64)vr$642 != 0ll ) goto label$708;
							{
								FBSTRING TMP$250$8;
								__builtin_memset( &TMP$250$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$250$8, -1ll, (void*)"<>", 3ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$250$8 );
								fb_StrDelete( (FBSTRING*)&TMP$250$8 );
								I$1 = I$1 + 2ll;
							}
							goto label$707;
							label$708:;
							int32 vr$650 = fb_StrCompare( (void*)&NXT$2, -1ll, (void*)"\x22", 2ll );
							if( (int64)vr$650 != 0ll ) goto label$709;
							{
								I$1 = I$1 + 1ll;
							}
							goto label$707;
							label$709:;
							{
								FBSTRING TMP$251$8;
								__builtin_memset( &TMP$251$8, 0, 24ll );
								fb_StrAssign( (void*)&TMP$251$8, -1ll, (void*)"!", 2ll, 0 );
								ADDTOKEN_( TL$1, 3ll, &TMP$251$8 );
								fb_StrDelete( (FBSTRING*)&TMP$251$8 );
								I$1 = I$1 + 1ll;
							}
							label$707:;
						}
						goto label$641;
						label$705:;
						int32 vr$659 = fb_StrCompare( (void*)&CH$2, -1ll, (void*)".", 2ll );
						if( (int64)vr$659 != 0ll ) goto label$710;
						label$711:;
						{
							FBSTRING TMP$252$7;
							__builtin_memset( &TMP$252$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$252$7, -1ll, (void*)".", 2ll, 0 );
							ADDTOKEN_( TL$1, 3ll, &TMP$252$7 );
							fb_StrDelete( (FBSTRING*)&TMP$252$7 );
							I$1 = I$1 + 1ll;
						}
						goto label$641;
						label$710:;
						{
							ADDTOKEN_( TL$1, 3ll, &CH$2 );
							I$1 = I$1 + 1ll;
						}
						label$712:;
						label$641:;
					}
					ATLINESTART$1 = (boolean)0ll;
					ATSTMTSTART$1 = OPENSSTMT$5;
				}
				label$595:;
			}
			label$593:;
			label$551:;
		}
		fb_StrDelete( (FBSTRING*)&NXT$2 );
		fb_StrDelete( (FBSTRING*)&CH$2 );
	}
	goto label$548;
	label$549:;
	__builtin_memset( &TMP$253$1, 0, 24ll );
	fb_StrAssign( (void*)&TMP$253$1, -1ll, (void*)"", 1ll, 0 );
	ADDTOKEN_( TL$1, 12ll, &TMP$253$1 );
	fb_StrDelete( (FBSTRING*)&TMP$253$1 );
	fb$result$1 = TL$1;
	goto label$545;
	label$545:;
	return fb$result$1;
}

struct $4MAPT* MAPNEW_( void )
{
	struct $4MAPT* fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$734:;
	struct $4MAPT* M$1;
	void* vr$1 = calloc( 24ull, 1ull );
	M$1 = (struct $4MAPT*)vr$1;
	if( M$1 != (struct $4MAPT*)0ull ) goto label$737;
	{
		FBSTRING TMP$256$2;
		__builtin_memset( &TMP$256$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$256$2, -1ll, (void*)"Out of memory creating map", 27ll, 0 );
		EVALERROR_( &TMP$256$2 );
		fb_StrDelete( (FBSTRING*)&TMP$256$2 );
		fb$result$1 = (struct $4MAPT*)0ull;
		goto label$735;
	}
	label$737:;
	label$736:;
	*(int64*)((uint8*)M$1 + 8ll) = 64ll;
	*(int64*)((uint8*)M$1 + 16ll) = 0ll;
	void* vr$10 = calloc( (uint64)(*(int64*)((uint8*)M$1 + 8ll) * 56ll), 1ull );
	*(struct $9MAPENTRYT**)M$1 = (struct $9MAPENTRYT*)vr$10;
	if( *(struct $9MAPENTRYT**)M$1 != (struct $9MAPENTRYT*)0ull ) goto label$739;
	{
		FBSTRING TMP$258$2;
		free( (void*)M$1 );
		__builtin_memset( &TMP$258$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$258$2, -1ll, (void*)"Out of memory creating map buckets", 35ll, 0 );
		EVALERROR_( &TMP$258$2 );
		fb_StrDelete( (FBSTRING*)&TMP$258$2 );
		fb$result$1 = (struct $4MAPT*)0ull;
		goto label$735;
	}
	label$739:;
	label$738:;
	fb$result$1 = M$1;
	goto label$735;
	label$735:;
	return fb$result$1;
}

void MAPPUT_( struct $4MAPT* M$1, FBSTRING* KEY$1, FBSTRING* VALUE$1 )
{
	int64 TMP$261$1;
	label$755:;
	if( M$1 == (struct $4MAPT*)0ull ) goto label$757;
	TMP$261$1 = (int64)-(*(struct $9MAPENTRYT**)M$1 == (struct $9MAPENTRYT*)0ull);
	goto label$774;
	label$757:;
	TMP$261$1 = -1ll;
	label$774:;
	if( TMP$261$1 == 0ll ) goto label$759;
	{
		goto label$756;
		label$759:;
	}
	if( *(int64*)((uint8*)M$1 + 8ll) > 0ll ) goto label$761;
	{
		goto label$756;
		label$761:;
	}
	if( (*(int64*)((uint8*)M$1 + 16ll) * 10ll) < (*(int64*)((uint8*)M$1 + 8ll) * 7ll) ) goto label$763;
	{
		boolean vr$7 = MAPRESIZE_( M$1 );
		if( (boolean)(vr$7 == 0ll) == (boolean)0ll ) goto label$765;
		{
			if( *(int64*)((uint8*)M$1 + 16ll) < *(int64*)((uint8*)M$1 + 8ll) ) goto label$767;
			{
				FBSTRING TMP$263$4;
				__builtin_memset( &TMP$263$4, 0, 24ll );
				fb_StrAssign( (void*)&TMP$263$4, -1ll, (void*)"Map is full and resize failed", 30ll, 0 );
				EVALERROR_( &TMP$263$4 );
				fb_StrDelete( (FBSTRING*)&TMP$263$4 );
				goto label$756;
			}
			label$767:;
			label$766:;
		}
		label$765:;
		label$764:;
	}
	label$763:;
	label$762:;
	int64 IDX$1;
	int64 vr$16 = HASHKEY_( KEY$1, *(int64*)((uint8*)M$1 + 8ll) );
	IDX$1 = vr$16;
	int64 PROBES$1;
	PROBES$1 = 0ll;
	label$768:;
	if( *(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 48ll) == (boolean)0ll ) goto label$769;
	{
		int32 vr$24 = fb_StrCompare( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)), -1ll, (void*)KEY$1, -1ll );
		if( (int64)vr$24 != 0ll ) goto label$771;
		{
			fb_StrAssign( (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 24ll), -1ll, (void*)VALUE$1, -1ll, 0 );
			goto label$756;
		}
		label$771:;
		label$770:;
		IDX$1 = (IDX$1 + 1ll) % *(int64*)((uint8*)M$1 + 8ll);
		PROBES$1 = PROBES$1 + 1ll;
		if( PROBES$1 < *(int64*)((uint8*)M$1 + 8ll) ) goto label$773;
		{
			FBSTRING TMP$265$3;
			__builtin_memset( &TMP$265$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$265$3, -1ll, (void*)"Map is full", 12ll, 0 );
			EVALERROR_( &TMP$265$3 );
			fb_StrDelete( (FBSTRING*)&TMP$265$3 );
			goto label$756;
		}
		label$773:;
		label$772:;
	}
	goto label$768;
	label$769:;
	fb_StrAssign( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)), -1ll, (void*)KEY$1, -1ll, 0 );
	fb_StrAssign( (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 24ll), -1ll, (void*)VALUE$1, -1ll, 0 );
	*(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 48ll) = (boolean)1ll;
	*(int64*)((uint8*)M$1 + 16ll) = *(int64*)((uint8*)M$1 + 16ll) + 1ll;
	label$756:;
}

FBSTRING* MAPGET_( struct $4MAPT* M$1, FBSTRING* KEY$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$775:;
	if( ((int64)-(M$1 == (struct $4MAPT*)0ull) | (int64)-(*(int64*)((uint8*)M$1 + 8ll) <= 0ll)) == 0ll ) goto label$778;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$776;
		label$778:;
	}
	int64 IDX$1;
	int64 vr$7 = HASHKEY_( KEY$1, *(int64*)((uint8*)M$1 + 8ll) );
	IDX$1 = vr$7;
	int64 STARTIDX$1;
	STARTIDX$1 = IDX$1;
	label$779:;
	if( *(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 48ll) == (boolean)0ll ) goto label$780;
	{
		int32 vr$15 = fb_StrCompare( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)), -1ll, (void*)KEY$1, -1ll );
		if( (int64)vr$15 != 0ll ) goto label$782;
		{
			fb_StrInit( (void*)&fb$result$1, -1ll, (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 24ll), -1ll, 0 );
			goto label$776;
			label$782:;
		}
		IDX$1 = (IDX$1 + 1ll) % *(int64*)((uint8*)M$1 + 8ll);
		if( IDX$1 != STARTIDX$1 ) goto label$784;
		{
			goto label$780;
			label$784:;
		}
	}
	goto label$779;
	label$780:;
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
	goto label$776;
	label$776:;
	FBSTRING* vr$27 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$27;
}

boolean MAPHASKEY_( struct $4MAPT* M$1, FBSTRING* KEY$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$785:;
	if( ((int64)-(M$1 == (struct $4MAPT*)0ull) | (int64)-(*(int64*)((uint8*)M$1 + 8ll) <= 0ll)) == 0ll ) goto label$788;
	{
		fb$result$1 = (boolean)0ll;
		goto label$786;
		label$788:;
	}
	int64 IDX$1;
	int64 vr$6 = HASHKEY_( KEY$1, *(int64*)((uint8*)M$1 + 8ll) );
	IDX$1 = vr$6;
	int64 STARTIDX$1;
	STARTIDX$1 = IDX$1;
	label$789:;
	if( *(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 48ll) == (boolean)0ll ) goto label$790;
	{
		int32 vr$14 = fb_StrCompare( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)), -1ll, (void*)KEY$1, -1ll );
		if( (int64)vr$14 != 0ll ) goto label$792;
		{
			fb$result$1 = (boolean)1ll;
			goto label$786;
			label$792:;
		}
		IDX$1 = (IDX$1 + 1ll) % *(int64*)((uint8*)M$1 + 8ll);
		if( IDX$1 != STARTIDX$1 ) goto label$794;
		{
			goto label$790;
			label$794:;
		}
	}
	goto label$789;
	label$790:;
	fb$result$1 = (boolean)0ll;
	goto label$786;
	label$786:;
	return fb$result$1;
}

void MAPDELETE_( struct $4MAPT* M$1 )
{
	label$795:;
	if( M$1 != (struct $4MAPT*)0ull ) goto label$798;
	{
		goto label$796;
		label$798:;
	}
	if( *(struct $9MAPENTRYT**)M$1 == (struct $9MAPENTRYT*)0ull ) goto label$800;
	{
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$266$3;
			TMP$266$3 = *(int64*)((uint8*)M$1 + 8ll) + -1ll;
			goto label$801;
			label$804:;
			{
				fb_StrAssign( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (I$3 * 56ll)), -1ll, (void*)"", 1ll, 0 );
				fb_StrAssign( (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (I$3 * 56ll)) + 24ll), -1ll, (void*)"", 1ll, 0 );
			}
			label$802:;
			I$3 = I$3 + 1ll;
			label$801:;
			if( I$3 <= TMP$266$3 ) goto label$804;
			label$803:;
		}
		free( *(void**)M$1 );
	}
	label$800:;
	label$799:;
	free( (void*)M$1 );
	label$796:;
}

struct $10ARRAYLISTT* ARRAYLISTNEW_( void )
{
	struct $10ARRAYLISTT* fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$819:;
	struct $10ARRAYLISTT* AL$1;
	void* vr$1 = calloc( 24ull, 1ull );
	AL$1 = (struct $10ARRAYLISTT*)vr$1;
	if( AL$1 != (struct $10ARRAYLISTT*)0ull ) goto label$822;
	{
		FBSTRING TMP$271$2;
		__builtin_memset( &TMP$271$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$271$2, -1ll, (void*)"Out of memory creating array list", 34ll, 0 );
		EVALERROR_( &TMP$271$2 );
		fb_StrDelete( (FBSTRING*)&TMP$271$2 );
		fb$result$1 = (struct $10ARRAYLISTT*)0ull;
		goto label$820;
	}
	label$822:;
	label$821:;
	*(int64*)AL$1 = 0ll;
	*(int64*)((uint8*)AL$1 + 8ll) = 256ll;
	void* vr$10 = calloc( (uint64)(*(int64*)((uint8*)AL$1 + 8ll) * 88ll), 1ull );
	*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) = (struct $10ARRAYITEMT*)vr$10;
	if( *(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) != (struct $10ARRAYITEMT*)0ull ) goto label$824;
	{
		FBSTRING TMP$273$2;
		free( (void*)AL$1 );
		__builtin_memset( &TMP$273$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$273$2, -1ll, (void*)"Out of memory creating array list items", 40ll, 0 );
		EVALERROR_( &TMP$273$2 );
		fb_StrDelete( (FBSTRING*)&TMP$273$2 );
		fb$result$1 = (struct $10ARRAYLISTT*)0ull;
		goto label$820;
	}
	label$824:;
	label$823:;
	fb$result$1 = AL$1;
	goto label$820;
	label$820:;
	return fb$result$1;
}

FBSTRING* ARRAYRESOLVENAME_( FBSTRING* ARRNAME$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$825:;
	FBSTRING CUR$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)ARRNAME$1 );
	fb_StrInit( (void*)&CUR$1, -1ll, (void*)vr$1, -1ll, 0 );
	if( G_ARRAYALIASES$ != (struct $4MAPT*)0ull ) goto label$828;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&CUR$1, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&CUR$1 );
		goto label$826;
		label$828:;
	}
	int64 DEPTH$1;
	DEPTH$1 = 0ll;
	label$829:;
	if( DEPTH$1 >= 32ll ) goto label$830;
	{
		FBSTRING TMP$274$2;
		FBSTRING MAPPED$2;
		__builtin_memset( &TMP$274$2, 0, 24ll );
		FBSTRING* vr$8 = fb_StrLcase2( (FBSTRING*)&CUR$1, 0 );
		fb_StrAssign( (void*)&TMP$274$2, -1ll, (void*)vr$8, -1ll, 0 );
		FBSTRING* vr$11 = MAPGET_( G_ARRAYALIASES$, &TMP$274$2 );
		fb_StrInit( (void*)&MAPPED$2, -1ll, (void*)vr$11, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&TMP$274$2 );
		int64 vr$15 = fb_StrLen( (void*)&MAPPED$2, -1ll );
		FBSTRING* vr$18 = fb_StrLcase2( (FBSTRING*)&CUR$1, 0 );
		FBSTRING* vr$20 = fb_StrLcase2( (FBSTRING*)&MAPPED$2, 0 );
		int32 vr$21 = fb_StrCompare( (void*)vr$20, -1ll, (void*)vr$18, -1ll );
		if( ((int64)-(vr$15 == 0ll) | (int64)-((int64)vr$21 == 0ll)) == 0ll ) goto label$832;
		{
			fb_StrDelete( (FBSTRING*)&MAPPED$2 );
			goto label$830;
			label$832:;
		}
		fb_StrAssign( (void*)&CUR$1, -1ll, (void*)&MAPPED$2, -1ll, 0 );
		DEPTH$1 = DEPTH$1 + 1ll;
		fb_StrDelete( (FBSTRING*)&MAPPED$2 );
	}
	goto label$829;
	label$830:;
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&CUR$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&CUR$1 );
	goto label$826;
	fb_StrDelete( (FBSTRING*)&CUR$1 );
	label$826:;
	FBSTRING* vr$35 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$35;
}

struct $10ARRAYITEMT* ARRAYFIND_( struct $10ARRAYLISTT* AL$1, FBSTRING* ARRNAME$1 )
{
	struct $10ARRAYITEMT* fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$833:;
	if( AL$1 != (struct $10ARRAYLISTT*)0ull ) goto label$836;
	{
		fb$result$1 = (struct $10ARRAYITEMT*)0ull;
		goto label$834;
		label$836:;
	}
	FBSTRING RESOLVED$1;
	FBSTRING* vr$1 = ARRAYRESOLVENAME_( ARRNAME$1 );
	fb_StrInit( (void*)&RESOLVED$1, -1ll, (void*)vr$1, -1ll, 0 );
	FBSTRING LOWNAME$1;
	FBSTRING* vr$4 = fb_TRIM( (FBSTRING*)&RESOLVED$1 );
	FBSTRING* vr$5 = fb_StrLcase2( (FBSTRING*)vr$4, 0 );
	fb_StrInit( (void*)&LOWNAME$1, -1ll, (void*)vr$5, -1ll, 0 );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$275$2;
		TMP$275$2 = *(int64*)AL$1 + -1ll;
		goto label$837;
		label$840:;
		{
			FBSTRING* vr$14 = fb_TRIM( (FBSTRING*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (I$2 * 88ll)) );
			FBSTRING* vr$15 = fb_StrLcase2( (FBSTRING*)vr$14, 0 );
			int32 vr$16 = fb_StrCompare( (void*)vr$15, -1ll, (void*)&LOWNAME$1, -1ll );
			if( (int64)vr$16 != 0ll ) goto label$842;
			{
				fb$result$1 = (struct $10ARRAYITEMT*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (I$2 * 88ll));
				fb_StrDelete( (FBSTRING*)&LOWNAME$1 );
				fb_StrDelete( (FBSTRING*)&RESOLVED$1 );
				goto label$834;
				label$842:;
			}
		}
		label$838:;
		I$2 = I$2 + 1ll;
		label$837:;
		if( I$2 <= TMP$275$2 ) goto label$840;
		label$839:;
	}
	fb$result$1 = (struct $10ARRAYITEMT*)0ull;
	fb_StrDelete( (FBSTRING*)&LOWNAME$1 );
	fb_StrDelete( (FBSTRING*)&RESOLVED$1 );
	goto label$834;
	fb_StrDelete( (FBSTRING*)&LOWNAME$1 );
	fb_StrDelete( (FBSTRING*)&RESOLVED$1 );
	label$834:;
	return fb$result$1;
}

boolean ARRAYCREATE_( struct $10ARRAYLISTT* AL$1, FBSTRING* ARRNAME$1, int64 DIMS$1, int64 LB1$1, int64 UB1$1, int64 LB2$1, int64 UB2$1 )
{
	int64 TMP$282$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$843:;
	if( AL$1 != (struct $10ARRAYLISTT*)0ull ) goto label$846;
	{
		fb$result$1 = (boolean)0ll;
		goto label$844;
		label$846:;
	}
	FBSTRING CLEANNAME$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)ARRNAME$1 );
	fb_StrInit( (void*)&CLEANNAME$1, -1ll, (void*)vr$1, -1ll, 0 );
	boolean ISSTRARR$1;
	FBSTRING* vr$4 = fb_RIGHT( (FBSTRING*)&CLEANNAME$1, 1ll );
	int32 vr$5 = fb_StrCompare( (void*)vr$4, -1ll, (void*)"$", 2ll );
	ISSTRARR$1 = (boolean)((int64)-((int64)vr$5 == 0ll) != 0ll);
	if( DIMS$1 != 1ll ) goto label$848;
	{
		if( UB1$1 >= (LB1$1 + -1ll) ) goto label$850;
		{
			FBSTRING TMP$277$3;
			FBSTRING TMP$278$3;
			__builtin_memset( &TMP$278$3, 0, 24ll );
			__builtin_memset( &TMP$277$3, 0, 24ll );
			FBSTRING* vr$14 = fb_StrConcat( &TMP$277$3, (void*)"Invalid array bounds for ", 26ll, (void*)&CLEANNAME$1, -1ll );
			fb_StrAssign( (void*)&TMP$278$3, -1ll, (void*)vr$14, -1ll, 0 );
			EVALERROR_( &TMP$278$3 );
			fb_StrDelete( (FBSTRING*)&TMP$278$3 );
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
			goto label$844;
		}
		label$850:;
		label$849:;
	}
	goto label$847;
	label$848:;
	{
		if( ((int64)-(UB1$1 < LB1$1) | (int64)-(UB2$1 < LB2$1)) == 0ll ) goto label$852;
		{
			FBSTRING TMP$280$3;
			FBSTRING TMP$281$3;
			__builtin_memset( &TMP$281$3, 0, 24ll );
			__builtin_memset( &TMP$280$3, 0, 24ll );
			FBSTRING* vr$26 = fb_StrConcat( &TMP$280$3, (void*)"Invalid 2D array bounds for ", 29ll, (void*)&CLEANNAME$1, -1ll );
			fb_StrAssign( (void*)&TMP$281$3, -1ll, (void*)vr$26, -1ll, 0 );
			EVALERROR_( &TMP$281$3 );
			fb_StrDelete( (FBSTRING*)&TMP$281$3 );
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
			goto label$844;
		}
		label$852:;
		label$851:;
	}
	label$847:;
	int64 D1$1;
	D1$1 = (UB1$1 - LB1$1) + 1ll;
	int64 D2$1;
	if( DIMS$1 != 2ll ) goto label$853;
	TMP$282$1 = (UB2$1 - LB2$1) + 1ll;
	goto label$880;
	label$853:;
	TMP$282$1 = 1ll;
	label$880:;
	D2$1 = TMP$282$1;
	int64 TOTALELEMS$1;
	TOTALELEMS$1 = D1$1 * D2$1;
	struct $10ARRAYITEMT* EXISTING$1;
	struct $10ARRAYITEMT* vr$37 = ARRAYFIND_( AL$1, &CLEANNAME$1 );
	EXISTING$1 = vr$37;
	if( EXISTING$1 == (struct $10ARRAYITEMT*)0ull ) goto label$855;
	{
		ARRAYFREEDATA_( EXISTING$1 );
		*(boolean*)((uint8*)EXISTING$1 + 24ll) = ISSTRARR$1;
		*(int64*)((uint8*)EXISTING$1 + 32ll) = DIMS$1;
		*(int64*)((uint8*)EXISTING$1 + 40ll) = LB1$1;
		*(int64*)((uint8*)EXISTING$1 + 48ll) = UB1$1;
		*(int64*)((uint8*)EXISTING$1 + 56ll) = LB2$1;
		*(int64*)((uint8*)EXISTING$1 + 64ll) = UB2$1;
		if( TOTALELEMS$1 <= 0ll ) goto label$857;
		{
			if( ISSTRARR$1 == (boolean)0ll ) goto label$859;
			{
				void* vr$45 = calloc( (uint64)(TOTALELEMS$1 * 24ll), 1ull );
				*(FBSTRING**)((uint8*)EXISTING$1 + 80ll) = (FBSTRING*)vr$45;
				if( *(FBSTRING**)((uint8*)EXISTING$1 + 80ll) != (FBSTRING*)0ull ) goto label$861;
				{
					FBSTRING TMP$284$5;
					FBSTRING TMP$285$5;
					__builtin_memset( &TMP$285$5, 0, 24ll );
					__builtin_memset( &TMP$284$5, 0, 24ll );
					FBSTRING* vr$52 = fb_StrConcat( &TMP$284$5, (void*)"Out of memory creating array ", 30ll, (void*)&CLEANNAME$1, -1ll );
					fb_StrAssign( (void*)&TMP$285$5, -1ll, (void*)vr$52, -1ll, 0 );
					EVALERROR_( &TMP$285$5 );
					fb_StrDelete( (FBSTRING*)&TMP$285$5 );
					fb$result$1 = (boolean)0ll;
					fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
					goto label$844;
				}
				label$861:;
				label$860:;
			}
			goto label$858;
			label$859:;
			{
				void* vr$58 = calloc( (uint64)(TOTALELEMS$1 << (3ll & 63ll)), 1ull );
				*(double**)((uint8*)EXISTING$1 + 72ll) = (double*)vr$58;
				if( *(double**)((uint8*)EXISTING$1 + 72ll) != (double*)0ull ) goto label$863;
				{
					FBSTRING TMP$286$5;
					FBSTRING TMP$287$5;
					__builtin_memset( &TMP$287$5, 0, 24ll );
					__builtin_memset( &TMP$286$5, 0, 24ll );
					FBSTRING* vr$65 = fb_StrConcat( &TMP$286$5, (void*)"Out of memory creating array ", 30ll, (void*)&CLEANNAME$1, -1ll );
					fb_StrAssign( (void*)&TMP$287$5, -1ll, (void*)vr$65, -1ll, 0 );
					EVALERROR_( &TMP$287$5 );
					fb_StrDelete( (FBSTRING*)&TMP$287$5 );
					fb$result$1 = (boolean)0ll;
					fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
					goto label$844;
				}
				label$863:;
				label$862:;
			}
			label$858:;
		}
		label$857:;
		label$856:;
		fb$result$1 = (boolean)1ll;
		fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
		goto label$844;
	}
	label$855:;
	label$854:;
	if( *(int64*)AL$1 < *(int64*)((uint8*)AL$1 + 8ll) ) goto label$865;
	{
		int64 OLDCAP$2;
		OLDCAP$2 = *(int64*)((uint8*)AL$1 + 8ll);
		int64 NEWCAP$2;
		NEWCAP$2 = OLDCAP$2 << (1ll & 63ll);
		struct $10ARRAYITEMT* NEWBUF$2;
		void* vr$76 = calloc( (uint64)(NEWCAP$2 * 88ll), 1ull );
		NEWBUF$2 = (struct $10ARRAYITEMT*)vr$76;
		if( NEWBUF$2 != (struct $10ARRAYITEMT*)0ull ) goto label$867;
		{
			FBSTRING TMP$289$3;
			__builtin_memset( &TMP$289$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$289$3, -1ll, (void*)"Out of memory expanding array list", 35ll, 0 );
			EVALERROR_( &TMP$289$3 );
			fb_StrDelete( (FBSTRING*)&TMP$289$3 );
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
			goto label$844;
		}
		label$867:;
		label$866:;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$290$3;
			TMP$290$3 = OLDCAP$2 + -1ll;
			goto label$868;
			label$871:;
			{
				_ZN10ARRAYITEMTaSERKS_( (struct $10ARRAYITEMT*)((uint8*)NEWBUF$2 + (I$3 * 88ll)), (struct $10ARRAYITEMT*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (I$3 * 88ll)) );
				fb_StrAssign( (void*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (I$3 * 88ll)), -1ll, (void*)"", 1ll, 0 );
			}
			label$869:;
			I$3 = I$3 + 1ll;
			label$868:;
			if( I$3 <= TMP$290$3 ) goto label$871;
			label$870:;
		}
		free( *(void**)((uint8*)AL$1 + 16ll) );
		*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) = NEWBUF$2;
		*(int64*)((uint8*)AL$1 + 8ll) = NEWCAP$2;
	}
	label$865:;
	label$864:;
	struct $10ARRAYITEMT* SLOT$1;
	SLOT$1 = (struct $10ARRAYITEMT*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (*(int64*)AL$1 * 88ll));
	fb_StrAssign( (void*)SLOT$1, -1ll, (void*)&CLEANNAME$1, -1ll, 0 );
	*(boolean*)((uint8*)SLOT$1 + 24ll) = ISSTRARR$1;
	*(int64*)((uint8*)SLOT$1 + 32ll) = DIMS$1;
	*(int64*)((uint8*)SLOT$1 + 40ll) = LB1$1;
	*(int64*)((uint8*)SLOT$1 + 48ll) = UB1$1;
	*(int64*)((uint8*)SLOT$1 + 56ll) = LB2$1;
	*(int64*)((uint8*)SLOT$1 + 64ll) = UB2$1;
	*(double**)((uint8*)SLOT$1 + 72ll) = (double*)0ull;
	*(FBSTRING**)((uint8*)SLOT$1 + 80ll) = (FBSTRING*)0ull;
	if( TOTALELEMS$1 <= 0ll ) goto label$873;
	{
		if( ISSTRARR$1 == (boolean)0ll ) goto label$875;
		{
			void* vr$112 = calloc( (uint64)(TOTALELEMS$1 * 24ll), 1ull );
			*(FBSTRING**)((uint8*)SLOT$1 + 80ll) = (FBSTRING*)vr$112;
			if( *(FBSTRING**)((uint8*)SLOT$1 + 80ll) != (FBSTRING*)0ull ) goto label$877;
			{
				FBSTRING TMP$291$4;
				FBSTRING TMP$292$4;
				__builtin_memset( &TMP$292$4, 0, 24ll );
				__builtin_memset( &TMP$291$4, 0, 24ll );
				FBSTRING* vr$119 = fb_StrConcat( &TMP$291$4, (void*)"Out of memory creating array ", 30ll, (void*)&CLEANNAME$1, -1ll );
				fb_StrAssign( (void*)&TMP$292$4, -1ll, (void*)vr$119, -1ll, 0 );
				EVALERROR_( &TMP$292$4 );
				fb_StrDelete( (FBSTRING*)&TMP$292$4 );
				fb$result$1 = (boolean)0ll;
				fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
				goto label$844;
			}
			label$877:;
			label$876:;
		}
		goto label$874;
		label$875:;
		{
			void* vr$125 = calloc( (uint64)(TOTALELEMS$1 << (3ll & 63ll)), 1ull );
			*(double**)((uint8*)SLOT$1 + 72ll) = (double*)vr$125;
			if( *(double**)((uint8*)SLOT$1 + 72ll) != (double*)0ull ) goto label$879;
			{
				FBSTRING TMP$293$4;
				FBSTRING TMP$294$4;
				__builtin_memset( &TMP$294$4, 0, 24ll );
				__builtin_memset( &TMP$293$4, 0, 24ll );
				FBSTRING* vr$132 = fb_StrConcat( &TMP$293$4, (void*)"Out of memory creating array ", 30ll, (void*)&CLEANNAME$1, -1ll );
				fb_StrAssign( (void*)&TMP$294$4, -1ll, (void*)vr$132, -1ll, 0 );
				EVALERROR_( &TMP$294$4 );
				fb_StrDelete( (FBSTRING*)&TMP$294$4 );
				fb$result$1 = (boolean)0ll;
				fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
				goto label$844;
			}
			label$879:;
			label$878:;
		}
		label$874:;
	}
	label$873:;
	label$872:;
	*(int64*)AL$1 = *(int64*)AL$1 + 1ll;
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
	goto label$844;
	fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
	label$844:;
	return fb$result$1;
}

boolean ARRAYREDIM_( struct $10ARRAYLISTT* AL$1, FBSTRING* ARRNAME$1, boolean PRESERV$1, int64 DIMS$1, int64 UB1$1, int64 UB2$1 )
{
	int64 TMP$298$1;
	int64 TMP$305$1;
	int64 TMP$306$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$881:;
	if( ((int64)-(UB1$1 < 0ll) | ((int64)-(DIMS$1 == 2ll) & (int64)-(UB2$1 < 0ll))) == 0ll ) goto label$884;
	{
		FBSTRING TMP$296$2;
		FBSTRING TMP$297$2;
		__builtin_memset( &TMP$297$2, 0, 24ll );
		__builtin_memset( &TMP$296$2, 0, 24ll );
		FBSTRING* vr$9 = fb_StrConcat( &TMP$296$2, (void*)"Illegal function call (negative array size): ", 46ll, (void*)ARRNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$297$2, -1ll, (void*)vr$9, -1ll, 0 );
		EVALERROR_( &TMP$297$2 );
		fb_StrDelete( (FBSTRING*)&TMP$297$2 );
		fb$result$1 = (boolean)0ll;
		goto label$882;
	}
	label$884:;
	label$883:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$13 = ARRAYFIND_( AL$1, ARRNAME$1 );
	ARR$1 = vr$13;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$886;
	{
		boolean vr$14 = ARRAYCREATE_( AL$1, ARRNAME$1, DIMS$1, 0ll, UB1$1, 0ll, UB2$1 );
		fb$result$1 = vr$14;
		goto label$882;
		label$886:;
	}
	int64 LB1$1;
	LB1$1 = *(int64*)((uint8*)ARR$1 + 40ll);
	int64 LB2$1;
	if( DIMS$1 != 2ll ) goto label$887;
	TMP$298$1 = *(int64*)((uint8*)ARR$1 + 56ll);
	goto label$936;
	label$887:;
	TMP$298$1 = 0ll;
	label$936:;
	LB2$1 = TMP$298$1;
	if( (boolean)(PRESERV$1 == 0ll) == (boolean)0ll ) goto label$889;
	{
		boolean vr$18 = ARRAYCREATE_( AL$1, ARRNAME$1, DIMS$1, LB1$1, UB1$1, LB2$1, UB2$1 );
		fb$result$1 = vr$18;
		goto label$882;
		label$889:;
	}
	if( *(int64*)((uint8*)ARR$1 + 32ll) == DIMS$1 ) goto label$891;
	{
		FBSTRING TMP$300$2;
		FBSTRING TMP$301$2;
		__builtin_memset( &TMP$301$2, 0, 24ll );
		__builtin_memset( &TMP$300$2, 0, 24ll );
		FBSTRING* vr$23 = fb_StrConcat( &TMP$300$2, (void*)"Cannot change dimensions with REDIM PRESERVE: ", 47ll, (void*)ARRNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$301$2, -1ll, (void*)vr$23, -1ll, 0 );
		EVALERROR_( &TMP$301$2 );
		fb_StrDelete( (FBSTRING*)&TMP$301$2 );
		fb$result$1 = (boolean)0ll;
		goto label$882;
	}
	label$891:;
	label$890:;
	if( (((int64)-(DIMS$1 == 1ll) & (int64)-(UB1$1 < (LB1$1 + -1ll))) | ((int64)-(DIMS$1 == 2ll) & ((int64)-(UB1$1 < LB1$1) | (int64)-(UB2$1 < LB2$1)))) == 0ll ) goto label$893;
	{
		FBSTRING TMP$303$2;
		FBSTRING TMP$304$2;
		__builtin_memset( &TMP$304$2, 0, 24ll );
		__builtin_memset( &TMP$303$2, 0, 24ll );
		FBSTRING* vr$40 = fb_StrConcat( &TMP$303$2, (void*)"Invalid bounds in REDIM PRESERVE: ", 35ll, (void*)ARRNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$304$2, -1ll, (void*)vr$40, -1ll, 0 );
		EVALERROR_( &TMP$304$2 );
		fb_StrDelete( (FBSTRING*)&TMP$304$2 );
		fb$result$1 = (boolean)0ll;
		goto label$882;
	}
	label$893:;
	label$892:;
	int64 OLDD1$1;
	OLDD1$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - LB1$1) + 1ll;
	int64 OLDD2$1;
	if( DIMS$1 != 2ll ) goto label$894;
	TMP$305$1 = (*(int64*)((uint8*)ARR$1 + 64ll) - LB2$1) + 1ll;
	goto label$937;
	label$894:;
	TMP$305$1 = 1ll;
	label$937:;
	OLDD2$1 = TMP$305$1;
	int64 NEWD1$1;
	NEWD1$1 = (UB1$1 - LB1$1) + 1ll;
	int64 NEWD2$1;
	if( DIMS$1 != 2ll ) goto label$895;
	TMP$306$1 = (UB2$1 - LB2$1) + 1ll;
	goto label$938;
	label$895:;
	TMP$306$1 = 1ll;
	label$938:;
	NEWD2$1 = TMP$306$1;
	int64 NEWTOTAL$1;
	NEWTOTAL$1 = NEWD1$1 * NEWD2$1;
	if( *(boolean*)((uint8*)ARR$1 + 24ll) == (boolean)0ll ) goto label$897;
	{
		FBSTRING* NEWSTR$2;
		NEWSTR$2 = (FBSTRING*)0ull;
		if( NEWTOTAL$1 <= 0ll ) goto label$899;
		{
			void* vr$57 = calloc( (uint64)(NEWTOTAL$1 * 24ll), 1ull );
			NEWSTR$2 = (FBSTRING*)vr$57;
			if( NEWSTR$2 != (FBSTRING*)0ull ) goto label$901;
			{
				FBSTRING TMP$308$4;
				FBSTRING TMP$309$4;
				__builtin_memset( &TMP$309$4, 0, 24ll );
				__builtin_memset( &TMP$308$4, 0, 24ll );
				FBSTRING* vr$61 = fb_StrConcat( &TMP$308$4, (void*)"Out of memory in REDIM PRESERVE: ", 34ll, (void*)ARRNAME$1, -1ll );
				fb_StrAssign( (void*)&TMP$309$4, -1ll, (void*)vr$61, -1ll, 0 );
				EVALERROR_( &TMP$309$4 );
				fb_StrDelete( (FBSTRING*)&TMP$309$4 );
				fb$result$1 = (boolean)0ll;
				goto label$882;
			}
			label$901:;
			label$900:;
		}
		label$899:;
		label$898:;
		if( ((int64)-(*(FBSTRING**)((uint8*)ARR$1 + 80ll) != (FBSTRING*)0ull) & (int64)-(NEWSTR$2 != (FBSTRING*)0ull)) == 0ll ) goto label$903;
		{
			int64 TMP$310$3;
			int64 TMP$311$3;
			int64 COPYR$3;
			if( OLDD1$1 >= NEWD1$1 ) goto label$904;
			TMP$310$3 = OLDD1$1;
			goto label$939;
			label$904:;
			TMP$310$3 = NEWD1$1;
			label$939:;
			COPYR$3 = TMP$310$3;
			int64 COPYC$3;
			if( OLDD2$1 >= NEWD2$1 ) goto label$905;
			TMP$311$3 = OLDD2$1;
			goto label$940;
			label$905:;
			TMP$311$3 = NEWD2$1;
			label$940:;
			COPYC$3 = TMP$311$3;
			{
				int64 R$4;
				R$4 = 0ll;
				int64 TMP$312$4;
				TMP$312$4 = COPYR$3 + -1ll;
				goto label$906;
				label$909:;
				{
					{
						int64 C$6;
						C$6 = 0ll;
						int64 TMP$313$6;
						TMP$313$6 = COPYC$3 + -1ll;
						goto label$910;
						label$913:;
						{
							fb_StrAssign( (void*)((uint8*)NEWSTR$2 + (((R$4 * NEWD2$1) + C$6) * 24ll)), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (((R$4 * OLDD2$1) + C$6) * 24ll)), -1ll, 0 );
						}
						label$911:;
						C$6 = C$6 + 1ll;
						label$910:;
						if( C$6 <= TMP$313$6 ) goto label$913;
						label$912:;
					}
				}
				label$907:;
				R$4 = R$4 + 1ll;
				label$906:;
				if( R$4 <= TMP$312$4 ) goto label$909;
				label$908:;
			}
		}
		label$903:;
		label$902:;
		ARRAYFREEDATA_( ARR$1 );
		*(FBSTRING**)((uint8*)ARR$1 + 80ll) = NEWSTR$2;
	}
	goto label$896;
	label$897:;
	{
		double* NEWNUM$2;
		NEWNUM$2 = (double*)0ull;
		FBSTRING* NEWAUXSTR$2;
		NEWAUXSTR$2 = (FBSTRING*)0ull;
		if( NEWTOTAL$1 <= 0ll ) goto label$915;
		{
			void* vr$84 = calloc( (uint64)(NEWTOTAL$1 << (3ll & 63ll)), 1ull );
			NEWNUM$2 = (double*)vr$84;
			if( NEWNUM$2 != (double*)0ull ) goto label$917;
			{
				FBSTRING TMP$314$4;
				FBSTRING TMP$315$4;
				__builtin_memset( &TMP$315$4, 0, 24ll );
				__builtin_memset( &TMP$314$4, 0, 24ll );
				FBSTRING* vr$88 = fb_StrConcat( &TMP$314$4, (void*)"Out of memory in REDIM PRESERVE: ", 34ll, (void*)ARRNAME$1, -1ll );
				fb_StrAssign( (void*)&TMP$315$4, -1ll, (void*)vr$88, -1ll, 0 );
				EVALERROR_( &TMP$315$4 );
				fb_StrDelete( (FBSTRING*)&TMP$315$4 );
				fb$result$1 = (boolean)0ll;
				goto label$882;
			}
			label$917:;
			label$916:;
			if( *(FBSTRING**)((uint8*)ARR$1 + 80ll) == (FBSTRING*)0ull ) goto label$919;
			{
				void* vr$94 = calloc( (uint64)(NEWTOTAL$1 * 24ll), 1ull );
				NEWAUXSTR$2 = (FBSTRING*)vr$94;
				if( NEWAUXSTR$2 != (FBSTRING*)0ull ) goto label$921;
				{
					FBSTRING TMP$316$5;
					FBSTRING TMP$317$5;
					free( (void*)NEWNUM$2 );
					__builtin_memset( &TMP$317$5, 0, 24ll );
					__builtin_memset( &TMP$316$5, 0, 24ll );
					FBSTRING* vr$98 = fb_StrConcat( &TMP$316$5, (void*)"Out of memory in REDIM PRESERVE: ", 34ll, (void*)ARRNAME$1, -1ll );
					fb_StrAssign( (void*)&TMP$317$5, -1ll, (void*)vr$98, -1ll, 0 );
					EVALERROR_( &TMP$317$5 );
					fb_StrDelete( (FBSTRING*)&TMP$317$5 );
					fb$result$1 = (boolean)0ll;
					goto label$882;
				}
				label$921:;
				label$920:;
			}
			label$919:;
			label$918:;
		}
		label$915:;
		label$914:;
		if( ((int64)-(*(double**)((uint8*)ARR$1 + 72ll) != (double*)0ull) & (int64)-(NEWNUM$2 != (double*)0ull)) == 0ll ) goto label$923;
		{
			int64 TMP$318$3;
			int64 TMP$319$3;
			int64 COPYR$3;
			if( OLDD1$1 >= NEWD1$1 ) goto label$924;
			TMP$318$3 = OLDD1$1;
			goto label$941;
			label$924:;
			TMP$318$3 = NEWD1$1;
			label$941:;
			COPYR$3 = TMP$318$3;
			int64 COPYC$3;
			if( OLDD2$1 >= NEWD2$1 ) goto label$925;
			TMP$319$3 = OLDD2$1;
			goto label$942;
			label$925:;
			TMP$319$3 = NEWD2$1;
			label$942:;
			COPYC$3 = TMP$319$3;
			{
				int64 R$4;
				R$4 = 0ll;
				int64 TMP$320$4;
				TMP$320$4 = COPYR$3 + -1ll;
				goto label$926;
				label$929:;
				{
					{
						int64 C$6;
						C$6 = 0ll;
						int64 TMP$321$6;
						TMP$321$6 = COPYC$3 + -1ll;
						goto label$930;
						label$933:;
						{
							*(double*)((uint8*)NEWNUM$2 + (((R$4 * NEWD2$1) + C$6) << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (((R$4 * OLDD2$1) + C$6) << (3ll & 63ll)));
							if( NEWAUXSTR$2 == (FBSTRING*)0ull ) goto label$935;
							{
								fb_StrAssign( (void*)((uint8*)NEWAUXSTR$2 + (((R$4 * NEWD2$1) + C$6) * 24ll)), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (((R$4 * OLDD2$1) + C$6) * 24ll)), -1ll, 0 );
								label$935:;
							}
						}
						label$931:;
						C$6 = C$6 + 1ll;
						label$930:;
						if( C$6 <= TMP$321$6 ) goto label$933;
						label$932:;
					}
				}
				label$927:;
				R$4 = R$4 + 1ll;
				label$926:;
				if( R$4 <= TMP$320$4 ) goto label$929;
				label$928:;
			}
		}
		label$923:;
		label$922:;
		ARRAYFREEDATA_( ARR$1 );
		*(double**)((uint8*)ARR$1 + 72ll) = NEWNUM$2;
		*(FBSTRING**)((uint8*)ARR$1 + 80ll) = NEWAUXSTR$2;
	}
	label$896:;
	*(int64*)((uint8*)ARR$1 + 48ll) = UB1$1;
	*(int64*)((uint8*)ARR$1 + 64ll) = UB2$1;
	fb$result$1 = (boolean)1ll;
	goto label$882;
	label$882:;
	return fb$result$1;
}

void ARRAYINSERTAT_( struct $10ARRAYITEMT* ARR$1, int64 IDX$1, double NUMVAL$1, FBSTRING* STRVAL$1, FBSTRING* RAWCODE$1 )
{
	label$943:;
	if( ((int64)-(ARR$1 == (struct $10ARRAYITEMT*)0ull) | (int64)-(*(int64*)((uint8*)ARR$1 + 32ll) != 1ll)) == 0ll ) goto label$946;
	{
		goto label$944;
		label$946:;
	}
	int64 OLDCNT$1;
	OLDCNT$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll;
	if( OLDCNT$1 >= 0ll ) goto label$948;
	{
		OLDCNT$1 = 0ll;
		label$948:;
	}
	int64 RELIDX$1;
	RELIDX$1 = IDX$1 - *(int64*)((uint8*)ARR$1 + 40ll);
	if( RELIDX$1 >= 0ll ) goto label$950;
	{
		RELIDX$1 = 0ll;
		label$950:;
	}
	if( RELIDX$1 <= OLDCNT$1 ) goto label$952;
	{
		RELIDX$1 = OLDCNT$1;
		label$952:;
	}
	int64 NEWCNT$1;
	NEWCNT$1 = OLDCNT$1 + 1ll;
	if( *(boolean*)((uint8*)ARR$1 + 24ll) == (boolean)0ll ) goto label$954;
	{
		FBSTRING* NEWBUF$2;
		void* vr$13 = calloc( (uint64)(NEWCNT$1 * 24ll), 1ull );
		NEWBUF$2 = (FBSTRING*)vr$13;
		if( NEWBUF$2 != (FBSTRING*)0ull ) goto label$956;
		{
			FBSTRING TMP$323$3;
			__builtin_memset( &TMP$323$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$323$3, -1ll, (void*)"Out of memory in array operation", 33ll, 0 );
			EVALERROR_( &TMP$323$3 );
			fb_StrDelete( (FBSTRING*)&TMP$323$3 );
			goto label$944;
		}
		label$956:;
		label$955:;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$324$3;
			TMP$324$3 = RELIDX$1 + -1ll;
			goto label$957;
			label$960:;
			{
				fb_StrAssign( (void*)((uint8*)NEWBUF$2 + (I$3 * 24ll)), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
			}
			label$958:;
			I$3 = I$3 + 1ll;
			label$957:;
			if( I$3 <= TMP$324$3 ) goto label$960;
			label$959:;
		}
		fb_StrAssign( (void*)((uint8*)NEWBUF$2 + (RELIDX$1 * 24ll)), -1ll, (void*)STRVAL$1, -1ll, 0 );
		{
			int64 I$3;
			I$3 = RELIDX$1;
			int64 TMP$325$3;
			TMP$325$3 = OLDCNT$1 + -1ll;
			goto label$961;
			label$964:;
			{
				fb_StrAssign( (void*)((uint8*)((uint8*)NEWBUF$2 + (I$3 * 24ll)) + 24ll), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
			}
			label$962:;
			I$3 = I$3 + 1ll;
			label$961:;
			if( I$3 <= TMP$325$3 ) goto label$964;
			label$963:;
		}
		ARRAYFREEDATA_( ARR$1 );
		*(FBSTRING**)((uint8*)ARR$1 + 80ll) = NEWBUF$2;
	}
	goto label$953;
	label$954:;
	{
		int64 TMP$326$2;
		boolean HASAUX$2;
		if( *(FBSTRING**)((uint8*)ARR$1 + 80ll) != (FBSTRING*)0ull ) goto label$965;
		int64 vr$37 = fb_StrLen( (void*)RAWCODE$1, -1ll );
		TMP$326$2 = (int64)-(vr$37 > 0ll);
		goto label$992;
		label$965:;
		TMP$326$2 = -1ll;
		label$992:;
		HASAUX$2 = (boolean)(TMP$326$2 != 0ll);
		double* NEWBUF$2;
		void* vr$41 = calloc( (uint64)(NEWCNT$1 << (3ll & 63ll)), 1ull );
		NEWBUF$2 = (double*)vr$41;
		if( NEWBUF$2 != (double*)0ull ) goto label$967;
		{
			FBSTRING TMP$327$3;
			__builtin_memset( &TMP$327$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$327$3, -1ll, (void*)"Out of memory in array operation", 33ll, 0 );
			EVALERROR_( &TMP$327$3 );
			fb_StrDelete( (FBSTRING*)&TMP$327$3 );
			goto label$944;
		}
		label$967:;
		label$966:;
		FBSTRING* NEWAUX$2;
		NEWAUX$2 = (FBSTRING*)0ull;
		if( HASAUX$2 == (boolean)0ll ) goto label$969;
		{
			void* vr$47 = calloc( (uint64)(NEWCNT$1 * 24ll), 1ull );
			NEWAUX$2 = (FBSTRING*)vr$47;
			if( NEWAUX$2 != (FBSTRING*)0ull ) goto label$971;
			{
				FBSTRING TMP$328$4;
				free( (void*)NEWBUF$2 );
				__builtin_memset( &TMP$328$4, 0, 24ll );
				fb_StrAssign( (void*)&TMP$328$4, -1ll, (void*)"Out of memory in array operation", 33ll, 0 );
				EVALERROR_( &TMP$328$4 );
				fb_StrDelete( (FBSTRING*)&TMP$328$4 );
				goto label$944;
			}
			label$971:;
			label$970:;
		}
		label$969:;
		label$968:;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$329$3;
			TMP$329$3 = RELIDX$1 + -1ll;
			goto label$972;
			label$975:;
			{
				*(double*)((uint8*)NEWBUF$2 + (I$3 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$3 << (3ll & 63ll)));
				if( NEWAUX$2 == (FBSTRING*)0ull ) goto label$977;
				{
					if( *(FBSTRING**)((uint8*)ARR$1 + 80ll) == (FBSTRING*)0ull ) goto label$979;
					{
						fb_StrAssign( (void*)((uint8*)NEWAUX$2 + (I$3 * 24ll)), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
					}
					goto label$978;
					label$979:;
					{
						FBSTRING* vr$67 = fb_DoubleToStr( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$3 << (3ll & 63ll))) );
						FBSTRING* vr$68 = fb_TRIM( (FBSTRING*)vr$67 );
						fb_StrAssign( (void*)((uint8*)NEWAUX$2 + (I$3 * 24ll)), -1ll, (void*)vr$68, -1ll, 0 );
					}
					label$978:;
				}
				label$977:;
				label$976:;
			}
			label$973:;
			I$3 = I$3 + 1ll;
			label$972:;
			if( I$3 <= TMP$329$3 ) goto label$975;
			label$974:;
		}
		*(double*)((uint8*)NEWBUF$2 + (RELIDX$1 << (3ll & 63ll))) = NUMVAL$1;
		if( NEWAUX$2 == (FBSTRING*)0ull ) goto label$981;
		{
			int64 vr$74 = fb_StrLen( (void*)RAWCODE$1, -1ll );
			if( vr$74 <= 0ll ) goto label$983;
			{
				fb_StrAssign( (void*)((uint8*)NEWAUX$2 + (RELIDX$1 * 24ll)), -1ll, (void*)RAWCODE$1, -1ll, 0 );
			}
			goto label$982;
			label$983:;
			{
				FBSTRING* vr$77 = fb_DoubleToStr( NUMVAL$1 );
				FBSTRING* vr$78 = fb_TRIM( (FBSTRING*)vr$77 );
				fb_StrAssign( (void*)((uint8*)NEWAUX$2 + (RELIDX$1 * 24ll)), -1ll, (void*)vr$78, -1ll, 0 );
			}
			label$982:;
		}
		label$981:;
		label$980:;
		{
			int64 I$3;
			I$3 = RELIDX$1;
			int64 TMP$330$3;
			TMP$330$3 = OLDCNT$1 + -1ll;
			goto label$984;
			label$987:;
			{
				*(double*)((uint8*)((uint8*)NEWBUF$2 + (I$3 << (3ll & 63ll))) + 8ll) = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$3 << (3ll & 63ll)));
				if( NEWAUX$2 == (FBSTRING*)0ull ) goto label$989;
				{
					if( *(FBSTRING**)((uint8*)ARR$1 + 80ll) == (FBSTRING*)0ull ) goto label$991;
					{
						fb_StrAssign( (void*)((uint8*)((uint8*)NEWAUX$2 + (I$3 * 24ll)) + 24ll), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
					}
					goto label$990;
					label$991:;
					{
						FBSTRING* vr$97 = fb_DoubleToStr( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$3 << (3ll & 63ll))) );
						FBSTRING* vr$98 = fb_TRIM( (FBSTRING*)vr$97 );
						fb_StrAssign( (void*)((uint8*)((uint8*)NEWAUX$2 + (I$3 * 24ll)) + 24ll), -1ll, (void*)vr$98, -1ll, 0 );
					}
					label$990:;
				}
				label$989:;
				label$988:;
			}
			label$985:;
			I$3 = I$3 + 1ll;
			label$984:;
			if( I$3 <= TMP$330$3 ) goto label$987;
			label$986:;
		}
		ARRAYFREEDATA_( ARR$1 );
		*(double**)((uint8*)ARR$1 + 72ll) = NEWBUF$2;
		*(FBSTRING**)((uint8*)ARR$1 + 80ll) = NEWAUX$2;
	}
	label$953:;
	label$944:;
}

void ARRAYDELETEAT_( struct $10ARRAYITEMT* ARR$1, int64 IDX$1 )
{
	label$993:;
	if( ((int64)-(ARR$1 == (struct $10ARRAYITEMT*)0ull) | (int64)-(*(int64*)((uint8*)ARR$1 + 32ll) != 1ll)) == 0ll ) goto label$996;
	{
		goto label$994;
		label$996:;
	}
	int64 OLDCNT$1;
	OLDCNT$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll;
	if( OLDCNT$1 > 0ll ) goto label$998;
	{
		FBSTRING TMP$332$2;
		__builtin_memset( &TMP$332$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$332$2, -1ll, (void*)"Cannot delete from empty array", 31ll, 0 );
		EVALERROR_( &TMP$332$2 );
		fb_StrDelete( (FBSTRING*)&TMP$332$2 );
		goto label$994;
		label$998:;
	}
	int64 RELIDX$1;
	RELIDX$1 = IDX$1 - *(int64*)((uint8*)ARR$1 + 40ll);
	if( ((int64)-(RELIDX$1 < 0ll) | (int64)-(RELIDX$1 >= OLDCNT$1)) == 0ll ) goto label$1000;
	{
		FBSTRING TMP$334$2;
		__builtin_memset( &TMP$334$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$334$2, -1ll, (void*)"Subscript out of range in DELETE", 33ll, 0 );
		EVALERROR_( &TMP$334$2 );
		fb_StrDelete( (FBSTRING*)&TMP$334$2 );
		goto label$994;
	}
	label$1000:;
	label$999:;
	int64 NEWCNT$1;
	NEWCNT$1 = OLDCNT$1 + -1ll;
	if( NEWCNT$1 != 0ll ) goto label$1002;
	{
		ARRAYFREEDATA_( ARR$1 );
		*(int64*)((uint8*)ARR$1 + 48ll) = *(int64*)((uint8*)ARR$1 + 40ll) + -1ll;
		goto label$994;
	}
	label$1002:;
	label$1001:;
	if( *(boolean*)((uint8*)ARR$1 + 24ll) == (boolean)0ll ) goto label$1004;
	{
		FBSTRING* NEWBUF$2;
		void* vr$27 = calloc( (uint64)(NEWCNT$1 * 24ll), 1ull );
		NEWBUF$2 = (FBSTRING*)vr$27;
		if( NEWBUF$2 != (FBSTRING*)0ull ) goto label$1006;
		{
			FBSTRING TMP$335$3;
			__builtin_memset( &TMP$335$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$335$3, -1ll, (void*)"Out of memory in array operation", 33ll, 0 );
			EVALERROR_( &TMP$335$3 );
			fb_StrDelete( (FBSTRING*)&TMP$335$3 );
			goto label$994;
		}
		label$1006:;
		label$1005:;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$336$3;
			TMP$336$3 = RELIDX$1 + -1ll;
			goto label$1007;
			label$1010:;
			{
				fb_StrAssign( (void*)((uint8*)NEWBUF$2 + (I$3 * 24ll)), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
			}
			label$1008:;
			I$3 = I$3 + 1ll;
			label$1007:;
			if( I$3 <= TMP$336$3 ) goto label$1010;
			label$1009:;
		}
		{
			int64 I$3;
			I$3 = RELIDX$1 + 1ll;
			int64 TMP$337$3;
			TMP$337$3 = OLDCNT$1 + -1ll;
			goto label$1011;
			label$1014:;
			{
				fb_StrAssign( (void*)((uint8*)((uint8*)NEWBUF$2 + (I$3 * 24ll)) + -24ll), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
			}
			label$1012:;
			I$3 = I$3 + 1ll;
			label$1011:;
			if( I$3 <= TMP$337$3 ) goto label$1014;
			label$1013:;
		}
		ARRAYFREEDATA_( ARR$1 );
		*(FBSTRING**)((uint8*)ARR$1 + 80ll) = NEWBUF$2;
	}
	goto label$1003;
	label$1004:;
	{
		double* NEWBUF$2;
		void* vr$50 = calloc( (uint64)(NEWCNT$1 << (3ll & 63ll)), 1ull );
		NEWBUF$2 = (double*)vr$50;
		if( NEWBUF$2 != (double*)0ull ) goto label$1016;
		{
			FBSTRING TMP$338$3;
			__builtin_memset( &TMP$338$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$338$3, -1ll, (void*)"Out of memory in array operation", 33ll, 0 );
			EVALERROR_( &TMP$338$3 );
			fb_StrDelete( (FBSTRING*)&TMP$338$3 );
			goto label$994;
		}
		label$1016:;
		label$1015:;
		FBSTRING* NEWAUX$2;
		NEWAUX$2 = (FBSTRING*)0ull;
		if( *(FBSTRING**)((uint8*)ARR$1 + 80ll) == (FBSTRING*)0ull ) goto label$1018;
		{
			void* vr$57 = calloc( (uint64)(NEWCNT$1 * 24ll), 1ull );
			NEWAUX$2 = (FBSTRING*)vr$57;
			if( NEWAUX$2 != (FBSTRING*)0ull ) goto label$1020;
			{
				FBSTRING TMP$339$4;
				free( (void*)NEWBUF$2 );
				__builtin_memset( &TMP$339$4, 0, 24ll );
				fb_StrAssign( (void*)&TMP$339$4, -1ll, (void*)"Out of memory in array operation", 33ll, 0 );
				EVALERROR_( &TMP$339$4 );
				fb_StrDelete( (FBSTRING*)&TMP$339$4 );
				goto label$994;
			}
			label$1020:;
			label$1019:;
		}
		label$1018:;
		label$1017:;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$340$3;
			TMP$340$3 = RELIDX$1 + -1ll;
			goto label$1021;
			label$1024:;
			{
				*(double*)((uint8*)NEWBUF$2 + (I$3 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$3 << (3ll & 63ll)));
				if( NEWAUX$2 == (FBSTRING*)0ull ) goto label$1026;
				{
					fb_StrAssign( (void*)((uint8*)NEWAUX$2 + (I$3 * 24ll)), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
				}
				label$1026:;
				label$1025:;
			}
			label$1022:;
			I$3 = I$3 + 1ll;
			label$1021:;
			if( I$3 <= TMP$340$3 ) goto label$1024;
			label$1023:;
		}
		{
			int64 I$3;
			I$3 = RELIDX$1 + 1ll;
			int64 TMP$341$3;
			TMP$341$3 = OLDCNT$1 + -1ll;
			goto label$1027;
			label$1030:;
			{
				*(double*)((uint8*)((uint8*)NEWBUF$2 + (I$3 << (3ll & 63ll))) + -8ll) = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$3 << (3ll & 63ll)));
				if( NEWAUX$2 == (FBSTRING*)0ull ) goto label$1032;
				{
					fb_StrAssign( (void*)((uint8*)((uint8*)NEWAUX$2 + (I$3 * 24ll)) + -24ll), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
				}
				label$1032:;
				label$1031:;
			}
			label$1028:;
			I$3 = I$3 + 1ll;
			label$1027:;
			if( I$3 <= TMP$341$3 ) goto label$1030;
			label$1029:;
		}
		ARRAYFREEDATA_( ARR$1 );
		*(double**)((uint8*)ARR$1 + 72ll) = NEWBUF$2;
		*(FBSTRING**)((uint8*)ARR$1 + 80ll) = NEWAUX$2;
	}
	label$1003:;
	*(int64*)((uint8*)ARR$1 + 48ll) = (*(int64*)((uint8*)ARR$1 + 40ll) + NEWCNT$1) + -1ll;
	label$994:;
}

void ARRAYERASE_( struct $10ARRAYLISTT* AL$1, FBSTRING* ARRNAME$1 )
{
	label$1033:;
	if( AL$1 != (struct $10ARRAYLISTT*)0ull ) goto label$1036;
	{
		goto label$1034;
		label$1036:;
	}
	struct $10ARRAYITEMT* TARGET$1;
	struct $10ARRAYITEMT* vr$0 = ARRAYFIND_( AL$1, ARRNAME$1 );
	TARGET$1 = vr$0;
	if( TARGET$1 != (struct $10ARRAYITEMT*)0ull ) goto label$1038;
	{
		FBSTRING TMP$343$2;
		FBSTRING TMP$344$2;
		__builtin_memset( &TMP$344$2, 0, 24ll );
		__builtin_memset( &TMP$343$2, 0, 24ll );
		FBSTRING* vr$4 = fb_StrConcat( &TMP$343$2, (void*)"Array not dimensioned in ERASE: ", 33ll, (void*)ARRNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$344$2, -1ll, (void*)vr$4, -1ll, 0 );
		EVALERROR_( &TMP$344$2 );
		fb_StrDelete( (FBSTRING*)&TMP$344$2 );
		goto label$1034;
	}
	label$1038:;
	label$1037:;
	int64 IDX$1;
	IDX$1 = -1ll;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$345$2;
		TMP$345$2 = *(int64*)AL$1 + -1ll;
		goto label$1039;
		label$1042:;
		{
			if( (struct $10ARRAYITEMT*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (I$2 * 88ll)) != TARGET$1 ) goto label$1044;
			{
				IDX$1 = I$2;
				goto label$1041;
			}
			label$1044:;
			label$1043:;
		}
		label$1040:;
		I$2 = I$2 + 1ll;
		label$1039:;
		if( I$2 <= TMP$345$2 ) goto label$1042;
		label$1041:;
	}
	if( IDX$1 >= 0ll ) goto label$1046;
	{
		goto label$1034;
		label$1046:;
	}
	ARRAYFREEDATA_( (struct $10ARRAYITEMT*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (IDX$1 * 88ll)) );
	fb_StrAssign( (void*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (IDX$1 * 88ll)), -1ll, (void*)"", 1ll, 0 );
	{
		int64 K$2;
		K$2 = IDX$1;
		int64 TMP$346$2;
		TMP$346$2 = *(int64*)AL$1 + -2ll;
		goto label$1047;
		label$1050:;
		{
			_ZN10ARRAYITEMTaSERKS_( (struct $10ARRAYITEMT*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (K$2 * 88ll)), (struct $10ARRAYITEMT*)((uint8*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (K$2 * 88ll)) + 88ll) );
		}
		label$1048:;
		K$2 = K$2 + 1ll;
		label$1047:;
		if( K$2 <= TMP$346$2 ) goto label$1050;
		label$1049:;
	}
	fb_StrAssign( (void*)((uint8*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (*(int64*)AL$1 * 88ll)) + -88ll), -1ll, (void*)"", 1ll, 0 );
	*(double**)((uint8*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (*(int64*)AL$1 * 88ll)) + -16ll) = (double*)0ull;
	*(FBSTRING**)((uint8*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (*(int64*)AL$1 * 88ll)) + -8ll) = (FBSTRING*)0ull;
	*(int64*)AL$1 = *(int64*)AL$1 + -1ll;
	label$1034:;
}

boolean ARRAYUNIQUE_( struct $10ARRAYLISTT* AL$1, FBSTRING* SRCNAME$1, FBSTRING* DSTNAME$1 )
{
	int64 TMP$356$1;
	int64 TMP$357$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1051:;
	struct $10ARRAYITEMT* SRC$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( AL$1, SRCNAME$1 );
	SRC$1 = vr$1;
	if( SRC$1 != (struct $10ARRAYITEMT*)0ull ) goto label$1054;
	{
		FBSTRING TMP$348$2;
		FBSTRING TMP$349$2;
		__builtin_memset( &TMP$349$2, 0, 24ll );
		__builtin_memset( &TMP$348$2, 0, 24ll );
		FBSTRING* vr$5 = fb_StrConcat( &TMP$348$2, (void*)"Source array not dimensioned in UNIQUE: ", 41ll, (void*)SRCNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$349$2, -1ll, (void*)vr$5, -1ll, 0 );
		EVALERROR_( &TMP$349$2 );
		fb_StrDelete( (FBSTRING*)&TMP$349$2 );
		fb$result$1 = (boolean)0ll;
		goto label$1052;
	}
	label$1054:;
	label$1053:;
	FBSTRING CLEANDST$1;
	FBSTRING* vr$9 = fb_TRIM( (FBSTRING*)DSTNAME$1 );
	fb_StrInit( (void*)&CLEANDST$1, -1ll, (void*)vr$9, -1ll, 0 );
	boolean DSTISSTR$1;
	FBSTRING* vr$12 = fb_RIGHT( (FBSTRING*)&CLEANDST$1, 1ll );
	int32 vr$13 = fb_StrCompare( (void*)vr$12, -1ll, (void*)"$", 2ll );
	DSTISSTR$1 = (boolean)((int64)-((int64)vr$13 == 0ll) != 0ll);
	if( *(boolean*)((uint8*)SRC$1 + 24ll) == DSTISSTR$1 ) goto label$1056;
	{
		FBSTRING TMP$352$2;
		FBSTRING TMP$353$2;
		FBSTRING TMP$354$2;
		FBSTRING TMP$355$2;
		__builtin_memset( &TMP$355$2, 0, 24ll );
		__builtin_memset( &TMP$352$2, 0, 24ll );
		FBSTRING* vr$22 = fb_StrConcat( &TMP$352$2, (void*)"Type mismatch in UNIQUE between ", 33ll, (void*)SRCNAME$1, -1ll );
		__builtin_memset( &TMP$353$2, 0, 24ll );
		FBSTRING* vr$25 = fb_StrConcat( &TMP$353$2, (void*)vr$22, -1ll, (void*)" and ", 6ll );
		__builtin_memset( &TMP$354$2, 0, 24ll );
		FBSTRING* vr$28 = fb_StrConcat( &TMP$354$2, (void*)vr$25, -1ll, (void*)&CLEANDST$1, -1ll );
		fb_StrAssign( (void*)&TMP$355$2, -1ll, (void*)vr$28, -1ll, 0 );
		EVALERROR_( &TMP$355$2 );
		fb_StrDelete( (FBSTRING*)&TMP$355$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
		goto label$1052;
	}
	label$1056:;
	label$1055:;
	int64 D1$1;
	D1$1 = (*(int64*)((uint8*)SRC$1 + 48ll) - *(int64*)((uint8*)SRC$1 + 40ll)) + 1ll;
	int64 D2$1;
	if( *(int64*)((uint8*)SRC$1 + 32ll) != 2ll ) goto label$1057;
	TMP$356$1 = (*(int64*)((uint8*)SRC$1 + 64ll) - *(int64*)((uint8*)SRC$1 + 56ll)) + 1ll;
	goto label$1119;
	label$1057:;
	TMP$356$1 = 1ll;
	label$1119:;
	D2$1 = TMP$356$1;
	int64 TOTALELEMS$1;
	if( ((int64)-(D1$1 > 0ll) & (int64)-(D2$1 > 0ll)) == 0ll ) goto label$1058;
	TMP$357$1 = D1$1 * D2$1;
	goto label$1120;
	label$1058:;
	TMP$357$1 = 0ll;
	label$1120:;
	TOTALELEMS$1 = TMP$357$1;
	if( TOTALELEMS$1 > 0ll ) goto label$1060;
	{
		boolean vr$47 = ARRAYCREATE_( AL$1, &CLEANDST$1, 1ll, 0ll, -1ll, 0ll, 0ll );
		fb$result$1 = vr$47;
		fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
		goto label$1052;
		label$1060:;
	}
	if( *(boolean*)((uint8*)SRC$1 + 24ll) == (boolean)0ll ) goto label$1062;
	{
		FBSTRING* TMPSTR$2;
		void* vr$51 = calloc( (uint64)(TOTALELEMS$1 * 24ll), 1ull );
		TMPSTR$2 = (FBSTRING*)vr$51;
		if( TMPSTR$2 != (FBSTRING*)0ull ) goto label$1064;
		{
			FBSTRING TMP$359$3;
			FBSTRING TMP$360$3;
			__builtin_memset( &TMP$360$3, 0, 24ll );
			__builtin_memset( &TMP$359$3, 0, 24ll );
			FBSTRING* vr$55 = fb_StrConcat( &TMP$359$3, (void*)"Out of memory in UNIQUE: ", 26ll, (void*)SRCNAME$1, -1ll );
			fb_StrAssign( (void*)&TMP$360$3, -1ll, (void*)vr$55, -1ll, 0 );
			EVALERROR_( &TMP$360$3 );
			fb_StrDelete( (FBSTRING*)&TMP$360$3 );
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
			goto label$1052;
		}
		label$1064:;
		label$1063:;
		int64 UCNT$2;
		UCNT$2 = 0ll;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$361$3;
			TMP$361$3 = TOTALELEMS$1 + -1ll;
			goto label$1065;
			label$1068:;
			{
				FBSTRING V$4;
				fb_StrInit( (void*)&V$4, -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)SRC$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
				boolean FOUND$4;
				FOUND$4 = (boolean)0ll;
				{
					int64 J$5;
					J$5 = 0ll;
					int64 TMP$362$5;
					TMP$362$5 = UCNT$2 + -1ll;
					goto label$1069;
					label$1072:;
					{
						int32 vr$69 = fb_StrCompare( (void*)((uint8*)TMPSTR$2 + (J$5 * 24ll)), -1ll, (void*)&V$4, -1ll );
						if( (int64)vr$69 != 0ll ) goto label$1074;
						{
							FOUND$4 = (boolean)1ll;
							goto label$1071;
							label$1074:;
						}
					}
					label$1070:;
					J$5 = J$5 + 1ll;
					label$1069:;
					if( J$5 <= TMP$362$5 ) goto label$1072;
					label$1071:;
				}
				if( (boolean)(FOUND$4 == 0ll) == (boolean)0ll ) goto label$1076;
				{
					fb_StrAssign( (void*)((uint8*)TMPSTR$2 + (UCNT$2 * 24ll)), -1ll, (void*)&V$4, -1ll, 0 );
					UCNT$2 = UCNT$2 + 1ll;
				}
				label$1076:;
				label$1075:;
				fb_StrDelete( (FBSTRING*)&V$4 );
			}
			label$1066:;
			I$3 = I$3 + 1ll;
			label$1065:;
			if( I$3 <= TMP$361$3 ) goto label$1068;
			label$1067:;
		}
		boolean OK$2;
		boolean vr$81 = ARRAYCREATE_( AL$1, &CLEANDST$1, 1ll, 0ll, UCNT$2 + -1ll, 0ll, 0ll );
		OK$2 = vr$81;
		if( OK$2 == (boolean)0ll ) goto label$1078;
		{
			struct $10ARRAYITEMT* DST$3;
			struct $10ARRAYITEMT* vr$83 = ARRAYFIND_( AL$1, &CLEANDST$1 );
			DST$3 = vr$83;
			{
				int64 I$4;
				I$4 = 0ll;
				int64 TMP$363$4;
				TMP$363$4 = UCNT$2 + -1ll;
				goto label$1079;
				label$1082:;
				{
					fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)DST$3 + 80ll) + (I$4 * 24ll)), -1ll, (void*)((uint8*)TMPSTR$2 + (I$4 * 24ll)), -1ll, 0 );
					fb_StrAssign( (void*)((uint8*)TMPSTR$2 + (I$4 * 24ll)), -1ll, (void*)"", 1ll, 0 );
				}
				label$1080:;
				I$4 = I$4 + 1ll;
				label$1079:;
				if( I$4 <= TMP$363$4 ) goto label$1082;
				label$1081:;
			}
		}
		goto label$1077;
		label$1078:;
		{
			{
				int64 I$4;
				I$4 = 0ll;
				int64 TMP$364$4;
				TMP$364$4 = UCNT$2 + -1ll;
				goto label$1083;
				label$1086:;
				{
					fb_StrAssign( (void*)((uint8*)TMPSTR$2 + (I$4 * 24ll)), -1ll, (void*)"", 1ll, 0 );
				}
				label$1084:;
				I$4 = I$4 + 1ll;
				label$1083:;
				if( I$4 <= TMP$364$4 ) goto label$1086;
				label$1085:;
			}
		}
		label$1077:;
		free( (void*)TMPSTR$2 );
		fb$result$1 = OK$2;
		fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
		goto label$1052;
	}
	goto label$1061;
	label$1062:;
	{
		if( *(double**)((uint8*)SRC$1 + 72ll) != (double*)0ull ) goto label$1088;
		{
			FBSTRING TMP$366$3;
			FBSTRING TMP$367$3;
			__builtin_memset( &TMP$367$3, 0, 24ll );
			__builtin_memset( &TMP$366$3, 0, 24ll );
			FBSTRING* vr$102 = fb_StrConcat( &TMP$366$3, (void*)"Invalid numeric array in UNIQUE: ", 34ll, (void*)SRCNAME$1, -1ll );
			fb_StrAssign( (void*)&TMP$367$3, -1ll, (void*)vr$102, -1ll, 0 );
			EVALERROR_( &TMP$367$3 );
			fb_StrDelete( (FBSTRING*)&TMP$367$3 );
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
			goto label$1052;
		}
		label$1088:;
		label$1087:;
		double* TMPNUM$2;
		void* vr$108 = calloc( (uint64)(TOTALELEMS$1 << (3ll & 63ll)), 1ull );
		TMPNUM$2 = (double*)vr$108;
		if( TMPNUM$2 != (double*)0ull ) goto label$1090;
		{
			FBSTRING TMP$368$3;
			FBSTRING TMP$369$3;
			__builtin_memset( &TMP$369$3, 0, 24ll );
			__builtin_memset( &TMP$368$3, 0, 24ll );
			FBSTRING* vr$112 = fb_StrConcat( &TMP$368$3, (void*)"Out of memory in UNIQUE: ", 26ll, (void*)SRCNAME$1, -1ll );
			fb_StrAssign( (void*)&TMP$369$3, -1ll, (void*)vr$112, -1ll, 0 );
			EVALERROR_( &TMP$369$3 );
			fb_StrDelete( (FBSTRING*)&TMP$369$3 );
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
			goto label$1052;
		}
		label$1090:;
		label$1089:;
		FBSTRING* TMPAUX$2;
		TMPAUX$2 = (FBSTRING*)0ull;
		if( *(FBSTRING**)((uint8*)SRC$1 + 80ll) == (FBSTRING*)0ull ) goto label$1092;
		{
			void* vr$119 = calloc( (uint64)(TOTALELEMS$1 * 24ll), 1ull );
			TMPAUX$2 = (FBSTRING*)vr$119;
			if( TMPAUX$2 != (FBSTRING*)0ull ) goto label$1094;
			{
				FBSTRING TMP$370$4;
				FBSTRING TMP$371$4;
				free( (void*)TMPNUM$2 );
				__builtin_memset( &TMP$371$4, 0, 24ll );
				__builtin_memset( &TMP$370$4, 0, 24ll );
				FBSTRING* vr$123 = fb_StrConcat( &TMP$370$4, (void*)"Out of memory in UNIQUE: ", 26ll, (void*)SRCNAME$1, -1ll );
				fb_StrAssign( (void*)&TMP$371$4, -1ll, (void*)vr$123, -1ll, 0 );
				EVALERROR_( &TMP$371$4 );
				fb_StrDelete( (FBSTRING*)&TMP$371$4 );
				fb$result$1 = (boolean)0ll;
				fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
				goto label$1052;
			}
			label$1094:;
			label$1093:;
		}
		label$1092:;
		label$1091:;
		int64 UCNT$2;
		UCNT$2 = 0ll;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$372$3;
			TMP$372$3 = TOTALELEMS$1 + -1ll;
			goto label$1095;
			label$1098:;
			{
				double V$4;
				V$4 = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (I$3 << (3ll & 63ll)));
				boolean FOUND$4;
				FOUND$4 = (boolean)0ll;
				{
					int64 J$5;
					J$5 = 0ll;
					int64 TMP$373$5;
					TMP$373$5 = UCNT$2 + -1ll;
					goto label$1099;
					label$1102:;
					{
						if( *(double*)((uint8*)TMPNUM$2 + (J$5 << (3ll & 63ll))) != V$4 ) goto label$1104;
						{
							FOUND$4 = (boolean)1ll;
							goto label$1101;
							label$1104:;
						}
					}
					label$1100:;
					J$5 = J$5 + 1ll;
					label$1099:;
					if( J$5 <= TMP$373$5 ) goto label$1102;
					label$1101:;
				}
				if( (boolean)(FOUND$4 == 0ll) == (boolean)0ll ) goto label$1106;
				{
					*(double*)((uint8*)TMPNUM$2 + (UCNT$2 << (3ll & 63ll))) = V$4;
					if( TMPAUX$2 == (FBSTRING*)0ull ) goto label$1108;
					{
						fb_StrAssign( (void*)((uint8*)TMPAUX$2 + (UCNT$2 * 24ll)), -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)SRC$1 + 80ll) + (I$3 * 24ll)), -1ll, 0 );
						label$1108:;
					}
					UCNT$2 = UCNT$2 + 1ll;
				}
				label$1106:;
				label$1105:;
			}
			label$1096:;
			I$3 = I$3 + 1ll;
			label$1095:;
			if( I$3 <= TMP$372$3 ) goto label$1098;
			label$1097:;
		}
		boolean OK$2;
		boolean vr$148 = ARRAYCREATE_( AL$1, &CLEANDST$1, 1ll, 0ll, UCNT$2 + -1ll, 0ll, 0ll );
		OK$2 = vr$148;
		if( OK$2 == (boolean)0ll ) goto label$1110;
		{
			struct $10ARRAYITEMT* DST$3;
			struct $10ARRAYITEMT* vr$150 = ARRAYFIND_( AL$1, &CLEANDST$1 );
			DST$3 = vr$150;
			{
				int64 I$4;
				I$4 = 0ll;
				int64 TMP$374$4;
				TMP$374$4 = UCNT$2 + -1ll;
				goto label$1111;
				label$1114:;
				{
					*(double*)((uint8*)*(double**)((uint8*)DST$3 + 72ll) + (I$4 << (3ll & 63ll))) = *(double*)((uint8*)TMPNUM$2 + (I$4 << (3ll & 63ll)));
					if( TMPAUX$2 == (FBSTRING*)0ull ) goto label$1116;
					{
						fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)DST$3 + 80ll) + (I$4 * 24ll)), -1ll, (void*)((uint8*)TMPAUX$2 + (I$4 * 24ll)), -1ll, 0 );
						fb_StrAssign( (void*)((uint8*)TMPAUX$2 + (I$4 * 24ll)), -1ll, (void*)"", 1ll, 0 );
						label$1116:;
					}
				}
				label$1112:;
				I$4 = I$4 + 1ll;
				label$1111:;
				if( I$4 <= TMP$374$4 ) goto label$1114;
				label$1113:;
			}
		}
		label$1110:;
		label$1109:;
		if( TMPAUX$2 == (FBSTRING*)0ull ) goto label$1118;
		{
			free( (void*)TMPAUX$2 );
			label$1118:;
		}
		free( (void*)TMPNUM$2 );
		fb$result$1 = OK$2;
		fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
		goto label$1052;
	}
	label$1061:;
	fb_StrDelete( (FBSTRING*)&CLEANDST$1 );
	label$1052:;
	return fb$result$1;
}

int64 ARRAYCOUNT_( struct $10ARRAYLISTT* AL$1, FBSTRING* ARRNAME$1, boolean ISSTRSEARCH$1, double NUMTARGET$1, FBSTRING* STRTARGET$1 )
{
	int64 TMP$375$1;
	int64 TMP$376$1;
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1121:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( AL$1, ARRNAME$1 );
	ARR$1 = vr$1;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$1124;
	{
		fb$result$1 = 0ll;
		goto label$1122;
		label$1124:;
	}
	if( *(boolean*)((uint8*)ARR$1 + 24ll) == ISSTRSEARCH$1 ) goto label$1126;
	{
		fb$result$1 = 0ll;
		goto label$1122;
		label$1126:;
	}
	int64 D1$1;
	D1$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll;
	int64 D2$1;
	if( *(int64*)((uint8*)ARR$1 + 32ll) != 2ll ) goto label$1127;
	TMP$375$1 = (*(int64*)((uint8*)ARR$1 + 64ll) - *(int64*)((uint8*)ARR$1 + 56ll)) + 1ll;
	goto label$1139;
	label$1127:;
	TMP$375$1 = 1ll;
	label$1139:;
	D2$1 = TMP$375$1;
	int64 TOTALELEMS$1;
	if( ((int64)-(D1$1 > 0ll) & (int64)-(D2$1 > 0ll)) == 0ll ) goto label$1128;
	TMP$376$1 = D1$1 * D2$1;
	goto label$1140;
	label$1128:;
	TMP$376$1 = 0ll;
	label$1140:;
	TOTALELEMS$1 = TMP$376$1;
	int64 CNT$1;
	CNT$1 = 0ll;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$377$2;
		TMP$377$2 = TOTALELEMS$1 + -1ll;
		goto label$1129;
		label$1132:;
		{
			if( *(boolean*)((uint8*)ARR$1 + 24ll) == (boolean)0ll ) goto label$1134;
			{
				int32 vr$21 = fb_StrCompare( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$2 * 24ll)), -1ll, (void*)STRTARGET$1, -1ll );
				if( (int64)vr$21 != 0ll ) goto label$1136;
				{
					CNT$1 = CNT$1 + 1ll;
					label$1136:;
				}
			}
			goto label$1133;
			label$1134:;
			{
				if( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll))) != NUMTARGET$1 ) goto label$1138;
				{
					CNT$1 = CNT$1 + 1ll;
					label$1138:;
				}
			}
			label$1133:;
		}
		label$1130:;
		I$2 = I$2 + 1ll;
		label$1129:;
		if( I$2 <= TMP$377$2 ) goto label$1132;
		label$1131:;
	}
	fb$result$1 = CNT$1;
	goto label$1122;
	label$1122:;
	return fb$result$1;
}

void ARRAYSETNUMELEM_( struct $10ARRAYITEMT* ARR$1, int64 FLATIDX$1, double NUMVAL$1, FBSTRING* ENCODEDVAL$1, boolean ISCOMPLEXORRAT$1 )
{
	int64 TMP$378$1;
	int64 TMP$379$1;
	label$1141:;
	if( ((int64)-(ARR$1 == (struct $10ARRAYITEMT*)0ull) | (int64)-(*(boolean*)((uint8*)ARR$1 + 24ll))) == 0ll ) goto label$1144;
	{
		goto label$1142;
		label$1144:;
	}
	if( FLATIDX$1 >= 0ll ) goto label$1146;
	{
		goto label$1142;
		label$1146:;
	}
	int64 D1$1;
	D1$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll;
	int64 D2$1;
	if( *(int64*)((uint8*)ARR$1 + 32ll) != 2ll ) goto label$1147;
	TMP$378$1 = (*(int64*)((uint8*)ARR$1 + 64ll) - *(int64*)((uint8*)ARR$1 + 56ll)) + 1ll;
	goto label$1165;
	label$1147:;
	TMP$378$1 = 1ll;
	label$1165:;
	D2$1 = TMP$378$1;
	int64 TOT$1;
	TOT$1 = D1$1 * D2$1;
	if( TOT$1 > 0ll ) goto label$1149;
	{
		goto label$1142;
		label$1149:;
	}
	if( FLATIDX$1 < TOT$1 ) goto label$1151;
	{
		goto label$1142;
		label$1151:;
	}
	if( *(double**)((uint8*)ARR$1 + 72ll) != (double*)0ull ) goto label$1153;
	{
		goto label$1142;
		label$1153:;
	}
	*(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (FLATIDX$1 << (3ll & 63ll))) = NUMVAL$1;
	if( (int64)-ISCOMPLEXORRAT$1 == 0ll ) goto label$1154;
	TMP$379$1 = (int64)-(*(FBSTRING**)((uint8*)ARR$1 + 80ll) == (FBSTRING*)0ull);
	goto label$1166;
	label$1154:;
	TMP$379$1 = 0ll;
	label$1166:;
	if( TMP$379$1 == 0ll ) goto label$1156;
	{
		void* vr$22 = calloc( (uint64)(TOT$1 * 24ll), 1ull );
		*(FBSTRING**)((uint8*)ARR$1 + 80ll) = (FBSTRING*)vr$22;
		if( *(FBSTRING**)((uint8*)ARR$1 + 80ll) != (FBSTRING*)0ull ) goto label$1158;
		{
			FBSTRING TMP$381$3;
			__builtin_memset( &TMP$381$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$381$3, -1ll, (void*)"Out of memory creating array metadata", 38ll, 0 );
			EVALERROR_( &TMP$381$3 );
			fb_StrDelete( (FBSTRING*)&TMP$381$3 );
			goto label$1142;
		}
		label$1158:;
		label$1157:;
		{
			int64 K$3;
			K$3 = 0ll;
			int64 TMP$382$3;
			TMP$382$3 = TOT$1 + -1ll;
			goto label$1159;
			label$1162:;
			{
				FBSTRING* vr$33 = fb_DoubleToStr( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (K$3 << (3ll & 63ll))) );
				FBSTRING* vr$34 = fb_TRIM( (FBSTRING*)vr$33 );
				fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (K$3 * 24ll)), -1ll, (void*)vr$34, -1ll, 0 );
			}
			label$1160:;
			K$3 = K$3 + 1ll;
			label$1159:;
			if( K$3 <= TMP$382$3 ) goto label$1162;
			label$1161:;
		}
	}
	label$1156:;
	label$1155:;
	if( *(FBSTRING**)((uint8*)ARR$1 + 80ll) == (FBSTRING*)0ull ) goto label$1164;
	{
		fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (FLATIDX$1 * 24ll)), -1ll, (void*)ENCODEDVAL$1, -1ll, 0 );
		label$1164:;
	}
	label$1142:;
}

void ARRAYLISTDELETE_( struct $10ARRAYLISTT* AL$1 )
{
	label$1167:;
	if( AL$1 != (struct $10ARRAYLISTT*)0ull ) goto label$1170;
	{
		goto label$1168;
		label$1170:;
	}
	if( *(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) == (struct $10ARRAYITEMT*)0ull ) goto label$1172;
	{
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$383$3;
			TMP$383$3 = *(int64*)AL$1 + -1ll;
			goto label$1173;
			label$1176:;
			{
				ARRAYFREEDATA_( (struct $10ARRAYITEMT*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (I$3 * 88ll)) );
				fb_StrAssign( (void*)((uint8*)*(struct $10ARRAYITEMT**)((uint8*)AL$1 + 16ll) + (I$3 * 88ll)), -1ll, (void*)"", 1ll, 0 );
			}
			label$1174:;
			I$3 = I$3 + 1ll;
			label$1173:;
			if( I$3 <= TMP$383$3 ) goto label$1176;
			label$1175:;
		}
		free( *(void**)((uint8*)AL$1 + 16ll) );
	}
	label$1172:;
	label$1171:;
	free( (void*)AL$1 );
	label$1168:;
}

void FILEINITALL_( void )
{
	label$1177:;
	{
		int64 I$2;
		I$2 = 1ll;
		label$1182:;
		{
			*(int64*)(((int64)(int64*)G_FILEHANDLES$ + (I$2 << (3ll & 63ll))) + -8ll) = 0ll;
			*(int64*)(((int64)(int64*)G_FILEMODES$ + (I$2 << (3ll & 63ll))) + -8ll) = 0ll;
		}
		label$1180:;
		I$2 = I$2 + 1ll;
		label$1179:;
		if( I$2 <= 32ll ) goto label$1182;
		label$1181:;
	}
	label$1178:;
}

int64 FILEFREECHANNEL_( void )
{
	FBSTRING TMP$387$1;
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1183:;
	{
		int64 I$2;
		I$2 = 1ll;
		label$1188:;
		{
			if( *(int64*)(((int64)(int64*)G_FILEHANDLES$ + (I$2 << (3ll & 63ll))) + -8ll) != 0ll ) goto label$1190;
			{
				fb$result$1 = I$2;
				goto label$1184;
				label$1190:;
			}
		}
		label$1186:;
		I$2 = I$2 + 1ll;
		label$1185:;
		if( I$2 <= 32ll ) goto label$1188;
		label$1187:;
	}
	__builtin_memset( &TMP$387$1, 0, 24ll );
	fb_StrAssign( (void*)&TMP$387$1, -1ll, (void*)"Too many open files (no free channel)", 38ll, 0 );
	EVALERROR_( &TMP$387$1 );
	fb_StrDelete( (FBSTRING*)&TMP$387$1 );
	fb$result$1 = 0ll;
	goto label$1184;
	label$1184:;
	return fb$result$1;
}

boolean FILEOPEN_( FBSTRING* FILEPATH$1, FBSTRING* MODESTR$1, int64 CHAN$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1212:;
	FBSTRING CLEANPATH$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)FILEPATH$1 );
	fb_StrInit( (void*)&CLEANPATH$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&CLEANPATH$1, -1ll );
	if( vr$4 != 0ll ) goto label$1215;
	{
		FBSTRING TMP$403$2;
		__builtin_memset( &TMP$403$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$403$2, -1ll, (void*)"Empty file path in OPEN", 24ll, 0 );
		EVALERROR_( &TMP$403$2 );
		fb_StrDelete( (FBSTRING*)&TMP$403$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1213;
		label$1215:;
	}
	if( ((int64)-(CHAN$1 < 1ll) | (int64)-(CHAN$1 > 32ll)) == 0ll ) goto label$1217;
	{
		FBSTRING TMP$409$2;
		FBSTRING TMP$410$2;
		__builtin_memset( &TMP$410$2, 0, 24ll );
		FBSTRING* vr$14 = fb_LongintToStr( CHAN$1 );
		__builtin_memset( &TMP$409$2, 0, 24ll );
		FBSTRING* vr$17 = fb_StrConcat( &TMP$409$2, (void*)"Invalid file channel (#1..#32): ", 33ll, (void*)vr$14, -1ll );
		fb_StrAssign( (void*)&TMP$410$2, -1ll, (void*)vr$17, -1ll, 0 );
		EVALERROR_( &TMP$410$2 );
		fb_StrDelete( (FBSTRING*)&TMP$410$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1213;
	}
	label$1217:;
	label$1216:;
	if( *(int64*)(((int64)(int64*)G_FILEHANDLES$ + (CHAN$1 << (3ll & 63ll))) + -8ll) == 0ll ) goto label$1219;
	{
		FBSTRING TMP$412$2;
		FBSTRING TMP$413$2;
		__builtin_memset( &TMP$413$2, 0, 24ll );
		FBSTRING* vr$24 = fb_LongintToStr( CHAN$1 );
		__builtin_memset( &TMP$412$2, 0, 24ll );
		FBSTRING* vr$27 = fb_StrConcat( &TMP$412$2, (void*)"File channel already open: #", 29ll, (void*)vr$24, -1ll );
		fb_StrAssign( (void*)&TMP$413$2, -1ll, (void*)vr$27, -1ll, 0 );
		EVALERROR_( &TMP$413$2 );
		fb_StrDelete( (FBSTRING*)&TMP$413$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1213;
	}
	label$1219:;
	label$1218:;
	int64 FF$1;
	int32 vr$32 = fb_FileFree(  );
	FF$1 = (int64)vr$32;
	if( FF$1 > 0ll ) goto label$1221;
	{
		FBSTRING TMP$414$2;
		__builtin_memset( &TMP$414$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$414$2, -1ll, (void*)"Too many open files (no free channel)", 38ll, 0 );
		EVALERROR_( &TMP$414$2 );
		fb_StrDelete( (FBSTRING*)&TMP$414$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1213;
		label$1221:;
	}
	FBSTRING LOWMODE$1;
	FBSTRING* vr$39 = fb_TRIM( (FBSTRING*)MODESTR$1 );
	FBSTRING* vr$40 = fb_StrLcase2( (FBSTRING*)vr$39, 0 );
	fb_StrInit( (void*)&LOWMODE$1, -1ll, (void*)vr$40, -1ll, 0 );
	int64 MODECODE$1;
	MODECODE$1 = 0ll;
	int64 OPENERR$1;
	OPENERR$1 = -1ll;
	{
		int32 vr$43 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"input", 6ll );
		if( (int64)vr$43 == 0ll ) goto label$1224;
		label$1225:;
		int32 vr$46 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"i", 2ll );
		if( (int64)vr$46 == 0ll ) goto label$1224;
		label$1226:;
		int32 vr$49 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"r", 2ll );
		if( (int64)vr$49 != 0ll ) goto label$1223;
		label$1224:;
		{
			MODECODE$1 = 1ll;
			int32 vr$53 = fb_FileOpen( (FBSTRING*)&CLEANPATH$1, 2u, 0u, 0u, (int32)FF$1, 0 );
			OPENERR$1 = (int64)vr$53;
		}
		goto label$1222;
		label$1223:;
		int32 vr$56 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"output", 7ll );
		if( (int64)vr$56 == 0ll ) goto label$1228;
		label$1229:;
		int32 vr$59 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"o", 2ll );
		if( (int64)vr$59 == 0ll ) goto label$1228;
		label$1230:;
		int32 vr$62 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"w", 2ll );
		if( (int64)vr$62 != 0ll ) goto label$1227;
		label$1228:;
		{
			MODECODE$1 = 2ll;
			int32 vr$66 = fb_FileOpen( (FBSTRING*)&CLEANPATH$1, 3u, 0u, 0u, (int32)FF$1, 0 );
			OPENERR$1 = (int64)vr$66;
		}
		goto label$1222;
		label$1227:;
		int32 vr$69 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"append", 7ll );
		if( (int64)vr$69 == 0ll ) goto label$1232;
		label$1233:;
		int32 vr$72 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"a", 2ll );
		if( (int64)vr$72 != 0ll ) goto label$1231;
		label$1232:;
		{
			MODECODE$1 = 3ll;
			int32 vr$76 = fb_FileOpen( (FBSTRING*)&CLEANPATH$1, 4u, 0u, 0u, (int32)FF$1, 0 );
			OPENERR$1 = (int64)vr$76;
		}
		goto label$1222;
		label$1231:;
		int32 vr$79 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"binary", 7ll );
		if( (int64)vr$79 == 0ll ) goto label$1235;
		label$1236:;
		int32 vr$82 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"b", 2ll );
		if( (int64)vr$82 == 0ll ) goto label$1235;
		label$1237:;
		int32 vr$85 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"rw", 3ll );
		if( (int64)vr$85 != 0ll ) goto label$1234;
		label$1235:;
		{
			MODECODE$1 = 4ll;
			int32 vr$89 = fb_FileOpen( (FBSTRING*)&CLEANPATH$1, 0u, 0u, 0u, (int32)FF$1, 0 );
			OPENERR$1 = (int64)vr$89;
		}
		goto label$1222;
		label$1234:;
		int32 vr$92 = fb_StrCompare( (void*)&LOWMODE$1, -1ll, (void*)"random", 7ll );
		if( (int64)vr$92 != 0ll ) goto label$1238;
		label$1239:;
		{
			MODECODE$1 = 5ll;
			int32 vr$96 = fb_FileOpen( (FBSTRING*)&CLEANPATH$1, 1u, 0u, 0u, (int32)FF$1, 0 );
			OPENERR$1 = (int64)vr$96;
		}
		goto label$1222;
		label$1238:;
		{
			FBSTRING TMP$426$3;
			FBSTRING TMP$427$3;
			__builtin_memset( &TMP$427$3, 0, 24ll );
			__builtin_memset( &TMP$426$3, 0, 24ll );
			FBSTRING* vr$101 = fb_StrConcat( &TMP$426$3, (void*)"Invalid file open mode: ", 25ll, (void*)MODESTR$1, -1ll );
			fb_StrAssign( (void*)&TMP$427$3, -1ll, (void*)vr$101, -1ll, 0 );
			EVALERROR_( &TMP$427$3 );
			fb_StrDelete( (FBSTRING*)&TMP$427$3 );
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&LOWMODE$1 );
			fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
			goto label$1213;
		}
		label$1240:;
		label$1222:;
	}
	if( OPENERR$1 == 0ll ) goto label$1242;
	{
		FBSTRING TMP$429$2;
		FBSTRING TMP$430$2;
		__builtin_memset( &TMP$430$2, 0, 24ll );
		__builtin_memset( &TMP$429$2, 0, 24ll );
		FBSTRING* vr$111 = fb_StrConcat( &TMP$429$2, (void*)"Cannot open file: ", 19ll, (void*)&CLEANPATH$1, -1ll );
		fb_StrAssign( (void*)&TMP$430$2, -1ll, (void*)vr$111, -1ll, 0 );
		EVALERROR_( &TMP$430$2 );
		fb_StrDelete( (FBSTRING*)&TMP$430$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&LOWMODE$1 );
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1213;
		label$1242:;
	}
	*(int64*)(((int64)(int64*)G_FILEHANDLES$ + (CHAN$1 << (3ll & 63ll))) + -8ll) = FF$1;
	*(int64*)(((int64)(int64*)G_FILEMODES$ + (CHAN$1 << (3ll & 63ll))) + -8ll) = MODECODE$1;
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&LOWMODE$1 );
	fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
	goto label$1213;
	fb_StrDelete( (FBSTRING*)&LOWMODE$1 );
	fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
	label$1213:;
	return fb$result$1;
}

void FILECLOSE_( int64 CHAN$1 )
{
	label$1243:;
	if( ((int64)-(CHAN$1 < 1ll) | (int64)-(CHAN$1 > 32ll)) == 0ll ) goto label$1246;
	{
		FBSTRING TMP$432$2;
		FBSTRING TMP$433$2;
		__builtin_memset( &TMP$433$2, 0, 24ll );
		FBSTRING* vr$4 = fb_LongintToStr( CHAN$1 );
		__builtin_memset( &TMP$432$2, 0, 24ll );
		FBSTRING* vr$7 = fb_StrConcat( &TMP$432$2, (void*)"Invalid file channel in CLOSE: #", 33ll, (void*)vr$4, -1ll );
		fb_StrAssign( (void*)&TMP$433$2, -1ll, (void*)vr$7, -1ll, 0 );
		EVALERROR_( &TMP$433$2 );
		fb_StrDelete( (FBSTRING*)&TMP$433$2 );
		goto label$1244;
	}
	label$1246:;
	label$1245:;
	if( *(int64*)(((int64)(int64*)G_FILEHANDLES$ + (CHAN$1 << (3ll & 63ll))) + -8ll) == 0ll ) goto label$1248;
	{
		fb_FileClose( (int32)*(int64*)(((int64)(int64*)G_FILEHANDLES$ + (CHAN$1 << (3ll & 63ll))) + -8ll) );
		*(int64*)(((int64)(int64*)G_FILEHANDLES$ + (CHAN$1 << (3ll & 63ll))) + -8ll) = 0ll;
		*(int64*)(((int64)(int64*)G_FILEMODES$ + (CHAN$1 << (3ll & 63ll))) + -8ll) = 0ll;
	}
	label$1248:;
	label$1247:;
	label$1244:;
}

void FILECLOSEALL_( void )
{
	label$1249:;
	{
		int64 I$2;
		I$2 = 1ll;
		label$1254:;
		{
			if( *(int64*)(((int64)(int64*)G_FILEHANDLES$ + (I$2 << (3ll & 63ll))) + -8ll) == 0ll ) goto label$1256;
			{
				fb_FileClose( (int32)*(int64*)(((int64)(int64*)G_FILEHANDLES$ + (I$2 << (3ll & 63ll))) + -8ll) );
				*(int64*)(((int64)(int64*)G_FILEHANDLES$ + (I$2 << (3ll & 63ll))) + -8ll) = 0ll;
				*(int64*)(((int64)(int64*)G_FILEMODES$ + (I$2 << (3ll & 63ll))) + -8ll) = 0ll;
			}
			label$1256:;
			label$1255:;
		}
		label$1252:;
		I$2 = I$2 + 1ll;
		label$1251:;
		if( I$2 <= 32ll ) goto label$1254;
		label$1253:;
	}
	label$1250:;
}

boolean FILEISEOF_( int64 CHAN$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1257:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)0ll, (boolean)0ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1260;
	{
		fb$result$1 = (boolean)1ll;
		goto label$1258;
		label$1260:;
	}
	int32 vr$3 = fb_FileEof( (int32)FF$1 );
	fb$result$1 = (boolean)(vr$3 != 0ll);
	goto label$1258;
	label$1258:;
	return fb$result$1;
}

int64 FILELOF_( int64 CHAN$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1261:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)0ll, (boolean)0ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1264;
	{
		fb$result$1 = 0ll;
		goto label$1262;
		label$1264:;
	}
	int64 vr$3 = fb_FileSize( (int32)FF$1 );
	fb$result$1 = vr$3;
	goto label$1262;
	label$1262:;
	return fb$result$1;
}

int64 FILETELL_( int64 CHAN$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1265:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)0ll, (boolean)0ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1268;
	{
		fb$result$1 = 0ll;
		goto label$1266;
		label$1268:;
	}
	int64 vr$3 = fb_FileTell( (int32)FF$1 );
	fb$result$1 = vr$3;
	goto label$1266;
	label$1266:;
	return fb$result$1;
}

boolean FILESEEK_( int64 CHAN$1, int64 NEWPOS$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1269:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)0ll, (boolean)0ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1272;
	{
		fb$result$1 = (boolean)0ll;
		goto label$1270;
		label$1272:;
	}
	if( NEWPOS$1 >= 1ll ) goto label$1274;
	{
		FBSTRING TMP$435$2;
		FBSTRING TMP$436$2;
		__builtin_memset( &TMP$436$2, 0, 24ll );
		FBSTRING* vr$3 = fb_LongintToStr( NEWPOS$1 );
		__builtin_memset( &TMP$435$2, 0, 24ll );
		FBSTRING* vr$6 = fb_StrConcat( &TMP$435$2, (void*)"Illegal file position in SEEK (must be >= 1): ", 47ll, (void*)vr$3, -1ll );
		fb_StrAssign( (void*)&TMP$436$2, -1ll, (void*)vr$6, -1ll, 0 );
		EVALERROR_( &TMP$436$2 );
		fb_StrDelete( (FBSTRING*)&TMP$436$2 );
		fb$result$1 = (boolean)0ll;
		goto label$1270;
	}
	label$1274:;
	label$1273:;
	fb_FileSeekLarge( (int32)FF$1, NEWPOS$1 );
	fb$result$1 = (boolean)1ll;
	goto label$1270;
	label$1270:;
	return fb$result$1;
}

boolean FILEPUTNUM_( int64 CHAN$1, int64 POSVAL$1, double NUMVAL$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1275:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)0ll, (boolean)1ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1278;
	{
		fb$result$1 = (boolean)0ll;
		goto label$1276;
		label$1278:;
	}
	if( POSVAL$1 >= 0ll ) goto label$1280;
	{
		FBSTRING TMP$438$2;
		FBSTRING TMP$439$2;
		__builtin_memset( &TMP$439$2, 0, 24ll );
		FBSTRING* vr$3 = fb_LongintToStr( POSVAL$1 );
		__builtin_memset( &TMP$438$2, 0, 24ll );
		FBSTRING* vr$6 = fb_StrConcat( &TMP$438$2, (void*)"Illegal file position in PUT (must be >= 0): ", 46ll, (void*)vr$3, -1ll );
		fb_StrAssign( (void*)&TMP$439$2, -1ll, (void*)vr$6, -1ll, 0 );
		EVALERROR_( &TMP$439$2 );
		fb_StrDelete( (FBSTRING*)&TMP$439$2 );
		fb$result$1 = (boolean)0ll;
		goto label$1276;
	}
	label$1280:;
	label$1279:;
	if( POSVAL$1 <= 0ll ) goto label$1282;
	{
		fb_FilePutLarge( (int32)FF$1, POSVAL$1, (void*)&NUMVAL$1, 8ull );
	}
	goto label$1281;
	label$1282:;
	{
		fb_FilePutLarge( (int32)FF$1, 0ll, (void*)&NUMVAL$1, 8ull );
	}
	label$1281:;
	fb$result$1 = (boolean)1ll;
	goto label$1276;
	label$1276:;
	return fb$result$1;
}

boolean FILEGETNUM_( int64 CHAN$1, int64 POSVAL$1, double* OUTVAL$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1283:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)1ll, (boolean)0ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1286;
	{
		fb$result$1 = (boolean)0ll;
		goto label$1284;
		label$1286:;
	}
	*OUTVAL$1 = 0x0p+0;
	if( POSVAL$1 <= 0ll ) goto label$1288;
	{
		fb_FileGetLarge( (int32)FF$1, POSVAL$1, (void*)OUTVAL$1, 8ull );
	}
	goto label$1287;
	label$1288:;
	{
		fb_FileGetLarge( (int32)FF$1, 0ll, (void*)OUTVAL$1, 8ull );
	}
	label$1287:;
	fb$result$1 = (boolean)1ll;
	goto label$1284;
	label$1284:;
	return fb$result$1;
}

boolean FILEPUTSTR_( int64 CHAN$1, int64 POSVAL$1, FBSTRING* SVAL$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1289:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)0ll, (boolean)1ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1292;
	{
		fb$result$1 = (boolean)0ll;
		goto label$1290;
		label$1292:;
	}
	if( POSVAL$1 >= 0ll ) goto label$1294;
	{
		FBSTRING TMP$440$2;
		FBSTRING TMP$441$2;
		__builtin_memset( &TMP$441$2, 0, 24ll );
		FBSTRING* vr$3 = fb_LongintToStr( POSVAL$1 );
		__builtin_memset( &TMP$440$2, 0, 24ll );
		FBSTRING* vr$6 = fb_StrConcat( &TMP$440$2, (void*)"Illegal file position in PUT (must be >= 0): ", 46ll, (void*)vr$3, -1ll );
		fb_StrAssign( (void*)&TMP$441$2, -1ll, (void*)vr$6, -1ll, 0 );
		EVALERROR_( &TMP$441$2 );
		fb_StrDelete( (FBSTRING*)&TMP$441$2 );
		fb$result$1 = (boolean)0ll;
		goto label$1290;
	}
	label$1294:;
	label$1293:;
	int64 vr$10 = fb_StrLen( (void*)SVAL$1, -1ll );
	if( vr$10 != 0ll ) goto label$1296;
	{
		fb$result$1 = (boolean)1ll;
		goto label$1290;
		label$1296:;
	}
	if( POSVAL$1 <= 0ll ) goto label$1298;
	{
		fb_FilePutStrLarge( (int32)FF$1, POSVAL$1, (void*)SVAL$1, -1ll );
	}
	goto label$1297;
	label$1298:;
	{
		fb_FilePutStrLarge( (int32)FF$1, 0ll, (void*)SVAL$1, -1ll );
	}
	label$1297:;
	fb$result$1 = (boolean)1ll;
	goto label$1290;
	label$1290:;
	return fb$result$1;
}

boolean FILEGETSTR_( int64 CHAN$1, int64 POSVAL$1, FBSTRING* BUFSTR$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1299:;
	int64 FF$1;
	int64 vr$1 = FILEGETHANDLE_( CHAN$1, (boolean)1ll, (boolean)0ll );
	FF$1 = vr$1;
	if( FF$1 != 0ll ) goto label$1302;
	{
		fb$result$1 = (boolean)0ll;
		goto label$1300;
		label$1302:;
	}
	int64 vr$2 = fb_StrLen( (void*)BUFSTR$1, -1ll );
	if( vr$2 != 0ll ) goto label$1304;
	{
		fb$result$1 = (boolean)1ll;
		goto label$1300;
		label$1304:;
	}
	if( POSVAL$1 <= 0ll ) goto label$1306;
	{
		fb_FileGetStrLarge( (int32)FF$1, POSVAL$1, (void*)BUFSTR$1, -1ll );
	}
	goto label$1305;
	label$1306:;
	{
		fb_FileGetStrLarge( (int32)FF$1, 0ll, (void*)BUFSTR$1, -1ll );
	}
	label$1305:;
	fb$result$1 = (boolean)1ll;
	goto label$1300;
	label$1300:;
	return fb$result$1;
}

boolean FILEEXISTS_( FBSTRING* FILEPATH$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1307:;
	FBSTRING CLEANPATH$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)FILEPATH$1 );
	fb_StrInit( (void*)&CLEANPATH$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&CLEANPATH$1, -1ll );
	if( vr$4 != 0ll ) goto label$1310;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1308;
		label$1310:;
	}
	int64 FF$1;
	int32 vr$6 = fb_FileFree(  );
	FF$1 = (int64)vr$6;
	if( FF$1 > 0ll ) goto label$1312;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1308;
		label$1312:;
	}
	int32 vr$11 = fb_FileOpen( (FBSTRING*)&CLEANPATH$1, 0u, 1u, 0u, (int32)FF$1, 0 );
	if( (int64)vr$11 != 0ll ) goto label$1314;
	{
		fb_FileClose( (int32)FF$1 );
		fb$result$1 = (boolean)1ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1308;
	}
	label$1314:;
	label$1313:;
	fb$result$1 = (boolean)0ll;
	fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
	goto label$1308;
	fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
	label$1308:;
	return fb$result$1;
}

boolean FILEKILL_( FBSTRING* FILEPATH$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1315:;
	FBSTRING CLEANPATH$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)FILEPATH$1 );
	fb_StrInit( (void*)&CLEANPATH$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&CLEANPATH$1, -1ll );
	if( vr$4 != 0ll ) goto label$1318;
	{
		FBSTRING TMP$443$2;
		__builtin_memset( &TMP$443$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$443$2, -1ll, (void*)"Empty file path in KILL", 24ll, 0 );
		EVALERROR_( &TMP$443$2 );
		fb_StrDelete( (FBSTRING*)&TMP$443$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1316;
		label$1318:;
	}
	int32 vr$11 = fb_FileKill( (FBSTRING*)&CLEANPATH$1 );
	if( (int64)vr$11 == 0ll ) goto label$1320;
	{
		FBSTRING TMP$445$2;
		FBSTRING TMP$446$2;
		__builtin_memset( &TMP$446$2, 0, 24ll );
		__builtin_memset( &TMP$445$2, 0, 24ll );
		FBSTRING* vr$17 = fb_StrConcat( &TMP$445$2, (void*)"Cannot delete file (KILL): ", 28ll, (void*)&CLEANPATH$1, -1ll );
		fb_StrAssign( (void*)&TMP$446$2, -1ll, (void*)vr$17, -1ll, 0 );
		EVALERROR_( &TMP$446$2 );
		fb_StrDelete( (FBSTRING*)&TMP$446$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
		goto label$1316;
	}
	label$1320:;
	label$1319:;
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
	goto label$1316;
	fb_StrDelete( (FBSTRING*)&CLEANPATH$1 );
	label$1316:;
	return fb$result$1;
}

boolean FILERENAME_( FBSTRING* OLDPATH$1, FBSTRING* NEWPATH$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1321:;
	FBSTRING SRC$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)OLDPATH$1 );
	fb_StrInit( (void*)&SRC$1, -1ll, (void*)vr$1, -1ll, 0 );
	FBSTRING DST$1;
	FBSTRING* vr$3 = fb_TRIM( (FBSTRING*)NEWPATH$1 );
	fb_StrInit( (void*)&DST$1, -1ll, (void*)vr$3, -1ll, 0 );
	int64 vr$6 = fb_StrLen( (void*)&SRC$1, -1ll );
	int64 vr$9 = fb_StrLen( (void*)&DST$1, -1ll );
	if( ((int64)-(vr$6 == 0ll) | (int64)-(vr$9 == 0ll)) == 0ll ) goto label$1324;
	{
		FBSTRING TMP$448$2;
		__builtin_memset( &TMP$448$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$448$2, -1ll, (void*)"Empty file path in NAME", 24ll, 0 );
		EVALERROR_( &TMP$448$2 );
		fb_StrDelete( (FBSTRING*)&TMP$448$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&DST$1 );
		fb_StrDelete( (FBSTRING*)&SRC$1 );
		goto label$1322;
		label$1324:;
	}
	int32 vr$18 = rename( (char*)*(char**)&SRC$1, (char*)*(char**)&DST$1 );
	if( (int64)vr$18 == 0ll ) goto label$1326;
	{
		FBSTRING TMP$451$2;
		FBSTRING TMP$452$2;
		FBSTRING TMP$453$2;
		FBSTRING TMP$454$2;
		__builtin_memset( &TMP$454$2, 0, 24ll );
		__builtin_memset( &TMP$451$2, 0, 24ll );
		FBSTRING* vr$25 = fb_StrConcat( &TMP$451$2, (void*)"Cannot rename file (NAME): ", 28ll, (void*)&SRC$1, -1ll );
		__builtin_memset( &TMP$452$2, 0, 24ll );
		FBSTRING* vr$28 = fb_StrConcat( &TMP$452$2, (void*)vr$25, -1ll, (void*)" -> ", 5ll );
		__builtin_memset( &TMP$453$2, 0, 24ll );
		FBSTRING* vr$31 = fb_StrConcat( &TMP$453$2, (void*)vr$28, -1ll, (void*)&DST$1, -1ll );
		fb_StrAssign( (void*)&TMP$454$2, -1ll, (void*)vr$31, -1ll, 0 );
		EVALERROR_( &TMP$454$2 );
		fb_StrDelete( (FBSTRING*)&TMP$454$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&DST$1 );
		fb_StrDelete( (FBSTRING*)&SRC$1 );
		goto label$1322;
	}
	label$1326:;
	label$1325:;
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&DST$1 );
	fb_StrDelete( (FBSTRING*)&SRC$1 );
	goto label$1322;
	fb_StrDelete( (FBSTRING*)&DST$1 );
	fb_StrDelete( (FBSTRING*)&SRC$1 );
	label$1322:;
	return fb$result$1;
}

int64 SYSSHELLEXEC_( FBSTRING* RAWCMD$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1327:;
	FBSTRING CMD$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)RAWCMD$1 );
	fb_StrInit( (void*)&CMD$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&CMD$1, -1ll );
	if( vr$4 != 0ll ) goto label$1330;
	{
		fb$result$1 = 0ll;
		fb_StrDelete( (FBSTRING*)&CMD$1 );
		goto label$1328;
		label$1330:;
	}
	int32 vr$7 = fb_Shell( (FBSTRING*)&CMD$1 );
	fb$result$1 = (int64)vr$7;
	fb_StrDelete( (FBSTRING*)&CMD$1 );
	goto label$1328;
	fb_StrDelete( (FBSTRING*)&CMD$1 );
	label$1328:;
	return fb$result$1;
}

FBSTRING* SYSEXECCAPTURE_( FBSTRING* RAWCMD$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1331:;
	FBSTRING CMD$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)RAWCMD$1 );
	fb_StrInit( (void*)&CMD$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&CMD$1, -1ll );
	if( vr$4 != 0ll ) goto label$1334;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		fb_StrDelete( (FBSTRING*)&CMD$1 );
		goto label$1332;
		label$1334:;
	}
	int64 FNUM$1;
	int32 vr$7 = fb_FileFree(  );
	FNUM$1 = (int64)vr$7;
	FBSTRING OUTSTR$1;
	fb_StrInit( (void*)&OUTSTR$1, -1ll, (void*)"", 1ll, 0 );
	FBSTRING LINEA$1;
	fb_StrInit( (void*)&LINEA$1, -1ll, (void*)"", 1ll, 0 );
	int32 vr$13 = fb_FileOpenPipe( (FBSTRING*)&CMD$1, 2u, 0u, 0u, (int32)FNUM$1, 0, (char*)0ull );
	if( (int64)vr$13 != 0ll ) goto label$1336;
	{
		label$1337:;
		int32 vr$16 = fb_FileEof( (int32)FNUM$1 );
		if( ~(int64)vr$16 == 0ll ) goto label$1338;
		{
			fb_FileLineInput( (int32)FNUM$1, (void*)&LINEA$1, -1ll, 0 );
			int64 vr$22 = fb_StrLen( (void*)&OUTSTR$1, -1ll );
			if( vr$22 <= 0ll ) goto label$1340;
			{
				fb_StrConcatAssign( (void*)&OUTSTR$1, -1ll, (void*)"\x0A", 2ll, 0 );
				label$1340:;
			}
			fb_StrConcatAssign( (void*)&OUTSTR$1, -1ll, (void*)&LINEA$1, -1ll, 0 );
		}
		goto label$1337;
		label$1338:;
		fb_FileClose( (int32)FNUM$1 );
	}
	label$1336:;
	label$1335:;
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&OUTSTR$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&LINEA$1 );
	fb_StrDelete( (FBSTRING*)&OUTSTR$1 );
	fb_StrDelete( (FBSTRING*)&CMD$1 );
	goto label$1332;
	fb_StrDelete( (FBSTRING*)&LINEA$1 );
	fb_StrDelete( (FBSTRING*)&OUTSTR$1 );
	fb_StrDelete( (FBSTRING*)&CMD$1 );
	label$1332:;
	FBSTRING* vr$36 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$36;
}

FBSTRING* SYSENVIRONGET_( FBSTRING* VARNAME$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1341:;
	FBSTRING K$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)VARNAME$1 );
	fb_StrInit( (void*)&K$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&K$1, -1ll );
	if( vr$4 != 0ll ) goto label$1344;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		fb_StrDelete( (FBSTRING*)&K$1 );
		goto label$1342;
		label$1344:;
	}
	FBSTRING* vr$8 = fb_GetEnviron( (FBSTRING*)&K$1 );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$8, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&K$1 );
	goto label$1342;
	fb_StrDelete( (FBSTRING*)&K$1 );
	label$1342:;
	FBSTRING* vr$13 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$13;
}

void SYSENVIRONSET_( FBSTRING* EXPRSTR$1 )
{
	label$1345:;
	FBSTRING S$1;
	FBSTRING* vr$0 = fb_TRIM( (FBSTRING*)EXPRSTR$1 );
	fb_StrInit( (void*)&S$1, -1ll, (void*)vr$0, -1ll, 0 );
	int64 vr$3 = fb_StrLen( (void*)&S$1, -1ll );
	if( vr$3 != 0ll ) goto label$1348;
	{
		fb_StrDelete( (FBSTRING*)&S$1 );
		goto label$1346;
		label$1348:;
	}
	fb_SetEnviron( (FBSTRING*)&S$1 );
	fb_StrDelete( (FBSTRING*)&S$1 );
	label$1346:;
}

FBSTRING* STRLEFT_( FBSTRING* S$1, int64 N$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1349:;
	int64 vr$2 = fb_StrLen( (void*)S$1, -1ll );
	if( ((int64)-(N$1 <= 0ll) | (int64)-(vr$2 == 0ll)) == 0ll ) goto label$1352;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1350;
		label$1352:;
	}
	int64 vr$6 = fb_StrLen( (void*)S$1, -1ll );
	if( N$1 < vr$6 ) goto label$1354;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)S$1, -1ll, 0 );
		goto label$1350;
		label$1354:;
	}
	FBSTRING* vr$8 = fb_LEFT( (FBSTRING*)S$1, N$1 );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$8, -1ll, 0 );
	goto label$1350;
	label$1350:;
	FBSTRING* vr$11 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$11;
}

FBSTRING* STRRIGHT_( FBSTRING* S$1, int64 N$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1355:;
	int64 vr$2 = fb_StrLen( (void*)S$1, -1ll );
	if( ((int64)-(N$1 <= 0ll) | (int64)-(vr$2 == 0ll)) == 0ll ) goto label$1358;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1356;
		label$1358:;
	}
	int64 vr$6 = fb_StrLen( (void*)S$1, -1ll );
	if( N$1 < vr$6 ) goto label$1360;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)S$1, -1ll, 0 );
		goto label$1356;
		label$1360:;
	}
	FBSTRING* vr$8 = fb_RIGHT( (FBSTRING*)S$1, N$1 );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$8, -1ll, 0 );
	goto label$1356;
	label$1356:;
	FBSTRING* vr$11 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$11;
}

FBSTRING* STRMID_( FBSTRING* S$1, int64 STARTPOS$1, int64 LENGTHVAL$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1361:;
	int64 SLEN$1;
	int64 vr$1 = fb_StrLen( (void*)S$1, -1ll );
	SLEN$1 = vr$1;
	if( (((int64)-(SLEN$1 == 0ll) | (int64)-(STARTPOS$1 < 1ll)) | (int64)-(STARTPOS$1 > SLEN$1)) == 0ll ) goto label$1364;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1362;
		label$1364:;
	}
	if( LENGTHVAL$1 >= 0ll ) goto label$1366;
	{
		FBSTRING* vr$8 = fb_StrMid( (FBSTRING*)S$1, STARTPOS$1, -1ll );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$8, -1ll, 0 );
		goto label$1362;
		label$1366:;
	}
	if( LENGTHVAL$1 != 0ll ) goto label$1368;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1362;
		label$1368:;
	}
	FBSTRING* vr$11 = fb_StrMid( (FBSTRING*)S$1, STARTPOS$1, LENGTHVAL$1 );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$11, -1ll, 0 );
	goto label$1362;
	label$1362:;
	FBSTRING* vr$14 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$14;
}

FBSTRING* STRSLICE_( FBSTRING* S$1, int64 STARTIDX$1, int64 ENDIDX$1, boolean HASEND$1 )
{
	int64 TMP$455$1;
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1369:;
	int64 SLEN$1;
	int64 vr$1 = fb_StrLen( (void*)S$1, -1ll );
	SLEN$1 = vr$1;
	if( SLEN$1 != 0ll ) goto label$1372;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1370;
		label$1372:;
	}
	int64 ST$1;
	ST$1 = STARTIDX$1;
	if( ST$1 >= 0ll ) goto label$1374;
	{
		ST$1 = SLEN$1 + ST$1;
		label$1374:;
	}
	if( ST$1 >= 0ll ) goto label$1376;
	{
		ST$1 = 0ll;
		label$1376:;
	}
	if( ST$1 < SLEN$1 ) goto label$1378;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1370;
		label$1378:;
	}
	int64 EN$1;
	if( HASEND$1 == (boolean)0ll ) goto label$1379;
	TMP$455$1 = ENDIDX$1;
	goto label$1384;
	label$1379:;
	TMP$455$1 = SLEN$1;
	label$1384:;
	EN$1 = TMP$455$1;
	if( EN$1 > ST$1 ) goto label$1381;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1370;
		label$1381:;
	}
	if( EN$1 <= SLEN$1 ) goto label$1383;
	{
		EN$1 = SLEN$1;
		label$1383:;
	}
	FBSTRING* vr$8 = fb_StrMid( (FBSTRING*)S$1, ST$1 + 1ll, EN$1 - ST$1 );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$8, -1ll, 0 );
	goto label$1370;
	label$1370:;
	FBSTRING* vr$11 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$11;
}

int64 STRRINSTR_( FBSTRING* S$1, FBSTRING* SUBSTR$1, int64 STARTPOS$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1385:;
	int64 SLEN$1;
	int64 vr$1 = fb_StrLen( (void*)S$1, -1ll );
	SLEN$1 = vr$1;
	int64 SUBLEN$1;
	int64 vr$2 = fb_StrLen( (void*)SUBSTR$1, -1ll );
	SUBLEN$1 = vr$2;
	if( (((int64)-(SLEN$1 == 0ll) | (int64)-(SUBLEN$1 == 0ll)) | (int64)-(SUBLEN$1 > SLEN$1)) == 0ll ) goto label$1388;
	{
		fb$result$1 = 0ll;
		goto label$1386;
		label$1388:;
	}
	int64 MAXSTART$1;
	MAXSTART$1 = (SLEN$1 - SUBLEN$1) + 1ll;
	if( ((int64)-(STARTPOS$1 > 0ll) & (int64)-(STARTPOS$1 < MAXSTART$1)) == 0ll ) goto label$1390;
	{
		MAXSTART$1 = STARTPOS$1;
		label$1390:;
	}
	{
		int64 I$2;
		I$2 = MAXSTART$1;
		goto label$1391;
		label$1394:;
		{
			FBSTRING* vr$13 = fb_StrMid( (FBSTRING*)S$1, I$2, SUBLEN$1 );
			int32 vr$14 = fb_StrCompare( (void*)vr$13, -1ll, (void*)SUBSTR$1, -1ll );
			if( (int64)vr$14 != 0ll ) goto label$1396;
			{
				fb$result$1 = I$2;
				goto label$1386;
				label$1396:;
			}
		}
		label$1392:;
		I$2 = I$2 + -1ll;
		label$1391:;
		if( I$2 >= 1ll ) goto label$1394;
		label$1393:;
	}
	fb$result$1 = 0ll;
	goto label$1386;
	label$1386:;
	return fb$result$1;
}

FBSTRING* STRREPLACE_( FBSTRING* S$1, FBSTRING* OLDSUB$1, FBSTRING* NEWSUB$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1397:;
	int64 OLDLEN$1;
	int64 vr$1 = fb_StrLen( (void*)OLDSUB$1, -1ll );
	OLDLEN$1 = vr$1;
	int64 vr$3 = fb_StrLen( (void*)S$1, -1ll );
	if( ((int64)-(OLDLEN$1 == 0ll) | (int64)-(vr$3 == 0ll)) == 0ll ) goto label$1400;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)S$1, -1ll, 0 );
		goto label$1398;
		label$1400:;
	}
	FBSTRING RES$1;
	fb_StrInit( (void*)&RES$1, -1ll, (void*)"", 1ll, 0 );
	int64 POSIC$1;
	POSIC$1 = 1ll;
	int64 FOUND$1;
	int64 vr$8 = fb_StrInstr( POSIC$1, (FBSTRING*)S$1, (FBSTRING*)OLDSUB$1 );
	FOUND$1 = vr$8;
	label$1401:;
	if( FOUND$1 <= 0ll ) goto label$1402;
	{
		FBSTRING TMP$456$2;
		FBSTRING TMP$457$2;
		FBSTRING* vr$10 = fb_StrMid( (FBSTRING*)S$1, POSIC$1, FOUND$1 - POSIC$1 );
		__builtin_memset( &TMP$456$2, 0, 24ll );
		FBSTRING* vr$13 = fb_StrConcat( &TMP$456$2, (void*)vr$10, -1ll, (void*)NEWSUB$1, -1ll );
		__builtin_memset( &TMP$457$2, 0, 24ll );
		FBSTRING* vr$17 = fb_StrConcat( &TMP$457$2, (void*)&RES$1, -1ll, (void*)vr$13, -1ll );
		fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$17, -1ll, 0 );
		POSIC$1 = FOUND$1 + OLDLEN$1;
		int64 vr$20 = fb_StrInstr( POSIC$1, (FBSTRING*)S$1, (FBSTRING*)OLDSUB$1 );
		FOUND$1 = vr$20;
	}
	goto label$1401;
	label$1402:;
	int64 vr$21 = fb_StrLen( (void*)S$1, -1ll );
	if( POSIC$1 > vr$21 ) goto label$1404;
	{
		FBSTRING TMP$458$2;
		FBSTRING* vr$22 = fb_StrMid( (FBSTRING*)S$1, POSIC$1, -1ll );
		__builtin_memset( &TMP$458$2, 0, 24ll );
		FBSTRING* vr$26 = fb_StrConcat( &TMP$458$2, (void*)&RES$1, -1ll, (void*)vr$22, -1ll );
		fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$26, -1ll, 0 );
		label$1404:;
	}
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&RES$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&RES$1 );
	goto label$1398;
	fb_StrDelete( (FBSTRING*)&RES$1 );
	label$1398:;
	FBSTRING* vr$33 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$33;
}

FBSTRING* STRREPEAT_( int64 COUNT$1, FBSTRING* PATTERN$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1405:;
	int64 vr$2 = fb_StrLen( (void*)PATTERN$1, -1ll );
	if( ((int64)-(COUNT$1 <= 0ll) | (int64)-(vr$2 == 0ll)) == 0ll ) goto label$1408;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1406;
		label$1408:;
	}
	FBSTRING RES$1;
	fb_StrInit( (void*)&RES$1, -1ll, (void*)"", 1ll, 0 );
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$459$2;
		TMP$459$2 = COUNT$1;
		goto label$1409;
		label$1412:;
		{
			FBSTRING TMP$460$3;
			__builtin_memset( &TMP$460$3, 0, 24ll );
			FBSTRING* vr$10 = fb_StrConcat( &TMP$460$3, (void*)&RES$1, -1ll, (void*)PATTERN$1, -1ll );
			fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$10, -1ll, 0 );
		}
		label$1410:;
		I$2 = I$2 + 1ll;
		label$1409:;
		if( I$2 <= TMP$459$2 ) goto label$1412;
		label$1411:;
	}
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&RES$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&RES$1 );
	goto label$1406;
	fb_StrDelete( (FBSTRING*)&RES$1 );
	label$1406:;
	FBSTRING* vr$18 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$18;
}

FBSTRING* STRWORD_( FBSTRING* S$1, int64 WORDIDX$1, FBSTRING* SEP$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1413:;
	int64 vr$2 = fb_StrLen( (void*)S$1, -1ll );
	if( ((int64)-(WORDIDX$1 < 1ll) | (int64)-(vr$2 == 0ll)) == 0ll ) goto label$1416;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1414;
		label$1416:;
	}
	int64 vr$6 = fb_StrLen( (void*)SEP$1, -1ll );
	if( vr$6 != 0ll ) goto label$1418;
	{
		fb_StrAssign( (void*)SEP$1, -1ll, (void*)" ", 2ll, 0 );
		label$1418:;
	}
	int64 CURRENTIDX$1;
	CURRENTIDX$1 = 0ll;
	int64 SLEN$1;
	int64 vr$7 = fb_StrLen( (void*)S$1, -1ll );
	SLEN$1 = vr$7;
	int64 SEPLEN$1;
	int64 vr$8 = fb_StrLen( (void*)SEP$1, -1ll );
	SEPLEN$1 = vr$8;
	int32 vr$9 = fb_StrCompare( (void*)SEP$1, -1ll, (void*)" ", 2ll );
	if( (int64)vr$9 != 0ll ) goto label$1420;
	{
		int64 I$2;
		I$2 = 1ll;
		label$1421:;
		if( I$2 > SLEN$1 ) goto label$1422;
		{
			int64 TMP$461$3;
			int64 TMP$462$3;
			int64 TMP$463$3;
			label$1423:;
			if( I$2 > SLEN$1 ) goto label$1425;
			FBSTRING* vr$11 = fb_StrMid( (FBSTRING*)S$1, I$2, 1ll );
			int32 vr$12 = fb_StrCompare( (void*)vr$11, -1ll, (void*)" ", 2ll );
			FBSTRING* vr$15 = fb_StrMid( (FBSTRING*)S$1, I$2, 1ll );
			int32 vr$16 = fb_StrCompare( (void*)vr$15, -1ll, (void*)"\x09", 2ll );
			TMP$461$3 = (int64)-(((int64)-((int64)vr$12 == 0ll) | (int64)-((int64)vr$16 == 0ll)) != 0ll);
			goto label$1442;
			label$1425:;
			TMP$461$3 = 0ll;
			label$1442:;
			if( TMP$461$3 == 0ll ) goto label$1424;
			{
				I$2 = I$2 + 1ll;
			}
			goto label$1423;
			label$1424:;
			if( I$2 <= SLEN$1 ) goto label$1427;
			{
				goto label$1422;
				label$1427:;
			}
			int64 WSTART$3;
			WSTART$3 = I$2;
			label$1428:;
			if( I$2 > SLEN$1 ) goto label$1430;
			FBSTRING* vr$22 = fb_StrMid( (FBSTRING*)S$1, I$2, 1ll );
			int32 vr$23 = fb_StrCompare( (void*)vr$22, -1ll, (void*)" ", 2ll );
			TMP$462$3 = (int64)-((int64)vr$23 != 0ll);
			goto label$1443;
			label$1430:;
			TMP$462$3 = 0ll;
			label$1443:;
			if( TMP$462$3 == 0ll ) goto label$1431;
			FBSTRING* vr$26 = fb_StrMid( (FBSTRING*)S$1, I$2, 1ll );
			int32 vr$27 = fb_StrCompare( (void*)vr$26, -1ll, (void*)"\x09", 2ll );
			TMP$463$3 = (int64)-((int64)vr$27 != 0ll);
			goto label$1444;
			label$1431:;
			TMP$463$3 = 0ll;
			label$1444:;
			if( TMP$463$3 == 0ll ) goto label$1429;
			{
				I$2 = I$2 + 1ll;
			}
			goto label$1428;
			label$1429:;
			CURRENTIDX$1 = CURRENTIDX$1 + 1ll;
			if( CURRENTIDX$1 != WORDIDX$1 ) goto label$1433;
			{
				FBSTRING* vr$33 = fb_StrMid( (FBSTRING*)S$1, WSTART$3, I$2 - WSTART$3 );
				fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$33, -1ll, 0 );
				goto label$1414;
				label$1433:;
			}
		}
		goto label$1421;
		label$1422:;
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1414;
	}
	label$1420:;
	label$1419:;
	int64 POSIC$1;
	POSIC$1 = 1ll;
	label$1434:;
	{
		CURRENTIDX$1 = CURRENTIDX$1 + 1ll;
		int64 FOUND$2;
		int64 vr$37 = fb_StrInstr( POSIC$1, (FBSTRING*)S$1, (FBSTRING*)SEP$1 );
		FOUND$2 = vr$37;
		if( FOUND$2 != 0ll ) goto label$1437;
		{
			if( CURRENTIDX$1 != WORDIDX$1 ) goto label$1439;
			{
				FBSTRING* vr$38 = fb_StrMid( (FBSTRING*)S$1, POSIC$1, -1ll );
				fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$38, -1ll, 0 );
				goto label$1414;
				label$1439:;
			}
			fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
			goto label$1414;
		}
		label$1437:;
		label$1436:;
		if( CURRENTIDX$1 != WORDIDX$1 ) goto label$1441;
		{
			FBSTRING* vr$42 = fb_StrMid( (FBSTRING*)S$1, POSIC$1, FOUND$2 - POSIC$1 );
			fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$42, -1ll, 0 );
			goto label$1414;
			label$1441:;
		}
		POSIC$1 = FOUND$2 + SEPLEN$1;
	}
	goto label$1434;
	label$1435:;
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
	goto label$1414;
	label$1414:;
	FBSTRING* vr$47 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$47;
}

boolean STRSPLIT_( FBSTRING* S$1, FBSTRING* SEP$1, FBSTRING* DESTARRNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1445:;
	FBSTRING CLEANARR$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)DESTARRNAME$1 );
	fb_StrInit( (void*)&CLEANARR$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&CLEANARR$1, -1ll );
	FBSTRING* vr$7 = fb_RIGHT( (FBSTRING*)&CLEANARR$1, 1ll );
	int32 vr$8 = fb_StrCompare( (void*)vr$7, -1ll, (void*)"$", 2ll );
	if( ((int64)-(vr$4 == 0ll) | (int64)-((int64)vr$8 != 0ll)) == 0ll ) goto label$1448;
	{
		FBSTRING TMP$465$2;
		FBSTRING TMP$466$2;
		__builtin_memset( &TMP$466$2, 0, 24ll );
		__builtin_memset( &TMP$465$2, 0, 24ll );
		FBSTRING* vr$16 = fb_StrConcat( &TMP$465$2, (void*)"Expected destination string array in SPLIT: ", 45ll, (void*)&CLEANARR$1, -1ll );
		fb_StrAssign( (void*)&TMP$466$2, -1ll, (void*)vr$16, -1ll, 0 );
		EVALERROR_( &TMP$466$2 );
		fb_StrDelete( (FBSTRING*)&TMP$466$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$1446;
	}
	label$1448:;
	label$1447:;
	int64 vr$21 = fb_StrLen( (void*)S$1, -1ll );
	if( vr$21 != 0ll ) goto label$1450;
	{
		boolean vr$23 = ARRAYCREATE_( G_ARRAYS$, &CLEANARR$1, 1ll, 0ll, -1ll, 0ll, 0ll );
		fb$result$1 = vr$23;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$1446;
	}
	label$1450:;
	label$1449:;
	int64 vr$25 = fb_StrLen( (void*)SEP$1, -1ll );
	if( vr$25 != 0ll ) goto label$1452;
	{
		int64 NCHARS$2;
		int64 vr$26 = fb_StrLen( (void*)S$1, -1ll );
		NCHARS$2 = vr$26;
		boolean vr$29 = ARRAYCREATE_( G_ARRAYS$, &CLEANARR$1, 1ll, 0ll, NCHARS$2 + -1ll, 0ll, 0ll );
		if( (boolean)(vr$29 == 0ll) == (boolean)0ll ) goto label$1454;
		{
			fb$result$1 = (boolean)0ll;
			fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
			goto label$1446;
			label$1454:;
		}
		struct $10ARRAYITEMT* ARR$2;
		struct $10ARRAYITEMT* vr$33 = ARRAYFIND_( G_ARRAYS$, &CLEANARR$1 );
		ARR$2 = vr$33;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$467$3;
			TMP$467$3 = NCHARS$2 + -1ll;
			goto label$1455;
			label$1458:;
			{
				FBSTRING* vr$36 = fb_StrMid( (FBSTRING*)S$1, I$3 + 1ll, 1ll );
				fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$2 + 80ll) + (I$3 * 24ll)), -1ll, (void*)vr$36, -1ll, 0 );
			}
			label$1456:;
			I$3 = I$3 + 1ll;
			label$1455:;
			if( I$3 <= TMP$467$3 ) goto label$1458;
			label$1457:;
		}
		fb$result$1 = (boolean)1ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$1446;
	}
	label$1452:;
	label$1451:;
	int64 SEPLEN$1;
	int64 vr$42 = fb_StrLen( (void*)SEP$1, -1ll );
	SEPLEN$1 = vr$42;
	int64 COUNT$1;
	COUNT$1 = 1ll;
	int64 SCANPOS$1;
	SCANPOS$1 = 1ll;
	int64 FPOS$1;
	int64 vr$43 = fb_StrInstr( SCANPOS$1, (FBSTRING*)S$1, (FBSTRING*)SEP$1 );
	FPOS$1 = vr$43;
	label$1459:;
	if( FPOS$1 <= 0ll ) goto label$1460;
	{
		COUNT$1 = COUNT$1 + 1ll;
		SCANPOS$1 = FPOS$1 + SEPLEN$1;
		int64 vr$46 = fb_StrInstr( SCANPOS$1, (FBSTRING*)S$1, (FBSTRING*)SEP$1 );
		FPOS$1 = vr$46;
	}
	goto label$1459;
	label$1460:;
	boolean vr$49 = ARRAYCREATE_( G_ARRAYS$, &CLEANARR$1, 1ll, 0ll, COUNT$1 + -1ll, 0ll, 0ll );
	if( (boolean)(vr$49 == 0ll) == (boolean)0ll ) goto label$1462;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$1446;
		label$1462:;
	}
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$53 = ARRAYFIND_( G_ARRAYS$, &CLEANARR$1 );
	ARR$1 = vr$53;
	int64 IDX$1;
	IDX$1 = 0ll;
	SCANPOS$1 = 1ll;
	int64 vr$54 = fb_StrInstr( SCANPOS$1, (FBSTRING*)S$1, (FBSTRING*)SEP$1 );
	FPOS$1 = vr$54;
	label$1463:;
	if( FPOS$1 <= 0ll ) goto label$1464;
	{
		FBSTRING* vr$56 = fb_StrMid( (FBSTRING*)S$1, SCANPOS$1, FPOS$1 - SCANPOS$1 );
		fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (IDX$1 * 24ll)), -1ll, (void*)vr$56, -1ll, 0 );
		IDX$1 = IDX$1 + 1ll;
		SCANPOS$1 = FPOS$1 + SEPLEN$1;
		int64 vr$62 = fb_StrInstr( SCANPOS$1, (FBSTRING*)S$1, (FBSTRING*)SEP$1 );
		FPOS$1 = vr$62;
	}
	goto label$1463;
	label$1464:;
	FBSTRING* vr$63 = fb_StrMid( (FBSTRING*)S$1, SCANPOS$1, -1ll );
	fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (IDX$1 * 24ll)), -1ll, (void*)vr$63, -1ll, 0 );
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
	goto label$1446;
	fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
	label$1446:;
	return fb$result$1;
}

FBSTRING* STRJOIN_( FBSTRING* ARRNAME$1, FBSTRING* SEP$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1465:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	if( ((int64)-(ARR$1 == (struct $10ARRAYITEMT*)0ull) | (int64)-(*(int64*)((uint8*)ARR$1 + 32ll) != 1ll)) == 0ll ) goto label$1468;
	{
		FBSTRING TMP$469$2;
		FBSTRING TMP$470$2;
		__builtin_memset( &TMP$470$2, 0, 24ll );
		__builtin_memset( &TMP$469$2, 0, 24ll );
		FBSTRING* vr$9 = fb_StrConcat( &TMP$469$2, (void*)"Expected 1D array in JOIN$: ", 29ll, (void*)ARRNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$470$2, -1ll, (void*)vr$9, -1ll, 0 );
		EVALERROR_( &TMP$470$2 );
		fb_StrDelete( (FBSTRING*)&TMP$470$2 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1466;
	}
	label$1468:;
	label$1467:;
	int64 TOTAL$1;
	TOTAL$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll;
	if( TOTAL$1 > 0ll ) goto label$1470;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1466;
		label$1470:;
	}
	if( (((int64)-(*(boolean*)((uint8*)ARR$1 + 24ll)) & (int64)-(*(FBSTRING**)((uint8*)ARR$1 + 80ll) == (FBSTRING*)0ull)) | ((int64)-(boolean)(*(boolean*)((uint8*)ARR$1 + 24ll) == 0ll) & (int64)-(*(double**)((uint8*)ARR$1 + 72ll) == (double*)0ull))) == 0ll ) goto label$1472;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1466;
		label$1472:;
	}
	FBSTRING RES$1;
	fb_StrInit( (void*)&RES$1, -1ll, (void*)"", 1ll, 0 );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$471$2;
		TMP$471$2 = TOTAL$1 + -1ll;
		goto label$1473;
		label$1476:;
		{
			if( I$2 <= 0ll ) goto label$1478;
			{
				FBSTRING TMP$472$4;
				__builtin_memset( &TMP$472$4, 0, 24ll );
				FBSTRING* vr$37 = fb_StrConcat( &TMP$472$4, (void*)&RES$1, -1ll, (void*)SEP$1, -1ll );
				fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$37, -1ll, 0 );
				label$1478:;
			}
			if( *(boolean*)((uint8*)ARR$1 + 24ll) == (boolean)0ll ) goto label$1480;
			{
				FBSTRING TMP$473$4;
				__builtin_memset( &TMP$473$4, 0, 24ll );
				FBSTRING* vr$46 = fb_StrConcat( &TMP$473$4, (void*)&RES$1, -1ll, (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$2 * 24ll)), -1ll );
				fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$46, -1ll, 0 );
			}
			goto label$1479;
			label$1480:;
			{
				FBSTRING TMP$474$4;
				FBSTRING* vr$51 = fb_DoubleToStr( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll))) );
				FBSTRING* vr$52 = fb_TRIM( (FBSTRING*)vr$51 );
				__builtin_memset( &TMP$474$4, 0, 24ll );
				FBSTRING* vr$56 = fb_StrConcat( &TMP$474$4, (void*)&RES$1, -1ll, (void*)vr$52, -1ll );
				fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$56, -1ll, 0 );
			}
			label$1479:;
		}
		label$1474:;
		I$2 = I$2 + 1ll;
		label$1473:;
		if( I$2 <= TMP$471$2 ) goto label$1476;
		label$1475:;
	}
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&RES$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&RES$1 );
	goto label$1466;
	fb_StrDelete( (FBSTRING*)&RES$1 );
	label$1466:;
	FBSTRING* vr$64 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$64;
}

FBSTRING* STRTOBASE_( double NUMVAL$1, int64 BASENUM$1, int64 MINDIGITS$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1481:;
	if( ((int64)-(BASENUM$1 < 2ll) | (int64)-(BASENUM$1 > 36ll)) == 0ll ) goto label$1484;
	{
		FBSTRING TMP$476$2;
		__builtin_memset( &TMP$476$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$476$2, -1ll, (void*)"Base out of range in BASE$ (must be 2..36)", 43ll, 0 );
		EVALERROR_( &TMP$476$2 );
		fb_StrDelete( (FBSTRING*)&TMP$476$2 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$1482;
	}
	label$1484:;
	label$1483:;
	if( MINDIGITS$1 >= 0ll ) goto label$1486;
	{
		MINDIGITS$1 = 0ll;
		label$1486:;
	}
	int64 N$1;
	double vr$9 = fb_FIXDouble( NUMVAL$1 );
	N$1 = fb_D2L( vr$9 );
	boolean NEG$1;
	NEG$1 = (boolean)((int64)-(N$1 < 0ll) != 0ll);
	uint64 U$1;
	U$1 = (uint64)__builtin_llabs( N$1 );
	FBSTRING RES$1;
	fb_StrInit( (void*)&RES$1, -1ll, (void*)"", 1ll, 0 );
	if( U$1 != 0ull ) goto label$1488;
	{
		fb_StrAssign( (void*)&RES$1, -1ll, (void*)"0", 2ll, 0 );
	}
	goto label$1487;
	label$1488:;
	{
		label$1489:;
		if( U$1 <= 0ull ) goto label$1490;
		{
			FBSTRING TMP$478$3;
			int64 REMDIGIT$3;
			REMDIGIT$3 = (int64)(U$1 % (uint64)BASENUM$1);
			FBSTRING* vr$19 = fb_StrAllocTempDescZEx( (char*)"0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", 36ll );
			FBSTRING* vr$20 = fb_StrMid( (FBSTRING*)vr$19, REMDIGIT$3 + 1ll, 1ll );
			__builtin_memset( &TMP$478$3, 0, 24ll );
			FBSTRING* vr$23 = fb_StrConcat( &TMP$478$3, (void*)vr$20, -1ll, (void*)&RES$1, -1ll );
			fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$23, -1ll, 0 );
			U$1 = U$1 / (uint64)BASENUM$1;
		}
		goto label$1489;
		label$1490:;
	}
	label$1487:;
	label$1491:;
	int64 vr$27 = fb_StrLen( (void*)&RES$1, -1ll );
	if( vr$27 >= MINDIGITS$1 ) goto label$1492;
	{
		FBSTRING TMP$479$2;
		__builtin_memset( &TMP$479$2, 0, 24ll );
		FBSTRING* vr$31 = fb_StrConcat( &TMP$479$2, (void*)"0", 2ll, (void*)&RES$1, -1ll );
		fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$31, -1ll, 0 );
	}
	goto label$1491;
	label$1492:;
	if( NEG$1 == (boolean)0ll ) goto label$1494;
	{
		FBSTRING TMP$480$2;
		__builtin_memset( &TMP$480$2, 0, 24ll );
		FBSTRING* vr$36 = fb_StrConcat( &TMP$480$2, (void*)"-", 2ll, (void*)&RES$1, -1ll );
		fb_StrAssign( (void*)&RES$1, -1ll, (void*)vr$36, -1ll, 0 );
		label$1494:;
	}
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&RES$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&RES$1 );
	goto label$1482;
	fb_StrDelete( (FBSTRING*)&RES$1 );
	label$1482:;
	FBSTRING* vr$43 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$43;
}

FBSTRING* STRFORMAT_( double NUMVAL$1, FBSTRING* FMTSPEC$1 )
{
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$1507:;
	FBSTRING F$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)FMTSPEC$1 );
	fb_StrInit( (void*)&F$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&F$1, -1ll );
	if( vr$4 != 0ll ) goto label$1510;
	{
		FBSTRING* vr$5 = fb_DoubleToStr( NUMVAL$1 );
		FBSTRING* vr$6 = fb_TRIM( (FBSTRING*)vr$5 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$6, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&F$1 );
		goto label$1508;
		label$1510:;
	}
	int64 SCICOUNT$1;
	SCICOUNT$1 = 0ll;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$484$2;
		int64 vr$10 = fb_StrLen( (void*)&F$1, -1ll );
		TMP$484$2 = vr$10;
		goto label$1511;
		label$1514:;
		{
			FBSTRING* vr$12 = fb_StrMid( (FBSTRING*)&F$1, I$2, 1ll );
			int32 vr$13 = fb_StrCompare( (void*)vr$12, -1ll, (void*)"^", 2ll );
			if( (int64)vr$13 != 0ll ) goto label$1516;
			{
				SCICOUNT$1 = SCICOUNT$1 + 1ll;
				label$1516:;
			}
		}
		label$1512:;
		I$2 = I$2 + 1ll;
		label$1511:;
		if( I$2 <= TMP$484$2 ) goto label$1514;
		label$1513:;
	}
	boolean USESCI$1;
	USESCI$1 = (boolean)((int64)-(SCICOUNT$1 >= 4ll) != 0ll);
	int64 INTDIGITS$1;
	INTDIGITS$1 = 0ll;
	int64 FRACDIGITS$1;
	FRACDIGITS$1 = 0ll;
	boolean HASCOMMA$1;
	FBSTRING* vr$19 = fb_StrAllocTempDescZEx( (char*)",", 1ll );
	int64 vr$21 = fb_StrInstr( 1ll, (FBSTRING*)&F$1, (FBSTRING*)vr$19 );
	HASCOMMA$1 = (boolean)((int64)-(vr$21 > 0ll) != 0ll);
	int64 WANTSIGN$1;
	WANTSIGN$1 = 0ll;
	FBSTRING* vr$24 = fb_StrAllocTempDescZEx( (char*)"+", 1ll );
	int64 vr$26 = fb_StrInstr( 1ll, (FBSTRING*)&F$1, (FBSTRING*)vr$24 );
	if( vr$26 <= 0ll ) goto label$1518;
	{
		WANTSIGN$1 = 1ll;
		label$1518:;
	}
	FBSTRING* vr$27 = fb_StrAllocTempDescZEx( (char*)"-", 1ll );
	int64 vr$29 = fb_StrInstr( 1ll, (FBSTRING*)&F$1, (FBSTRING*)vr$27 );
	if( ((int64)-(vr$29 > 0ll) & (int64)-(WANTSIGN$1 == 0ll)) == 0ll ) goto label$1520;
	{
		WANTSIGN$1 = -1ll;
		label$1520:;
	}
	boolean AFTERDOT$1;
	AFTERDOT$1 = (boolean)0ll;
	boolean INTZEROPAD$1;
	INTZEROPAD$1 = (boolean)0ll;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$485$2;
		int64 vr$34 = fb_StrLen( (void*)&F$1, -1ll );
		TMP$485$2 = vr$34;
		goto label$1521;
		label$1524:;
		{
			int64 TMP$486$3;
			FBSTRING C$3;
			FBSTRING* vr$36 = fb_StrMid( (FBSTRING*)&F$1, I$2, 1ll );
			fb_StrInit( (void*)&C$3, -1ll, (void*)vr$36, -1ll, 0 );
			int32 vr$39 = fb_StrCompare( (void*)&C$3, -1ll, (void*)".", 2ll );
			if( (int64)vr$39 != 0ll ) goto label$1526;
			{
				AFTERDOT$1 = (boolean)1ll;
			}
			goto label$1525;
			label$1526:;
			int32 vr$42 = fb_StrCompare( (void*)&C$3, -1ll, (void*)"#", 2ll );
			if( (int64)vr$42 == 0ll ) goto label$1528;
			int32 vr$45 = fb_StrCompare( (void*)&C$3, -1ll, (void*)"0", 2ll );
			TMP$486$3 = (int64)-((int64)vr$45 == 0ll);
			goto label$1568;
			label$1528:;
			TMP$486$3 = -1ll;
			label$1568:;
			if( TMP$486$3 == 0ll ) goto label$1527;
			{
				if( AFTERDOT$1 == (boolean)0ll ) goto label$1530;
				{
					FRACDIGITS$1 = FRACDIGITS$1 + 1ll;
				}
				goto label$1529;
				label$1530:;
				{
					INTDIGITS$1 = INTDIGITS$1 + 1ll;
					int32 vr$51 = fb_StrCompare( (void*)&C$3, -1ll, (void*)"0", 2ll );
					if( (int64)vr$51 != 0ll ) goto label$1532;
					{
						INTZEROPAD$1 = (boolean)1ll;
						label$1532:;
					}
				}
				label$1529:;
			}
			label$1527:;
			label$1525:;
			fb_StrDelete( (FBSTRING*)&C$3 );
		}
		label$1522:;
		I$2 = I$2 + 1ll;
		label$1521:;
		if( I$2 <= TMP$485$2 ) goto label$1524;
		label$1523:;
	}
	if( ((int64)-(INTDIGITS$1 == 0ll) & (int64)-(FRACDIGITS$1 == 0ll)) == 0ll ) goto label$1534;
	{
		INTDIGITS$1 = 1ll;
		label$1534:;
	}
	boolean NEG$1;
	NEG$1 = (boolean)((int64)-(NUMVAL$1 < 0x0p+0) != 0ll);
	double AV$1;
	AV$1 = __builtin_fabs( NUMVAL$1 );
	FBSTRING BODY$1;
	__builtin_memset( &BODY$1, 0, 24ll );
	if( USESCI$1 == (boolean)0ll ) goto label$1536;
	{
		FBSTRING TMP$487$2;
		FBSTRING TMP$489$2;
		int64 EXPO$2;
		EXPO$2 = 0ll;
		if( AV$1 == 0x0p+0 ) goto label$1538;
		{
			label$1539:;
			if( AV$1 < 0x1.4p+3 ) goto label$1540;
			{
				AV$1 = AV$1 / 0x1.4p+3;
				EXPO$2 = EXPO$2 + 1ll;
			}
			goto label$1539;
			label$1540:;
			label$1541:;
			if( AV$1 >= 0x1.p+0 ) goto label$1542;
			{
				AV$1 = AV$1 * 0x1.4p+3;
				EXPO$2 = EXPO$2 + -1ll;
			}
			goto label$1541;
			label$1542:;
		}
		label$1538:;
		label$1537:;
		double SCALE$2;
		double vr$67 = pow( 0x1.4p+3, (double)FRACDIGITS$1 );
		SCALE$2 = vr$67;
		double MANT$2;
		MANT$2 = __builtin_floor( ((AV$1 * SCALE$2) + 0x1.p-1) ) / SCALE$2;
		if( MANT$2 < 0x1.4p+3 ) goto label$1544;
		{
			MANT$2 = MANT$2 / 0x1.4p+3;
			EXPO$2 = EXPO$2 + 1ll;
		}
		label$1544:;
		label$1543:;
		FBSTRING MANTSTR$2;
		FBSTRING* vr$74 = fb_DoubleToStr( MANT$2 );
		FBSTRING* vr$75 = fb_TRIM( (FBSTRING*)vr$74 );
		fb_StrInit( (void*)&MANTSTR$2, -1ll, (void*)vr$75, -1ll, 0 );
		int64 MDOT$2;
		FBSTRING* vr$77 = fb_StrAllocTempDescZEx( (char*)".", 1ll );
		int64 vr$79 = fb_StrInstr( 1ll, (FBSTRING*)&MANTSTR$2, (FBSTRING*)vr$77 );
		MDOT$2 = vr$79;
		if( FRACDIGITS$1 <= 0ll ) goto label$1546;
		{
			if( MDOT$2 != 0ll ) goto label$1548;
			{
				fb_StrConcatAssign( (void*)&MANTSTR$2, -1ll, (void*)".", 2ll, 0 );
				FBSTRING* vr$81 = fb_StrAllocTempDescZEx( (char*)"0", 1ll );
				FBSTRING* vr$82 = fb_StrFill2( FRACDIGITS$1, (FBSTRING*)vr$81 );
				fb_StrConcatAssign( (void*)&MANTSTR$2, -1ll, (void*)vr$82, -1ll, 0 );
			}
			goto label$1547;
			label$1548:;
			{
				int64 CURFRAC$4;
				int64 vr$85 = fb_StrLen( (void*)&MANTSTR$2, -1ll );
				CURFRAC$4 = vr$85 - MDOT$2;
				if( CURFRAC$4 >= FRACDIGITS$1 ) goto label$1550;
				{
					FBSTRING* vr$87 = fb_StrAllocTempDescZEx( (char*)"0", 1ll );
					FBSTRING* vr$89 = fb_StrFill2( FRACDIGITS$1 - CURFRAC$4, (FBSTRING*)vr$87 );
					fb_StrConcatAssign( (void*)&MANTSTR$2, -1ll, (void*)vr$89, -1ll, 0 );
				}
				goto label$1549;
				label$1550:;
				if( CURFRAC$4 <= FRACDIGITS$1 ) goto label$1551;
				{
					FBSTRING* vr$93 = fb_LEFT( (FBSTRING*)&MANTSTR$2, MDOT$2 + FRACDIGITS$1 );
					fb_StrAssign( (void*)&MANTSTR$2, -1ll, (void*)vr$93, -1ll, 0 );
				}
				label$1551:;
				label$1549:;
			}
			label$1547:;
		}
		goto label$1545;
		label$1546:;
		if( MDOT$2 <= 0ll ) goto label$1552;
		{
			FBSTRING* vr$97 = fb_LEFT( (FBSTRING*)&MANTSTR$2, MDOT$2 + -1ll );
			fb_StrAssign( (void*)&MANTSTR$2, -1ll, (void*)vr$97, -1ll, 0 );
		}
		label$1552:;
		label$1545:;
		FBSTRING EXPSIGN$2;
		if( EXPO$2 >= 0ll ) goto label$1553;
		fb_StrInit( (void*)&TMP$487$2, -1ll, (void*)"-", 2ll, 0 );
		goto label$1569;
		label$1553:;
		fb_StrInit( (void*)&TMP$487$2, -1ll, (void*)"+", 2ll, 0 );
		label$1569:;
		fb_StrInit( (void*)&EXPSIGN$2, -1ll, (void*)&TMP$487$2, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&TMP$487$2 );
		int64 EXPABS$2;
		EXPABS$2 = __builtin_llabs( EXPO$2 );
		FBSTRING EXPSTR$2;
		FBSTRING* vr$105 = fb_LongintToStr( EXPABS$2 );
		FBSTRING* vr$106 = fb_TRIM( (FBSTRING*)vr$105 );
		__builtin_memset( &TMP$489$2, 0, 24ll );
		FBSTRING* vr$109 = fb_StrConcat( &TMP$489$2, (void*)"00", 3ll, (void*)vr$106, -1ll );
		FBSTRING* vr$110 = fb_RIGHT( (FBSTRING*)vr$109, 2ll );
		fb_StrInit( (void*)&EXPSTR$2, -1ll, (void*)vr$110, -1ll, 0 );
		fb_StrAssign( (void*)&BODY$1, -1ll, (void*)&MANTSTR$2, -1ll, 0 );
		fb_StrConcatAssign( (void*)&BODY$1, -1ll, (void*)"E", 2ll, 0 );
		fb_StrConcatAssign( (void*)&BODY$1, -1ll, (void*)&EXPSIGN$2, -1ll, 0 );
		fb_StrConcatAssign( (void*)&BODY$1, -1ll, (void*)&EXPSTR$2, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&EXPSTR$2 );
		fb_StrDelete( (FBSTRING*)&EXPSIGN$2 );
		fb_StrDelete( (FBSTRING*)&MANTSTR$2 );
	}
	goto label$1535;
	label$1536:;
	{
		double SCALE$2;
		double vr$123 = pow( 0x1.4p+3, (double)FRACDIGITS$1 );
		SCALE$2 = vr$123;
		double ROUNDED$2;
		ROUNDED$2 = __builtin_floor( ((AV$1 * SCALE$2) + 0x1.p-1) ) / SCALE$2;
		double INTPART$2;
		INTPART$2 = __builtin_floor( ROUNDED$2 );
		double FRACPART$2;
		FRACPART$2 = ROUNDED$2 - INTPART$2;
		FBSTRING INTSTR$2;
		FBSTRING* vr$130 = fb_DoubleToStr( INTPART$2 );
		FBSTRING* vr$131 = fb_TRIM( (FBSTRING*)vr$130 );
		fb_StrInit( (void*)&INTSTR$2, -1ll, (void*)vr$131, -1ll, 0 );
		if( INTZEROPAD$1 == (boolean)0ll ) goto label$1555;
		{
			label$1556:;
			int64 vr$134 = fb_StrLen( (void*)&INTSTR$2, -1ll );
			if( vr$134 >= INTDIGITS$1 ) goto label$1557;
			{
				FBSTRING TMP$491$4;
				__builtin_memset( &TMP$491$4, 0, 24ll );
				FBSTRING* vr$138 = fb_StrConcat( &TMP$491$4, (void*)"0", 2ll, (void*)&INTSTR$2, -1ll );
				fb_StrAssign( (void*)&INTSTR$2, -1ll, (void*)vr$138, -1ll, 0 );
			}
			goto label$1556;
			label$1557:;
		}
		label$1555:;
		label$1554:;
		if( HASCOMMA$1 == (boolean)0ll ) goto label$1559;
		{
			FBSTRING* vr$141 = STRGROUP3_( &INTSTR$2 );
			fb_StrAssign( (void*)&INTSTR$2, -1ll, (void*)vr$141, -1ll, 0 );
			label$1559:;
		}
		if( FRACDIGITS$1 <= 0ll ) goto label$1561;
		{
			FBSTRING TMP$492$3;
			int64 FRACINT$3;
			FRACINT$3 = fb_D2L( __builtin_floor( ((FRACPART$2 * SCALE$2) + 0x1.p-1) ) );
			FBSTRING FRACSTR$3;
			FBSTRING* vr$147 = fb_LongintToStr( FRACINT$3 );
			FBSTRING* vr$148 = fb_TRIM( (FBSTRING*)vr$147 );
			FBSTRING* vr$149 = fb_StrAllocTempDescZEx( (char*)"0", 1ll );
			FBSTRING* vr$150 = fb_StrFill2( FRACDIGITS$1, (FBSTRING*)vr$149 );
			__builtin_memset( &TMP$492$3, 0, 24ll );
			FBSTRING* vr$153 = fb_StrConcat( &TMP$492$3, (void*)vr$150, -1ll, (void*)vr$148, -1ll );
			FBSTRING* vr$154 = fb_RIGHT( (FBSTRING*)vr$153, FRACDIGITS$1 );
			fb_StrInit( (void*)&FRACSTR$3, -1ll, (void*)vr$154, -1ll, 0 );
			fb_StrAssign( (void*)&BODY$1, -1ll, (void*)&INTSTR$2, -1ll, 0 );
			fb_StrConcatAssign( (void*)&BODY$1, -1ll, (void*)".", 2ll, 0 );
			fb_StrConcatAssign( (void*)&BODY$1, -1ll, (void*)&FRACSTR$3, -1ll, 0 );
			fb_StrDelete( (FBSTRING*)&FRACSTR$3 );
		}
		goto label$1560;
		label$1561:;
		{
			fb_StrAssign( (void*)&BODY$1, -1ll, (void*)&INTSTR$2, -1ll, 0 );
		}
		label$1560:;
		if( (boolean)(INTZEROPAD$1 == 0ll) == (boolean)0ll ) goto label$1563;
		{
			FBSTRING* vr$166 = STRPADLEFT_( &BODY$1, INTDIGITS$1 );
			fb_StrAssign( (void*)&BODY$1, -1ll, (void*)vr$166, -1ll, 0 );
			label$1563:;
		}
		fb_StrDelete( (FBSTRING*)&INTSTR$2 );
	}
	label$1535:;
	if( NEG$1 == (boolean)0ll ) goto label$1565;
	{
		FBSTRING TMP$493$2;
		__builtin_memset( &TMP$493$2, 0, 24ll );
		FBSTRING* vr$172 = fb_StrConcat( &TMP$493$2, (void*)"-", 2ll, (void*)&BODY$1, -1ll );
		fb_StrAssign( (void*)&BODY$1, -1ll, (void*)vr$172, -1ll, 0 );
	}
	goto label$1564;
	label$1565:;
	if( WANTSIGN$1 != 1ll ) goto label$1566;
	{
		FBSTRING TMP$494$2;
		__builtin_memset( &TMP$494$2, 0, 24ll );
		FBSTRING* vr$177 = fb_StrConcat( &TMP$494$2, (void*)"+", 2ll, (void*)&BODY$1, -1ll );
		fb_StrAssign( (void*)&BODY$1, -1ll, (void*)vr$177, -1ll, 0 );
	}
	goto label$1564;
	label$1566:;
	if( WANTSIGN$1 != -1ll ) goto label$1567;
	{
		FBSTRING TMP$495$2;
		__builtin_memset( &TMP$495$2, 0, 24ll );
		FBSTRING* vr$182 = fb_StrConcat( &TMP$495$2, (void*)" ", 2ll, (void*)&BODY$1, -1ll );
		fb_StrAssign( (void*)&BODY$1, -1ll, (void*)vr$182, -1ll, 0 );
	}
	label$1567:;
	label$1564:;
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&BODY$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&BODY$1 );
	fb_StrDelete( (FBSTRING*)&F$1 );
	goto label$1508;
	fb_StrDelete( (FBSTRING*)&BODY$1 );
	fb_StrDelete( (FBSTRING*)&F$1 );
	label$1508:;
	FBSTRING* vr$191 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$191;
}

double MATHABS_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1570:;
	fb$result$1 = __builtin_fabs( X$1 );
	goto label$1571;
	label$1571:;
	return fb$result$1;
}

double MATHSGN_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1572:;
	int32 vr$1 = fb_SGNDouble( X$1 );
	fb$result$1 = (double)vr$1;
	goto label$1573;
	label$1573:;
	return fb$result$1;
}

double MATHSQRT_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1574:;
	boolean vr$1 = MATHISFINITE_( X$1 );
	if( (boolean)(vr$1 == 0ll) == (boolean)0ll ) goto label$1577;
	{
		int64 TMP$496$2;
		boolean vr$3 = MATHISINF_( X$1 );
		if( (int64)-vr$3 == 0ll ) goto label$1578;
		TMP$496$2 = (int64)-(X$1 > 0x0p+0);
		goto label$1583;
		label$1578:;
		TMP$496$2 = 0ll;
		label$1583:;
		if( TMP$496$2 == 0ll ) goto label$1580;
		{
			fb$result$1 = X$1;
			goto label$1575;
			label$1580:;
		}
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$1575;
	}
	label$1577:;
	label$1576:;
	if( X$1 >= 0x0p+0 ) goto label$1582;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		goto label$1575;
	}
	label$1582:;
	label$1581:;
	fb$result$1 = __builtin_sqrt( X$1 );
	goto label$1575;
	label$1575:;
	return fb$result$1;
}

double MATHFLOOR_( double X$1 )
{
	boolean TMP$497$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1584:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 != (boolean)0ll ) goto label$1586;
	boolean vr$2 = MATHISINF_( X$1 );
	TMP$497$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1589;
	label$1586:;
	TMP$497$1 = (boolean)1ll;
	label$1589:;
	if( TMP$497$1 == (boolean)0ll ) goto label$1588;
	{
		fb$result$1 = X$1;
		goto label$1585;
		label$1588:;
	}
	fb$result$1 = __builtin_floor( X$1 );
	goto label$1585;
	label$1585:;
	return fb$result$1;
}

double MATHCEIL_( double X$1 )
{
	boolean TMP$498$1;
	double TMP$499$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1590:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 != (boolean)0ll ) goto label$1592;
	boolean vr$2 = MATHISINF_( X$1 );
	TMP$498$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1596;
	label$1592:;
	TMP$498$1 = (boolean)1ll;
	label$1596:;
	if( TMP$498$1 == (boolean)0ll ) goto label$1594;
	{
		fb$result$1 = X$1;
		goto label$1591;
		label$1594:;
	}
	double F$1;
	F$1 = __builtin_floor( X$1 );
	if( F$1 >= X$1 ) goto label$1595;
	TMP$499$1 = F$1 + 0x1.p+0;
	goto label$1597;
	label$1595:;
	TMP$499$1 = F$1;
	label$1597:;
	fb$result$1 = TMP$499$1;
	goto label$1591;
	label$1591:;
	return fb$result$1;
}

double MATHFIX_( double X$1 )
{
	boolean TMP$500$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1598:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 != (boolean)0ll ) goto label$1600;
	boolean vr$2 = MATHISINF_( X$1 );
	TMP$500$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1603;
	label$1600:;
	TMP$500$1 = (boolean)1ll;
	label$1603:;
	if( TMP$500$1 == (boolean)0ll ) goto label$1602;
	{
		fb$result$1 = X$1;
		goto label$1599;
		label$1602:;
	}
	double vr$4 = fb_FIXDouble( X$1 );
	fb$result$1 = vr$4;
	goto label$1599;
	label$1599:;
	return fb$result$1;
}

double MATHFRAC_( double X$1 )
{
	boolean TMP$501$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1604:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 != (boolean)0ll ) goto label$1606;
	boolean vr$2 = MATHISINF_( X$1 );
	TMP$501$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1609;
	label$1606:;
	TMP$501$1 = (boolean)1ll;
	label$1609:;
	if( TMP$501$1 == (boolean)0ll ) goto label$1608;
	{
		fb$result$1 = X$1;
		goto label$1605;
		label$1608:;
	}
	double vr$4 = fb_FIXDouble( X$1 );
	fb$result$1 = X$1 - vr$4;
	goto label$1605;
	label$1605:;
	return fb$result$1;
}

double MATHREMAINDER_( double X$1, double Y$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1610:;
	if( Y$1 != 0x0p+0 ) goto label$1613;
	{
		double vr$1 = MATHNAN_(  );
		fb$result$1 = vr$1;
		goto label$1611;
		label$1613:;
	}
	double vr$3 = fb_FIXDouble( X$1 / Y$1 );
	fb$result$1 = X$1 - (Y$1 * vr$3);
	goto label$1611;
	label$1611:;
	return fb$result$1;
}

double MATHROUND_( double X$1, int64 DECPLACES$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1614:;
	boolean vr$1 = MATHISFINITE_( X$1 );
	if( (boolean)(vr$1 == 0ll) == (boolean)0ll ) goto label$1617;
	{
		boolean vr$3 = MATHISINF_( X$1 );
		if( vr$3 == (boolean)0ll ) goto label$1619;
		{
			fb$result$1 = X$1;
			goto label$1615;
			label$1619:;
		}
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1615;
	}
	label$1617:;
	label$1616:;
	if( DECPLACES$1 >= 0ll ) goto label$1621;
	{
		double vr$5 = MATHNAN_(  );
		fb$result$1 = vr$5;
		goto label$1615;
		label$1621:;
	}
	if( DECPLACES$1 <= 15ll ) goto label$1623;
	{
		fb$result$1 = X$1;
		goto label$1615;
		label$1623:;
	}
	if( DECPLACES$1 != 0ll ) goto label$1625;
	{
		int32 vr$6 = fb_SGNDouble( X$1 );
		double vr$11 = fb_FIXDouble( X$1 + ((double)(int64)vr$6 * 0x1.p-1) );
		fb$result$1 = vr$11;
		goto label$1615;
		label$1625:;
	}
	double SCALEPOW$1;
	double vr$13 = pow( 0x1.4p+3, (double)DECPLACES$1 );
	SCALEPOW$1 = vr$13;
	double SCALED$1;
	SCALED$1 = X$1 * SCALEPOW$1;
	boolean vr$15 = MATHISFINITE_( SCALED$1 );
	if( (boolean)(vr$15 == 0ll) == (boolean)0ll ) goto label$1627;
	{
		fb$result$1 = X$1;
		goto label$1615;
		label$1627:;
	}
	double EPS$1;
	EPS$1 = __builtin_fabs( SCALED$1 ) * 0x1.p-52;
	double ROUNDED$1;
	double vr$19 = fb_FIXDouble( SCALED$1 );
	ROUNDED$1 = vr$19;
	if( __builtin_fabs( (SCALED$1 - ROUNDED$1) ) < (0x1.p-1 - EPS$1) ) goto label$1629;
	{
		int32 vr$23 = fb_SGNDouble( SCALED$1 );
		ROUNDED$1 = ROUNDED$1 + (double)(int64)vr$23;
		label$1629:;
	}
	fb$result$1 = ROUNDED$1 / SCALEPOW$1;
	goto label$1615;
	label$1615:;
	return fb$result$1;
}

double MATHMIN_( struct $7FBARRAYIdE* VALS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1630:;
	if( CNT$1 > 0ll ) goto label$1633;
	{
		fb$result$1 = 0x0p+0;
		goto label$1631;
		label$1633:;
	}
	double BEST$1;
	BEST$1 = *(double*)*(int64*)VALS$1;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$502$2;
		TMP$502$2 = CNT$1 + -1ll;
		goto label$1634;
		label$1637:;
		{
			if( *(double*)((I$2 << (3ll & 63ll)) + *(int64*)VALS$1) >= BEST$1 ) goto label$1639;
			{
				BEST$1 = *(double*)((I$2 << (3ll & 63ll)) + *(int64*)VALS$1);
				label$1639:;
			}
		}
		label$1635:;
		I$2 = I$2 + 1ll;
		label$1634:;
		if( I$2 <= TMP$502$2 ) goto label$1637;
		label$1636:;
	}
	fb$result$1 = BEST$1;
	goto label$1631;
	label$1631:;
	return fb$result$1;
}

double MATHMAX_( struct $7FBARRAYIdE* VALS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1640:;
	if( CNT$1 > 0ll ) goto label$1643;
	{
		fb$result$1 = 0x0p+0;
		goto label$1641;
		label$1643:;
	}
	double BEST$1;
	BEST$1 = *(double*)*(int64*)VALS$1;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$503$2;
		TMP$503$2 = CNT$1 + -1ll;
		goto label$1644;
		label$1647:;
		{
			if( *(double*)((I$2 << (3ll & 63ll)) + *(int64*)VALS$1) <= BEST$1 ) goto label$1649;
			{
				BEST$1 = *(double*)((I$2 << (3ll & 63ll)) + *(int64*)VALS$1);
				label$1649:;
			}
		}
		label$1645:;
		I$2 = I$2 + 1ll;
		label$1644:;
		if( I$2 <= TMP$503$2 ) goto label$1647;
		label$1646:;
	}
	fb$result$1 = BEST$1;
	goto label$1641;
	label$1641:;
	return fb$result$1;
}

double MATHSIN_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1650:;
	fb$result$1 = __builtin_sin( X$1 );
	goto label$1651;
	label$1651:;
	return fb$result$1;
}

double MATHCOS_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1652:;
	fb$result$1 = __builtin_cos( X$1 );
	goto label$1653;
	label$1653:;
	return fb$result$1;
}

double MATHTAN_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1654:;
	fb$result$1 = __builtin_tan( X$1 );
	goto label$1655;
	label$1655:;
	return fb$result$1;
}

double MATHASIN_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1656:;
	if( ((int64)-(X$1 < -0x1.p+0) | (int64)-(X$1 > 0x1.p+0)) == 0ll ) goto label$1659;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1657;
		label$1659:;
	}
	fb$result$1 = __builtin_asin( X$1 );
	goto label$1657;
	label$1657:;
	return fb$result$1;
}

double MATHACOS_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1660:;
	if( ((int64)-(X$1 < -0x1.p+0) | (int64)-(X$1 > 0x1.p+0)) == 0ll ) goto label$1663;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1661;
		label$1663:;
	}
	fb$result$1 = __builtin_acos( X$1 );
	goto label$1661;
	label$1661:;
	return fb$result$1;
}

double MATHATAN_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1664:;
	fb$result$1 = __builtin_atan( X$1 );
	goto label$1665;
	label$1665:;
	return fb$result$1;
}

double MATHATAN2_( double Y$1, double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1666:;
	double vr$1 = atan2( Y$1, X$1 );
	fb$result$1 = vr$1;
	goto label$1667;
	label$1667:;
	return fb$result$1;
}

double MATHEXP_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1668:;
	fb$result$1 = __builtin_exp( X$1 );
	goto label$1669;
	label$1669:;
	return fb$result$1;
}

double MATHLOG_( double X$1, double BASEVAL$1, boolean HASBASE$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1670:;
	if( X$1 > 0x0p+0 ) goto label$1673;
	{
		double vr$1 = MATHNAN_(  );
		fb$result$1 = vr$1;
		goto label$1671;
		label$1673:;
	}
	if( (boolean)(HASBASE$1 == 0ll) == (boolean)0ll ) goto label$1675;
	{
		fb$result$1 = __builtin_log( X$1 );
		goto label$1671;
		label$1675:;
	}
	if( ((int64)-(BASEVAL$1 <= 0x0p+0) | (int64)-(BASEVAL$1 == 0x1.p+0)) == 0ll ) goto label$1677;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		goto label$1671;
		label$1677:;
	}
	fb$result$1 = __builtin_log( X$1 ) / __builtin_log( BASEVAL$1 );
	goto label$1671;
	label$1671:;
	return fb$result$1;
}

double MATHLOG10_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1678:;
	if( X$1 > 0x0p+0 ) goto label$1681;
	{
		double vr$1 = MATHNAN_(  );
		fb$result$1 = vr$1;
		goto label$1679;
		label$1681:;
	}
	fb$result$1 = __builtin_log( X$1 ) * 0x1.BCB7B1526E50Ep-2;
	goto label$1679;
	label$1679:;
	return fb$result$1;
}

double MATHTANH_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1682:;
	if( X$1 <= 0x1.4p+4 ) goto label$1685;
	{
		fb$result$1 = 0x1.p+0;
		goto label$1683;
		label$1685:;
	}
	if( X$1 >= -0x1.4p+4 ) goto label$1687;
	{
		fb$result$1 = -0x1.p+0;
		goto label$1683;
		label$1687:;
	}
	double E2X$1;
	E2X$1 = __builtin_exp( (X$1 * 0x1.p+1) );
	fb$result$1 = (E2X$1 + -0x1.p+0) / (E2X$1 + 0x1.p+0);
	goto label$1683;
	label$1683:;
	return fb$result$1;
}

double MATHINF_( void )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1688:;
	union $12IEEEDOUBLE64 CONV$1;
	__builtin_memset( &CONV$1, 0, 8ll );
	*(uint64*)&CONV$1 = 9218868437227405312ull;
	fb$result$1 = *(double*)&CONV$1;
	goto label$1689;
	label$1689:;
	return fb$result$1;
}

double MATHNAN_( void )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1690:;
	union $12IEEEDOUBLE64 CONV$1;
	__builtin_memset( &CONV$1, 0, 8ll );
	*(uint64*)&CONV$1 = 9221120237041090560ull;
	fb$result$1 = *(double*)&CONV$1;
	goto label$1691;
	label$1691:;
	return fb$result$1;
}

boolean MATHISNAN_( double X$1 )
{
	int64 TMP$504$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1692:;
	union $12IEEEDOUBLE64 CONV$1;
	__builtin_memset( &CONV$1, 0, 8ll );
	*(double*)&CONV$1 = X$1;
	uint64 EXPBITS$1;
	EXPBITS$1 = *(uint64*)&CONV$1 & 9218868437227405312ull;
	uint64 MANTBITS$1;
	MANTBITS$1 = *(uint64*)&CONV$1 & 4503599627370495ull;
	if( EXPBITS$1 != 9218868437227405312ull ) goto label$1694;
	TMP$504$1 = (int64)-(MANTBITS$1 != 0ull);
	goto label$1697;
	label$1694:;
	TMP$504$1 = 0ll;
	label$1697:;
	if( TMP$504$1 == 0ll ) goto label$1696;
	{
		fb$result$1 = (boolean)1ll;
		goto label$1693;
	}
	label$1696:;
	label$1695:;
	fb$result$1 = (boolean)0ll;
	goto label$1693;
	label$1693:;
	return fb$result$1;
}

boolean MATHISINF_( double X$1 )
{
	int64 TMP$505$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1698:;
	union $12IEEEDOUBLE64 CONV$1;
	__builtin_memset( &CONV$1, 0, 8ll );
	*(double*)&CONV$1 = X$1;
	uint64 EXPBITS$1;
	EXPBITS$1 = *(uint64*)&CONV$1 & 9218868437227405312ull;
	uint64 MANTBITS$1;
	MANTBITS$1 = *(uint64*)&CONV$1 & 4503599627370495ull;
	if( EXPBITS$1 != 9218868437227405312ull ) goto label$1700;
	TMP$505$1 = (int64)-(MANTBITS$1 == 0ull);
	goto label$1701;
	label$1700:;
	TMP$505$1 = 0ll;
	label$1701:;
	fb$result$1 = (boolean)(TMP$505$1 != 0ll);
	goto label$1699;
	label$1699:;
	return fb$result$1;
}

boolean MATHISFINITE_( double X$1 )
{
	boolean TMP$506$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$1702:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( (boolean)(vr$1 == 0ll) == (boolean)0ll ) goto label$1704;
	boolean vr$3 = MATHISINF_( X$1 );
	TMP$506$1 = (boolean)((boolean)(vr$3 == 0ll) != (boolean)0ll);
	goto label$1705;
	label$1704:;
	TMP$506$1 = (boolean)0ll;
	label$1705:;
	fb$result$1 = TMP$506$1;
	goto label$1703;
	label$1703:;
	return fb$result$1;
}

double MATHMEAN_( double* VALS$1, int64 CNT$1 )
{
	int64 TMP$509$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1717:;
	if( VALS$1 == (double*)0ull ) goto label$1719;
	TMP$509$1 = (int64)-(CNT$1 <= 0ll);
	goto label$1728;
	label$1719:;
	TMP$509$1 = -1ll;
	label$1728:;
	if( TMP$509$1 == 0ll ) goto label$1721;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$1718;
		label$1721:;
	}
	if( CNT$1 > 0ll ) goto label$1723;
	{
		double vr$3 = MATHNAN_(  );
		fb$result$1 = vr$3;
		goto label$1718;
		label$1723:;
	}
	double SUMA$1;
	SUMA$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$510$2;
		TMP$510$2 = CNT$1 + -1ll;
		goto label$1724;
		label$1727:;
		{
			SUMA$1 = SUMA$1 + *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll)));
		}
		label$1725:;
		I$2 = I$2 + 1ll;
		label$1724:;
		if( I$2 <= TMP$510$2 ) goto label$1727;
		label$1726:;
	}
	fb$result$1 = SUMA$1 / (double)CNT$1;
	goto label$1718;
	label$1718:;
	return fb$result$1;
}

double MATHMEDIAN_( double* VALS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1729:;
	if( ((int64)-(VALS$1 == (double*)0ull) | (int64)-(CNT$1 <= 0ll)) == 0ll ) goto label$1732;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1730;
		label$1732:;
	}
	if( CNT$1 != 1ll ) goto label$1734;
	{
		fb$result$1 = *VALS$1;
		goto label$1730;
		label$1734:;
	}
	double* COPIA$1;
	void* vr$7 = calloc( (uint64)(CNT$1 << (3ll & 63ll)), 1ull );
	COPIA$1 = (double*)vr$7;
	if( COPIA$1 != (double*)0ull ) goto label$1736;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$1730;
		label$1736:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$511$2;
		TMP$511$2 = CNT$1 + -1ll;
		goto label$1737;
		label$1740:;
		{
			*(double*)((uint8*)COPIA$1 + (I$2 << (3ll & 63ll))) = *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll)));
		}
		label$1738:;
		I$2 = I$2 + 1ll;
		label$1737:;
		if( I$2 <= TMP$511$2 ) goto label$1740;
		label$1739:;
	}
	MATHSORTPTR_( COPIA$1, CNT$1 );
	int64 MITAD$1;
	MITAD$1 = (int64)((uint64)CNT$1 + ((uint64)CNT$1 >> (63ll & 63ll))) >> (1ll & 63ll);
	double RES$1;
	__builtin_memset( &RES$1, 0, 8ll );
	if( (CNT$1 & 1ll) != 1ll ) goto label$1742;
	{
		RES$1 = *(double*)((uint8*)COPIA$1 + (MITAD$1 << (3ll & 63ll)));
	}
	goto label$1741;
	label$1742:;
	{
		RES$1 = (*(double*)((uint8*)((uint8*)COPIA$1 + (MITAD$1 << (3ll & 63ll))) + -8ll) + *(double*)((uint8*)COPIA$1 + (MITAD$1 << (3ll & 63ll)))) * 0x1.p-1;
	}
	label$1741:;
	free( (void*)COPIA$1 );
	fb$result$1 = RES$1;
	goto label$1730;
	label$1730:;
	return fb$result$1;
}

double MATHSTDEV_( double* VALS$1, int64 CNT$1 )
{
	int64 TMP$512$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1743:;
	if( VALS$1 == (double*)0ull ) goto label$1745;
	TMP$512$1 = (int64)-(CNT$1 <= 1ll);
	goto label$1754;
	label$1745:;
	TMP$512$1 = -1ll;
	label$1754:;
	if( TMP$512$1 == 0ll ) goto label$1747;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$1744;
		label$1747:;
	}
	if( CNT$1 > 1ll ) goto label$1749;
	{
		double vr$3 = MATHNAN_(  );
		fb$result$1 = vr$3;
		goto label$1744;
		label$1749:;
	}
	double MEDIA$1;
	double vr$4 = MATHMEAN_( VALS$1, CNT$1 );
	MEDIA$1 = vr$4;
	double SUMACUAD$1;
	SUMACUAD$1 = 0x0p+0;
	double DIFF$1;
	__builtin_memset( &DIFF$1, 0, 8ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$513$2;
		TMP$513$2 = CNT$1 + -1ll;
		goto label$1750;
		label$1753:;
		{
			DIFF$1 = *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) - MEDIA$1;
			SUMACUAD$1 = SUMACUAD$1 + (DIFF$1 * DIFF$1);
		}
		label$1751:;
		I$2 = I$2 + 1ll;
		label$1750:;
		if( I$2 <= TMP$513$2 ) goto label$1753;
		label$1752:;
	}
	fb$result$1 = __builtin_sqrt( (SUMACUAD$1 / (double)(CNT$1 + -1ll)) );
	goto label$1744;
	label$1744:;
	return fb$result$1;
}

double MATHFACT_( double NVAL$1 )
{
	boolean TMP$514$1;
	int64 TMP$515$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1755:;
	boolean vr$1 = MATHISNAN_( NVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$1757;
	boolean vr$2 = MATHISINF_( NVAL$1 );
	TMP$514$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1771;
	label$1757:;
	TMP$514$1 = (boolean)1ll;
	label$1771:;
	if( TMP$514$1 == (boolean)0ll ) goto label$1759;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1756;
		label$1759:;
	}
	if( NVAL$1 < 0x0p+0 ) goto label$1760;
	TMP$515$1 = (int64)-(NVAL$1 != __builtin_floor( NVAL$1 ));
	goto label$1772;
	label$1760:;
	TMP$515$1 = -1ll;
	label$1772:;
	if( TMP$515$1 == 0ll ) goto label$1762;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		goto label$1756;
		label$1762:;
	}
	if( NVAL$1 <= 0x1.54p+7 ) goto label$1764;
	{
		double vr$8 = MATHINF_(  );
		fb$result$1 = vr$8;
		goto label$1756;
		label$1764:;
	}
	int64 N$1;
	N$1 = fb_D2L( __builtin_floor( NVAL$1 ) );
	if( N$1 > 1ll ) goto label$1766;
	{
		fb$result$1 = 0x1.p+0;
		goto label$1756;
		label$1766:;
	}
	double RES$1;
	RES$1 = 0x1.p+0;
	{
		int64 I$2;
		I$2 = 2ll;
		int64 TMP$516$2;
		TMP$516$2 = N$1;
		goto label$1767;
		label$1770:;
		{
			RES$1 = RES$1 * (double)I$2;
		}
		label$1768:;
		I$2 = I$2 + 1ll;
		label$1767:;
		if( I$2 <= TMP$516$2 ) goto label$1770;
		label$1769:;
	}
	fb$result$1 = RES$1;
	goto label$1756;
	label$1756:;
	return fb$result$1;
}

double MATHPERM_( double NVAL$1, double RVAL$1 )
{
	boolean TMP$517$1;
	boolean TMP$518$1;
	int64 TMP$519$1;
	int64 TMP$520$1;
	int64 TMP$521$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1773:;
	boolean vr$1 = MATHISNAN_( NVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$1775;
	boolean vr$2 = MATHISINF_( NVAL$1 );
	TMP$517$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1798;
	label$1775:;
	TMP$517$1 = (boolean)1ll;
	label$1798:;
	if( TMP$517$1 == (boolean)0ll ) goto label$1777;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1774;
		label$1777:;
	}
	boolean vr$5 = MATHISNAN_( RVAL$1 );
	if( vr$5 != (boolean)0ll ) goto label$1778;
	boolean vr$6 = MATHISINF_( RVAL$1 );
	TMP$518$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$1799;
	label$1778:;
	TMP$518$1 = (boolean)1ll;
	label$1799:;
	if( TMP$518$1 == (boolean)0ll ) goto label$1780;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$1774;
		label$1780:;
	}
	if( NVAL$1 < 0x0p+0 ) goto label$1781;
	TMP$519$1 = (int64)-(RVAL$1 < 0x0p+0);
	goto label$1800;
	label$1781:;
	TMP$519$1 = -1ll;
	label$1800:;
	if( TMP$519$1 != 0ll ) goto label$1782;
	TMP$520$1 = (int64)-(RVAL$1 > NVAL$1);
	goto label$1801;
	label$1782:;
	TMP$520$1 = -1ll;
	label$1801:;
	if( TMP$520$1 == 0ll ) goto label$1784;
	{
		double vr$11 = MATHNAN_(  );
		fb$result$1 = vr$11;
		goto label$1774;
		label$1784:;
	}
	if( NVAL$1 != __builtin_floor( NVAL$1 ) ) goto label$1785;
	TMP$521$1 = (int64)-(RVAL$1 != __builtin_floor( RVAL$1 ));
	goto label$1802;
	label$1785:;
	TMP$521$1 = -1ll;
	label$1802:;
	if( TMP$521$1 == 0ll ) goto label$1787;
	{
		double vr$15 = MATHNAN_(  );
		fb$result$1 = vr$15;
		goto label$1774;
		label$1787:;
	}
	if( RVAL$1 != 0x0p+0 ) goto label$1789;
	{
		fb$result$1 = 0x1.p+0;
		goto label$1774;
		label$1789:;
	}
	if( RVAL$1 <= 0x1.54p+7 ) goto label$1791;
	{
		double vr$16 = MATHINF_(  );
		fb$result$1 = vr$16;
		goto label$1774;
		label$1791:;
	}
	int64 R$1;
	R$1 = fb_D2L( __builtin_floor( RVAL$1 ) );
	double RES$1;
	RES$1 = 0x1.p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$522$2;
		TMP$522$2 = R$1 + -1ll;
		goto label$1792;
		label$1795:;
		{
			RES$1 = RES$1 * (NVAL$1 - (double)I$2);
			boolean vr$23 = MATHISINF_( RES$1 );
			if( vr$23 == (boolean)0ll ) goto label$1797;
			{
				fb$result$1 = RES$1;
				goto label$1774;
				label$1797:;
			}
		}
		label$1793:;
		I$2 = I$2 + 1ll;
		label$1792:;
		if( I$2 <= TMP$522$2 ) goto label$1795;
		label$1794:;
	}
	fb$result$1 = RES$1;
	goto label$1774;
	label$1774:;
	return fb$result$1;
}

double MATHCOMB_( double NVAL$1, double RVAL$1 )
{
	boolean TMP$523$1;
	boolean TMP$524$1;
	int64 TMP$525$1;
	int64 TMP$526$1;
	int64 TMP$527$1;
	int64 TMP$528$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1803:;
	boolean vr$1 = MATHISNAN_( NVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$1805;
	boolean vr$2 = MATHISINF_( NVAL$1 );
	TMP$523$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1831;
	label$1805:;
	TMP$523$1 = (boolean)1ll;
	label$1831:;
	if( TMP$523$1 == (boolean)0ll ) goto label$1807;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1804;
		label$1807:;
	}
	boolean vr$5 = MATHISNAN_( RVAL$1 );
	if( vr$5 != (boolean)0ll ) goto label$1808;
	boolean vr$6 = MATHISINF_( RVAL$1 );
	TMP$524$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$1832;
	label$1808:;
	TMP$524$1 = (boolean)1ll;
	label$1832:;
	if( TMP$524$1 == (boolean)0ll ) goto label$1810;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$1804;
		label$1810:;
	}
	if( NVAL$1 < 0x0p+0 ) goto label$1811;
	TMP$525$1 = (int64)-(RVAL$1 < 0x0p+0);
	goto label$1833;
	label$1811:;
	TMP$525$1 = -1ll;
	label$1833:;
	if( TMP$525$1 != 0ll ) goto label$1812;
	TMP$526$1 = (int64)-(RVAL$1 > NVAL$1);
	goto label$1834;
	label$1812:;
	TMP$526$1 = -1ll;
	label$1834:;
	if( TMP$526$1 == 0ll ) goto label$1814;
	{
		double vr$11 = MATHNAN_(  );
		fb$result$1 = vr$11;
		goto label$1804;
		label$1814:;
	}
	if( NVAL$1 != __builtin_floor( NVAL$1 ) ) goto label$1815;
	TMP$527$1 = (int64)-(RVAL$1 != __builtin_floor( RVAL$1 ));
	goto label$1835;
	label$1815:;
	TMP$527$1 = -1ll;
	label$1835:;
	if( TMP$527$1 == 0ll ) goto label$1817;
	{
		double vr$15 = MATHNAN_(  );
		fb$result$1 = vr$15;
		goto label$1804;
		label$1817:;
	}
	if( RVAL$1 == 0x0p+0 ) goto label$1818;
	TMP$528$1 = (int64)-(RVAL$1 == NVAL$1);
	goto label$1836;
	label$1818:;
	TMP$528$1 = -1ll;
	label$1836:;
	if( TMP$528$1 == 0ll ) goto label$1820;
	{
		fb$result$1 = 0x1.p+0;
		goto label$1804;
		label$1820:;
	}
	if( RVAL$1 <= (NVAL$1 / 0x1.p+1) ) goto label$1822;
	{
		RVAL$1 = NVAL$1 - RVAL$1;
		label$1822:;
	}
	if( RVAL$1 <= 0x1.01p+9 ) goto label$1824;
	{
		double vr$19 = MATHINF_(  );
		fb$result$1 = vr$19;
		goto label$1804;
		label$1824:;
	}
	int64 R$1;
	R$1 = fb_D2L( __builtin_floor( RVAL$1 ) );
	double RES$1;
	RES$1 = 0x1.p+0;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$529$2;
		TMP$529$2 = R$1;
		goto label$1825;
		label$1828:;
		{
			RES$1 = (RES$1 * ((NVAL$1 - (double)I$2) + 0x1.p+0)) / (double)I$2;
			boolean vr$28 = MATHISINF_( RES$1 );
			if( vr$28 == (boolean)0ll ) goto label$1830;
			{
				fb$result$1 = RES$1;
				goto label$1804;
				label$1830:;
			}
		}
		label$1826:;
		I$2 = I$2 + 1ll;
		label$1825:;
		if( I$2 <= TMP$529$2 ) goto label$1828;
		label$1827:;
	}
	fb$result$1 = RES$1;
	goto label$1804;
	label$1804:;
	return fb$result$1;
}

double MATHPOLYVAL_( double X$1, double* COEFS$1, int64 CNT$1 )
{
	int64 TMP$530$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1837:;
	if( COEFS$1 == (double*)0ull ) goto label$1839;
	TMP$530$1 = (int64)-(CNT$1 <= 0ll);
	goto label$1848;
	label$1839:;
	TMP$530$1 = -1ll;
	label$1848:;
	if( TMP$530$1 == 0ll ) goto label$1841;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$1838;
		label$1841:;
	}
	if( CNT$1 > 0ll ) goto label$1843;
	{
		fb$result$1 = 0x0p+0;
		goto label$1838;
		label$1843:;
	}
	double RES$1;
	RES$1 = *COEFS$1;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$531$2;
		TMP$531$2 = CNT$1 + -1ll;
		goto label$1844;
		label$1847:;
		{
			RES$1 = (RES$1 * X$1) + *(double*)((uint8*)COEFS$1 + (I$2 << (3ll & 63ll)));
		}
		label$1845:;
		I$2 = I$2 + 1ll;
		label$1844:;
		if( I$2 <= TMP$531$2 ) goto label$1847;
		label$1846:;
	}
	fb$result$1 = RES$1;
	goto label$1838;
	label$1838:;
	return fb$result$1;
}

double MATHVAR_( double* VALS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1849:;
	if( ((int64)-(VALS$1 == (double*)0ull) | (int64)-(CNT$1 <= 1ll)) == 0ll ) goto label$1852;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1850;
		label$1852:;
	}
	double MEDIA$1;
	double vr$5 = MATHMEAN_( VALS$1, CNT$1 );
	MEDIA$1 = vr$5;
	double SUMACUAD$1;
	SUMACUAD$1 = 0x0p+0;
	double DIFF$1;
	__builtin_memset( &DIFF$1, 0, 8ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$532$2;
		TMP$532$2 = CNT$1 + -1ll;
		goto label$1853;
		label$1856:;
		{
			DIFF$1 = *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) - MEDIA$1;
			SUMACUAD$1 = SUMACUAD$1 + (DIFF$1 * DIFF$1);
		}
		label$1854:;
		I$2 = I$2 + 1ll;
		label$1853:;
		if( I$2 <= TMP$532$2 ) goto label$1856;
		label$1855:;
	}
	fb$result$1 = SUMACUAD$1 / (double)(CNT$1 + -1ll);
	goto label$1850;
	label$1850:;
	return fb$result$1;
}

double MATHMODE_( double* VALS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1857:;
	if( ((int64)-(VALS$1 == (double*)0ull) | (int64)-(CNT$1 <= 0ll)) == 0ll ) goto label$1860;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1858;
		label$1860:;
	}
	if( CNT$1 != 1ll ) goto label$1862;
	{
		fb$result$1 = *VALS$1;
		goto label$1858;
		label$1862:;
	}
	double* COPIA$1;
	void* vr$7 = calloc( (uint64)(CNT$1 << (3ll & 63ll)), 1ull );
	COPIA$1 = (double*)vr$7;
	if( COPIA$1 != (double*)0ull ) goto label$1864;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$1858;
		label$1864:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$533$2;
		TMP$533$2 = CNT$1 + -1ll;
		goto label$1865;
		label$1868:;
		{
			*(double*)((uint8*)COPIA$1 + (I$2 << (3ll & 63ll))) = *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll)));
		}
		label$1866:;
		I$2 = I$2 + 1ll;
		label$1865:;
		if( I$2 <= TMP$533$2 ) goto label$1868;
		label$1867:;
	}
	MATHSORTPTR_( COPIA$1, CNT$1 );
	double MODAVAL$1;
	MODAVAL$1 = *COPIA$1;
	int64 MAXFREQ$1;
	MAXFREQ$1 = 1ll;
	int64 CURRFREQ$1;
	CURRFREQ$1 = 1ll;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$534$2;
		TMP$534$2 = CNT$1 + -1ll;
		goto label$1869;
		label$1872:;
		{
			if( __builtin_fabs( (*(double*)((uint8*)COPIA$1 + (I$2 << (3ll & 63ll))) - *(double*)((uint8*)((uint8*)COPIA$1 + (I$2 << (3ll & 63ll))) + -8ll)) ) > 0x1.19799812DEA11p-40 ) goto label$1874;
			{
				CURRFREQ$1 = CURRFREQ$1 + 1ll;
			}
			goto label$1873;
			label$1874:;
			{
				if( CURRFREQ$1 <= MAXFREQ$1 ) goto label$1876;
				{
					MAXFREQ$1 = CURRFREQ$1;
					MODAVAL$1 = *(double*)((uint8*)((uint8*)COPIA$1 + (I$2 << (3ll & 63ll))) + -8ll);
				}
				label$1876:;
				label$1875:;
				CURRFREQ$1 = 1ll;
			}
			label$1873:;
		}
		label$1870:;
		I$2 = I$2 + 1ll;
		label$1869:;
		if( I$2 <= TMP$534$2 ) goto label$1872;
		label$1871:;
	}
	if( CURRFREQ$1 <= MAXFREQ$1 ) goto label$1878;
	{
		MAXFREQ$1 = CURRFREQ$1;
		MODAVAL$1 = *(double*)((uint8*)((uint8*)COPIA$1 + (CNT$1 << (3ll & 63ll))) + -8ll);
	}
	label$1878:;
	label$1877:;
	free( (void*)COPIA$1 );
	fb$result$1 = MODAVAL$1;
	goto label$1858;
	label$1858:;
	return fb$result$1;
}

double MATHPERCENTILE_( double P$1, double* VALS$1, int64 CNT$1 )
{
	int64 TMP$535$1;
	boolean TMP$536$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1879:;
	if( VALS$1 == (double*)0ull ) goto label$1881;
	TMP$535$1 = (int64)-(CNT$1 <= 0ll);
	goto label$1899;
	label$1881:;
	TMP$535$1 = -1ll;
	label$1899:;
	if( TMP$535$1 == 0ll ) goto label$1883;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$1880;
		label$1883:;
	}
	boolean vr$3 = MATHISNAN_( P$1 );
	if( vr$3 != (boolean)0ll ) goto label$1884;
	boolean vr$4 = MATHISINF_( P$1 );
	TMP$536$1 = (boolean)(vr$4 != (boolean)0ll);
	goto label$1900;
	label$1884:;
	TMP$536$1 = (boolean)1ll;
	label$1900:;
	if( TMP$536$1 == (boolean)0ll ) goto label$1886;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$1880;
		label$1886:;
	}
	if( ((int64)-(P$1 < 0x0p+0) | (int64)-(P$1 > 0x1.9p+6)) == 0ll ) goto label$1888;
	{
		double vr$10 = MATHNAN_(  );
		fb$result$1 = vr$10;
		goto label$1880;
		label$1888:;
	}
	if( CNT$1 != 1ll ) goto label$1890;
	{
		fb$result$1 = *VALS$1;
		goto label$1880;
		label$1890:;
	}
	double* COPIA$1;
	void* vr$13 = calloc( (uint64)(CNT$1 << (3ll & 63ll)), 1ull );
	COPIA$1 = (double*)vr$13;
	if( COPIA$1 != (double*)0ull ) goto label$1892;
	{
		double vr$14 = MATHNAN_(  );
		fb$result$1 = vr$14;
		goto label$1880;
		label$1892:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$537$2;
		TMP$537$2 = CNT$1 + -1ll;
		goto label$1893;
		label$1896:;
		{
			*(double*)((uint8*)COPIA$1 + (I$2 << (3ll & 63ll))) = *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll)));
		}
		label$1894:;
		I$2 = I$2 + 1ll;
		label$1893:;
		if( I$2 <= TMP$537$2 ) goto label$1896;
		label$1895:;
	}
	MATHSORTPTR_( COPIA$1, CNT$1 );
	double POSIDX$1;
	POSIDX$1 = (P$1 / 0x1.9p+6) * (double)(CNT$1 + -1ll);
	int64 LO$1;
	LO$1 = fb_D2L( __builtin_floor( POSIDX$1 ) );
	int64 HI$1;
	HI$1 = LO$1 + 1ll;
	double FRACCI$1;
	FRACCI$1 = POSIDX$1 - (double)LO$1;
	double RES$1;
	__builtin_memset( &RES$1, 0, 8ll );
	if( HI$1 < CNT$1 ) goto label$1898;
	{
		RES$1 = *(double*)((uint8*)((uint8*)COPIA$1 + (CNT$1 << (3ll & 63ll))) + -8ll);
	}
	goto label$1897;
	label$1898:;
	{
		RES$1 = *(double*)((uint8*)COPIA$1 + (LO$1 << (3ll & 63ll))) + (FRACCI$1 * (*(double*)((uint8*)COPIA$1 + (HI$1 << (3ll & 63ll))) - *(double*)((uint8*)COPIA$1 + (LO$1 << (3ll & 63ll)))));
	}
	label$1897:;
	free( (void*)COPIA$1 );
	fb$result$1 = RES$1;
	goto label$1880;
	label$1880:;
	return fb$result$1;
}

double MATHQUARTILE_( double QVAL$1, double* VALS$1, int64 CNT$1 )
{
	boolean TMP$538$1;
	int64 TMP$539$1;
	int64 TMP$540$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1901:;
	boolean vr$1 = MATHISNAN_( QVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$1903;
	boolean vr$2 = MATHISINF_( QVAL$1 );
	TMP$538$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$1910;
	label$1903:;
	TMP$538$1 = (boolean)1ll;
	label$1910:;
	if( TMP$538$1 == (boolean)0ll ) goto label$1905;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1902;
		label$1905:;
	}
	if( QVAL$1 < 0x0p+0 ) goto label$1906;
	TMP$539$1 = (int64)-(QVAL$1 > 0x1.p+2);
	goto label$1911;
	label$1906:;
	TMP$539$1 = -1ll;
	label$1911:;
	if( TMP$539$1 != 0ll ) goto label$1907;
	TMP$540$1 = (int64)-(QVAL$1 != __builtin_floor( QVAL$1 ));
	goto label$1912;
	label$1907:;
	TMP$540$1 = -1ll;
	label$1912:;
	if( TMP$540$1 == 0ll ) goto label$1909;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$1902;
		label$1909:;
	}
	int64 Q$1;
	Q$1 = fb_D2L( __builtin_floor( QVAL$1 ) );
	double vr$13 = MATHPERCENTILE_( (double)Q$1 * 0x1.9p+4, VALS$1, CNT$1 );
	fb$result$1 = vr$13;
	goto label$1902;
	label$1902:;
	return fb$result$1;
}

double MATHIQR_( double* VALS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1913:;
	if( ((int64)-(VALS$1 == (double*)0ull) | (int64)-(CNT$1 <= 0ll)) == 0ll ) goto label$1916;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$1914;
		label$1916:;
	}
	double Q1$1;
	double vr$5 = MATHPERCENTILE_( 0x1.9p+4, VALS$1, CNT$1 );
	Q1$1 = vr$5;
	double Q3$1;
	double vr$6 = MATHPERCENTILE_( 0x1.2Cp+6, VALS$1, CNT$1 );
	Q3$1 = vr$6;
	boolean vr$7 = MATHISINF_( Q1$1 );
	boolean vr$10 = MATHISINF_( Q3$1 );
	if( ((int64)-((int64)-vr$7 != 0ll) | (int64)-((int64)-vr$10 != 0ll)) == 0ll ) goto label$1918;
	{
		double vr$14 = MATHNAN_(  );
		fb$result$1 = vr$14;
		goto label$1914;
		label$1918:;
	}
	fb$result$1 = Q3$1 - Q1$1;
	goto label$1914;
	label$1914:;
	return fb$result$1;
}

double MATHLINREGM_( double* XS$1, double* YS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1939:;
	double M$1;
	__builtin_memset( &M$1, 0, 8ll );
	double B$1;
	__builtin_memset( &B$1, 0, 8ll );
	double R$1;
	__builtin_memset( &R$1, 0, 8ll );
	MATHLINREGCORE_( XS$1, YS$1, CNT$1, &M$1, &B$1, &R$1 );
	fb$result$1 = M$1;
	goto label$1940;
	label$1940:;
	return fb$result$1;
}

double MATHLINREGB_( double* XS$1, double* YS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1941:;
	double M$1;
	__builtin_memset( &M$1, 0, 8ll );
	double B$1;
	__builtin_memset( &B$1, 0, 8ll );
	double R$1;
	__builtin_memset( &R$1, 0, 8ll );
	MATHLINREGCORE_( XS$1, YS$1, CNT$1, &M$1, &B$1, &R$1 );
	fb$result$1 = B$1;
	goto label$1942;
	label$1942:;
	return fb$result$1;
}

double MATHLINREGR_( double* XS$1, double* YS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1943:;
	double M$1;
	__builtin_memset( &M$1, 0, 8ll );
	double B$1;
	__builtin_memset( &B$1, 0, 8ll );
	double R$1;
	__builtin_memset( &R$1, 0, 8ll );
	MATHLINREGCORE_( XS$1, YS$1, CNT$1, &M$1, &B$1, &R$1 );
	fb$result$1 = R$1;
	goto label$1944;
	label$1944:;
	return fb$result$1;
}

double MATHLINREGY_( double XPRED$1, double* XS$1, double* YS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1945:;
	double M$1;
	__builtin_memset( &M$1, 0, 8ll );
	double B$1;
	__builtin_memset( &B$1, 0, 8ll );
	double R$1;
	__builtin_memset( &R$1, 0, 8ll );
	MATHLINREGCORE_( XS$1, YS$1, CNT$1, &M$1, &B$1, &R$1 );
	boolean vr$7 = MATHISFINITE_( M$1 );
	if( (boolean)(vr$7 == 0ll) == (boolean)0ll ) goto label$1948;
	{
		double vr$9 = MATHNAN_(  );
		fb$result$1 = vr$9;
		goto label$1946;
		label$1948:;
	}
	fb$result$1 = (M$1 * XPRED$1) + B$1;
	goto label$1946;
	label$1946:;
	return fb$result$1;
}

double MATHGCD_( double* VALS$1, int64 CNT$1 )
{
	int64 TMP$543$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1957:;
	if( VALS$1 == (double*)0ull ) goto label$1959;
	TMP$543$1 = (int64)-(CNT$1 < 2ll);
	goto label$1979;
	label$1959:;
	TMP$543$1 = -1ll;
	label$1979:;
	if( TMP$543$1 == 0ll ) goto label$1961;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$1958;
		label$1961:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$544$2;
		TMP$544$2 = CNT$1 + -1ll;
		goto label$1962;
		label$1965:;
		{
			boolean TMP$545$3;
			boolean vr$6 = MATHISNAN_( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) );
			if( vr$6 != (boolean)0ll ) goto label$1966;
			boolean vr$9 = MATHISINF_( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) );
			TMP$545$3 = (boolean)(vr$9 != (boolean)0ll);
			goto label$1980;
			label$1966:;
			TMP$545$3 = (boolean)1ll;
			label$1980:;
			if( TMP$545$3 == (boolean)0ll ) goto label$1968;
			{
				double vr$11 = MATHNAN_(  );
				fb$result$1 = vr$11;
				goto label$1958;
				label$1968:;
			}
			if( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) == __builtin_floor( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) ) ) goto label$1970;
			{
				double vr$17 = MATHNAN_(  );
				fb$result$1 = vr$17;
				goto label$1958;
				label$1970:;
			}
			if( __builtin_fabs( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) ) <= 0x1.FEB3DD06766p+62 ) goto label$1972;
			{
				double vr$21 = MATHNAN_(  );
				fb$result$1 = vr$21;
				goto label$1958;
				label$1972:;
			}
		}
		label$1963:;
		I$2 = I$2 + 1ll;
		label$1962:;
		if( I$2 <= TMP$544$2 ) goto label$1965;
		label$1964:;
	}
	int64 ACC$1;
	ACC$1 = __builtin_llabs( fb_D2L( *VALS$1 ) );
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$546$2;
		TMP$546$2 = CNT$1 + -1ll;
		goto label$1973;
		label$1976:;
		{
			int64 vr$30 = MATHGCD2_( ACC$1, fb_D2L( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) ) );
			ACC$1 = vr$30;
			if( ACC$1 != 1ll ) goto label$1978;
			{
				goto label$1975;
				label$1978:;
			}
		}
		label$1974:;
		I$2 = I$2 + 1ll;
		label$1973:;
		if( I$2 <= TMP$546$2 ) goto label$1976;
		label$1975:;
	}
	fb$result$1 = (double)ACC$1;
	goto label$1958;
	label$1958:;
	return fb$result$1;
}

double MATHLCM_( double* VALS$1, int64 CNT$1 )
{
	int64 TMP$547$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$1981:;
	if( VALS$1 == (double*)0ull ) goto label$1983;
	TMP$547$1 = (int64)-(CNT$1 < 2ll);
	goto label$2006;
	label$1983:;
	TMP$547$1 = -1ll;
	label$2006:;
	if( TMP$547$1 == 0ll ) goto label$1985;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$1982;
		label$1985:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$548$2;
		TMP$548$2 = CNT$1 + -1ll;
		goto label$1986;
		label$1989:;
		{
			boolean TMP$549$3;
			boolean vr$6 = MATHISNAN_( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) );
			if( vr$6 != (boolean)0ll ) goto label$1990;
			boolean vr$9 = MATHISINF_( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) );
			TMP$549$3 = (boolean)(vr$9 != (boolean)0ll);
			goto label$2007;
			label$1990:;
			TMP$549$3 = (boolean)1ll;
			label$2007:;
			if( TMP$549$3 == (boolean)0ll ) goto label$1992;
			{
				double vr$11 = MATHNAN_(  );
				fb$result$1 = vr$11;
				goto label$1982;
				label$1992:;
			}
			if( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) == __builtin_floor( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) ) ) goto label$1994;
			{
				double vr$17 = MATHNAN_(  );
				fb$result$1 = vr$17;
				goto label$1982;
				label$1994:;
			}
			if( __builtin_fabs( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) ) <= 0x1.FEB3DD06766p+62 ) goto label$1996;
			{
				double vr$21 = MATHNAN_(  );
				fb$result$1 = vr$21;
				goto label$1982;
				label$1996:;
			}
		}
		label$1987:;
		I$2 = I$2 + 1ll;
		label$1986:;
		if( I$2 <= TMP$548$2 ) goto label$1989;
		label$1988:;
	}
	int64 ACC$1;
	ACC$1 = __builtin_llabs( fb_D2L( *VALS$1 ) );
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$550$2;
		TMP$550$2 = CNT$1 + -1ll;
		goto label$1997;
		label$2000:;
		{
			int64 TMP$551$3;
			int64 B$3;
			B$3 = __builtin_llabs( fb_D2L( *(double*)((uint8*)VALS$1 + (I$2 << (3ll & 63ll))) ) );
			if( ACC$1 == 0ll ) goto label$2001;
			TMP$551$3 = (int64)-(B$3 == 0ll);
			goto label$2008;
			label$2001:;
			TMP$551$3 = -1ll;
			label$2008:;
			if( TMP$551$3 == 0ll ) goto label$2003;
			{
				fb$result$1 = 0x0p+0;
				goto label$1982;
				label$2003:;
			}
			int64 G$3;
			int64 vr$32 = MATHGCD2_( ACC$1, B$3 );
			G$3 = vr$32;
			int64 FACTOR$3;
			FACTOR$3 = B$3 / G$3;
			if( ACC$1 <= (9223372036854775807ll / FACTOR$3) ) goto label$2005;
			{
				double vr$35 = MATHNAN_(  );
				fb$result$1 = vr$35;
				goto label$1982;
				label$2005:;
			}
			ACC$1 = ACC$1 * FACTOR$3;
		}
		label$1998:;
		I$2 = I$2 + 1ll;
		label$1997:;
		if( I$2 <= TMP$550$2 ) goto label$2000;
		label$1999:;
	}
	fb$result$1 = (double)ACC$1;
	goto label$1982;
	label$1982:;
	return fb$result$1;
}

boolean MATHISPRIME_( double NVAL$1 )
{
	boolean TMP$552$1;
	int64 TMP$553$1;
	int64 TMP$554$1;
	int64 TMP$555$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2009:;
	boolean vr$1 = MATHISNAN_( NVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2011;
	boolean vr$2 = MATHISINF_( NVAL$1 );
	TMP$552$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2031;
	label$2011:;
	TMP$552$1 = (boolean)1ll;
	label$2031:;
	if( TMP$552$1 == (boolean)0ll ) goto label$2013;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2010;
		label$2013:;
	}
	if( NVAL$1 == __builtin_floor( NVAL$1 ) ) goto label$2015;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2010;
		label$2015:;
	}
	if( NVAL$1 < 0x1.p+1 ) goto label$2016;
	TMP$553$1 = (int64)-(NVAL$1 > 0x1.FEB3DD06766p+62);
	goto label$2032;
	label$2016:;
	TMP$553$1 = -1ll;
	label$2032:;
	if( TMP$553$1 == 0ll ) goto label$2018;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2010;
		label$2018:;
	}
	int64 N$1;
	N$1 = fb_D2L( NVAL$1 );
	if( N$1 == 2ll ) goto label$2019;
	TMP$554$1 = (int64)-(N$1 == 3ll);
	goto label$2033;
	label$2019:;
	TMP$554$1 = -1ll;
	label$2033:;
	if( TMP$554$1 == 0ll ) goto label$2021;
	{
		fb$result$1 = (boolean)1ll;
		goto label$2010;
		label$2021:;
	}
	if( (N$1 % 2ll) == 0ll ) goto label$2022;
	TMP$555$1 = (int64)-((N$1 % 3ll) == 0ll);
	goto label$2034;
	label$2022:;
	TMP$555$1 = -1ll;
	label$2034:;
	if( TMP$555$1 == 0ll ) goto label$2024;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2010;
		label$2024:;
	}
	int64 I$1;
	I$1 = 5ll;
	label$2025:;
	if( I$1 > (N$1 / I$1) ) goto label$2026;
	{
		if( (N$1 % I$1) != 0ll ) goto label$2028;
		{
			fb$result$1 = (boolean)0ll;
			goto label$2010;
			label$2028:;
		}
		if( (N$1 % (I$1 + 2ll)) != 0ll ) goto label$2030;
		{
			fb$result$1 = (boolean)0ll;
			goto label$2010;
			label$2030:;
		}
		I$1 = I$1 + 6ll;
	}
	goto label$2025;
	label$2026:;
	fb$result$1 = (boolean)1ll;
	goto label$2010;
	label$2010:;
	return fb$result$1;
}

double MATHNEXTPRIME_( double NVAL$1 )
{
	boolean TMP$556$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2035:;
	boolean vr$1 = MATHISNAN_( NVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2037;
	boolean vr$2 = MATHISINF_( NVAL$1 );
	TMP$556$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2052;
	label$2037:;
	TMP$556$1 = (boolean)1ll;
	label$2052:;
	if( TMP$556$1 == (boolean)0ll ) goto label$2039;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2036;
		label$2039:;
	}
	if( NVAL$1 == __builtin_floor( NVAL$1 ) ) goto label$2041;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2036;
		label$2041:;
	}
	if( NVAL$1 <= 0x1.FEB3DD06766p+62 ) goto label$2043;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		goto label$2036;
		label$2043:;
	}
	if( NVAL$1 >= 0x1.p+1 ) goto label$2045;
	{
		fb$result$1 = 0x1.p+1;
		goto label$2036;
		label$2045:;
	}
	int64 CAND$1;
	CAND$1 = fb_D2L( NVAL$1 ) + 1ll;
	if( (CAND$1 & 1ll) != 0ll ) goto label$2047;
	{
		CAND$1 = CAND$1 + 1ll;
		label$2047:;
	}
	label$2048:;
	boolean vr$13 = MATHISPRIME_( (double)CAND$1 );
	if( (boolean)(vr$13 == 0ll) == (boolean)0ll ) goto label$2049;
	{
		if( CAND$1 <= 9200000000000000000ll ) goto label$2051;
		{
			double vr$15 = MATHNAN_(  );
			fb$result$1 = vr$15;
			goto label$2036;
			label$2051:;
		}
		CAND$1 = CAND$1 + 2ll;
	}
	goto label$2048;
	label$2049:;
	fb$result$1 = (double)CAND$1;
	goto label$2036;
	label$2036:;
	return fb$result$1;
}

double MATHMODPOW_( double BASEVAL$1, double EXPVAL$1, double MODVAL$1 )
{
	boolean TMP$557$1;
	boolean TMP$558$1;
	boolean TMP$559$1;
	int64 TMP$560$1;
	int64 TMP$561$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2053:;
	boolean vr$1 = MATHISNAN_( BASEVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2055;
	boolean vr$2 = MATHISINF_( BASEVAL$1 );
	TMP$557$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2088;
	label$2055:;
	TMP$557$1 = (boolean)1ll;
	label$2088:;
	if( TMP$557$1 == (boolean)0ll ) goto label$2057;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2054;
		label$2057:;
	}
	boolean vr$5 = MATHISNAN_( EXPVAL$1 );
	if( vr$5 != (boolean)0ll ) goto label$2058;
	boolean vr$6 = MATHISINF_( EXPVAL$1 );
	TMP$558$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$2089;
	label$2058:;
	TMP$558$1 = (boolean)1ll;
	label$2089:;
	if( TMP$558$1 == (boolean)0ll ) goto label$2060;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2054;
		label$2060:;
	}
	boolean vr$9 = MATHISNAN_( MODVAL$1 );
	if( vr$9 != (boolean)0ll ) goto label$2061;
	boolean vr$10 = MATHISINF_( MODVAL$1 );
	TMP$559$1 = (boolean)(vr$10 != (boolean)0ll);
	goto label$2090;
	label$2061:;
	TMP$559$1 = (boolean)1ll;
	label$2090:;
	if( TMP$559$1 == (boolean)0ll ) goto label$2063;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2054;
		label$2063:;
	}
	if( BASEVAL$1 == __builtin_floor( BASEVAL$1 ) ) goto label$2065;
	{
		double vr$14 = MATHNAN_(  );
		fb$result$1 = vr$14;
		goto label$2054;
		label$2065:;
	}
	if( EXPVAL$1 == __builtin_floor( EXPVAL$1 ) ) goto label$2067;
	{
		double vr$16 = MATHNAN_(  );
		fb$result$1 = vr$16;
		goto label$2054;
		label$2067:;
	}
	if( MODVAL$1 == __builtin_floor( MODVAL$1 ) ) goto label$2069;
	{
		double vr$18 = MATHNAN_(  );
		fb$result$1 = vr$18;
		goto label$2054;
		label$2069:;
	}
	if( __builtin_fabs( BASEVAL$1 ) <= 0x1.FEB3DD06766p+62 ) goto label$2071;
	{
		double vr$20 = MATHNAN_(  );
		fb$result$1 = vr$20;
		goto label$2054;
		label$2071:;
	}
	if( EXPVAL$1 > 0x1.FEB3DD06766p+62 ) goto label$2072;
	TMP$560$1 = (int64)-(EXPVAL$1 < 0x0p+0);
	goto label$2091;
	label$2072:;
	TMP$560$1 = -1ll;
	label$2091:;
	if( TMP$560$1 == 0ll ) goto label$2074;
	{
		double vr$22 = MATHNAN_(  );
		fb$result$1 = vr$22;
		goto label$2054;
		label$2074:;
	}
	if( MODVAL$1 > 0x1.FEB3DD06766p+62 ) goto label$2075;
	TMP$561$1 = (int64)-(MODVAL$1 <= 0x0p+0);
	goto label$2092;
	label$2075:;
	TMP$561$1 = -1ll;
	label$2092:;
	if( TMP$561$1 == 0ll ) goto label$2077;
	{
		double vr$24 = MATHNAN_(  );
		fb$result$1 = vr$24;
		goto label$2054;
		label$2077:;
	}
	int64 M$1;
	M$1 = fb_D2L( MODVAL$1 );
	int64 E$1;
	E$1 = fb_D2L( EXPVAL$1 );
	if( M$1 <= 3037000499ll ) goto label$2079;
	{
		double vr$27 = MATHNAN_(  );
		fb$result$1 = vr$27;
		goto label$2054;
		label$2079:;
	}
	if( M$1 != 1ll ) goto label$2081;
	{
		fb$result$1 = 0x0p+0;
		goto label$2054;
		label$2081:;
	}
	int64 B$1;
	B$1 = fb_D2L( BASEVAL$1 ) % M$1;
	if( B$1 >= 0ll ) goto label$2083;
	{
		B$1 = B$1 + M$1;
		label$2083:;
	}
	int64 RES$1;
	RES$1 = 1ll;
	label$2084:;
	if( E$1 <= 0ll ) goto label$2085;
	{
		if( (E$1 & 1ll) != 1ll ) goto label$2087;
		{
			RES$1 = (RES$1 * B$1) % M$1;
			label$2087:;
		}
		E$1 = E$1 >> (1ll & 63ll);
		B$1 = (B$1 * B$1) % M$1;
	}
	goto label$2084;
	label$2085:;
	fb$result$1 = (double)RES$1;
	goto label$2054;
	label$2054:;
	return fb$result$1;
}

double MATHTOTIENT_( double NVAL$1 )
{
	boolean TMP$562$1;
	int64 TMP$563$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2093:;
	boolean vr$1 = MATHISNAN_( NVAL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2095;
	boolean vr$2 = MATHISINF_( NVAL$1 );
	TMP$562$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2114;
	label$2095:;
	TMP$562$1 = (boolean)1ll;
	label$2114:;
	if( TMP$562$1 == (boolean)0ll ) goto label$2097;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2094;
		label$2097:;
	}
	if( NVAL$1 == __builtin_floor( NVAL$1 ) ) goto label$2099;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2094;
		label$2099:;
	}
	if( NVAL$1 < 0x1.p+0 ) goto label$2100;
	TMP$563$1 = (int64)-(NVAL$1 > 0x1.FEB3DD06766p+62);
	goto label$2115;
	label$2100:;
	TMP$563$1 = -1ll;
	label$2115:;
	if( TMP$563$1 == 0ll ) goto label$2102;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2094;
		label$2102:;
	}
	int64 N$1;
	N$1 = fb_D2L( NVAL$1 );
	if( N$1 != 1ll ) goto label$2104;
	{
		fb$result$1 = 0x1.p+0;
		goto label$2094;
		label$2104:;
	}
	int64 RES$1;
	RES$1 = N$1;
	int64 TEMP$1;
	TEMP$1 = N$1;
	int64 P$1;
	P$1 = 2ll;
	label$2105:;
	if( P$1 > (TEMP$1 / P$1) ) goto label$2106;
	{
		int64 TMP$564$2;
		if( (TEMP$1 % P$1) != 0ll ) goto label$2108;
		{
			label$2109:;
			if( (TEMP$1 % P$1) != 0ll ) goto label$2110;
			{
				TEMP$1 = TEMP$1 / P$1;
			}
			goto label$2109;
			label$2110:;
			RES$1 = RES$1 - (RES$1 / P$1);
		}
		label$2108:;
		label$2107:;
		if( P$1 != 2ll ) goto label$2111;
		TMP$564$2 = 1ll;
		goto label$2116;
		label$2111:;
		TMP$564$2 = 2ll;
		label$2116:;
		P$1 = P$1 + TMP$564$2;
	}
	goto label$2105;
	label$2106:;
	if( TEMP$1 <= 1ll ) goto label$2113;
	{
		RES$1 = RES$1 - (RES$1 / TEMP$1);
		label$2113:;
	}
	fb$result$1 = (double)RES$1;
	goto label$2094;
	label$2094:;
	return fb$result$1;
}

double MATHMODINV_( double ADBL$1, double MDBL$1 )
{
	boolean TMP$565$1;
	boolean TMP$566$1;
	int64 TMP$567$1;
	int64 TMP$568$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2117:;
	boolean vr$1 = MATHISNAN_( ADBL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2119;
	boolean vr$2 = MATHISINF_( ADBL$1 );
	TMP$565$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2143;
	label$2119:;
	TMP$565$1 = (boolean)1ll;
	label$2143:;
	if( TMP$565$1 == (boolean)0ll ) goto label$2121;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2118;
		label$2121:;
	}
	boolean vr$5 = MATHISNAN_( MDBL$1 );
	if( vr$5 != (boolean)0ll ) goto label$2122;
	boolean vr$6 = MATHISINF_( MDBL$1 );
	TMP$566$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$2144;
	label$2122:;
	TMP$566$1 = (boolean)1ll;
	label$2144:;
	if( TMP$566$1 == (boolean)0ll ) goto label$2124;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2118;
		label$2124:;
	}
	if( ADBL$1 != __builtin_floor( ADBL$1 ) ) goto label$2125;
	TMP$567$1 = (int64)-(MDBL$1 != __builtin_floor( MDBL$1 ));
	goto label$2145;
	label$2125:;
	TMP$567$1 = -1ll;
	label$2145:;
	if( TMP$567$1 == 0ll ) goto label$2127;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2118;
		label$2127:;
	}
	if( __builtin_fabs( ADBL$1 ) > 0x1.FEB3DD06766p+62 ) goto label$2128;
	TMP$568$1 = (int64)-(__builtin_fabs( MDBL$1 ) > 0x1.FEB3DD06766p+62);
	goto label$2146;
	label$2128:;
	TMP$568$1 = -1ll;
	label$2146:;
	if( TMP$568$1 == 0ll ) goto label$2130;
	{
		double vr$16 = MATHNAN_(  );
		fb$result$1 = vr$16;
		goto label$2118;
		label$2130:;
	}
	int64 M$1;
	M$1 = fb_D2L( MDBL$1 );
	if( M$1 > 1ll ) goto label$2132;
	{
		double vr$18 = MATHNAN_(  );
		fb$result$1 = vr$18;
		goto label$2118;
		label$2132:;
	}
	int64 A$1;
	A$1 = fb_D2L( ADBL$1 ) % M$1;
	if( A$1 >= 0ll ) goto label$2134;
	{
		A$1 = A$1 + M$1;
		label$2134:;
	}
	if( A$1 != 0ll ) goto label$2136;
	{
		double vr$22 = MATHNAN_(  );
		fb$result$1 = vr$22;
		goto label$2118;
		label$2136:;
	}
	int64 T$1;
	T$1 = 0ll;
	int64 NEWT$1;
	NEWT$1 = 1ll;
	int64 R$1;
	R$1 = M$1;
	int64 NEWR$1;
	NEWR$1 = A$1;
	label$2137:;
	if( NEWR$1 == 0ll ) goto label$2138;
	{
		int64 Q$2;
		Q$2 = R$1 / NEWR$1;
		int64 TMPT$2;
		TMPT$2 = T$1 - (Q$2 * NEWT$1);
		T$1 = NEWT$1;
		NEWT$1 = TMPT$2;
		int64 TMPR$2;
		TMPR$2 = R$1 - (Q$2 * NEWR$1);
		R$1 = NEWR$1;
		NEWR$1 = TMPR$2;
	}
	goto label$2137;
	label$2138:;
	if( R$1 <= 1ll ) goto label$2140;
	{
		double vr$28 = MATHNAN_(  );
		fb$result$1 = vr$28;
		goto label$2118;
		label$2140:;
	}
	T$1 = T$1 % M$1;
	if( T$1 >= 0ll ) goto label$2142;
	{
		T$1 = T$1 + M$1;
		label$2142:;
	}
	fb$result$1 = (double)T$1;
	goto label$2118;
	label$2118:;
	return fb$result$1;
}

double MATHFIB_( double NDBL$1 )
{
	boolean TMP$569$1;
	int64 TMP$570$1;
	int64 TMP$571$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2147:;
	boolean vr$1 = MATHISNAN_( NDBL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2149;
	boolean vr$2 = MATHISINF_( NDBL$1 );
	TMP$569$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2170;
	label$2149:;
	TMP$569$1 = (boolean)1ll;
	label$2170:;
	if( TMP$569$1 == (boolean)0ll ) goto label$2151;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2148;
		label$2151:;
	}
	if( NDBL$1 < 0x0p+0 ) goto label$2152;
	TMP$570$1 = (int64)-(NDBL$1 > 0x1.71p+10);
	goto label$2171;
	label$2152:;
	TMP$570$1 = -1ll;
	label$2171:;
	if( TMP$570$1 != 0ll ) goto label$2153;
	TMP$571$1 = (int64)-(NDBL$1 != __builtin_floor( NDBL$1 ));
	goto label$2172;
	label$2153:;
	TMP$571$1 = -1ll;
	label$2172:;
	if( TMP$571$1 == 0ll ) goto label$2155;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2148;
		label$2155:;
	}
	int64 N$1;
	N$1 = fb_D2L( NDBL$1 );
	if( N$1 != 0ll ) goto label$2157;
	{
		fb$result$1 = 0x0p+0;
		goto label$2148;
		label$2157:;
	}
	if( N$1 != 1ll ) goto label$2159;
	{
		fb$result$1 = 0x1.p+0;
		goto label$2148;
		label$2159:;
	}
	if( N$1 > 92ll ) goto label$2161;
	{
		int64 A$2;
		A$2 = 0ll;
		int64 B$2;
		B$2 = 1ll;
		int64 C$2;
		__builtin_memset( &C$2, 0, 8ll );
		{
			int64 I$3;
			I$3 = 2ll;
			int64 TMP$572$3;
			TMP$572$3 = N$1;
			goto label$2162;
			label$2165:;
			{
				C$2 = A$2 + B$2;
				A$2 = B$2;
				B$2 = C$2;
			}
			label$2163:;
			I$3 = I$3 + 1ll;
			label$2162:;
			if( I$3 <= TMP$572$3 ) goto label$2165;
			label$2164:;
		}
		fb$result$1 = (double)B$2;
		goto label$2148;
	}
	label$2161:;
	label$2160:;
	double DA$1;
	DA$1 = 0x0p+0;
	double DB$1;
	DB$1 = 0x1.p+0;
	double DC$1;
	__builtin_memset( &DC$1, 0, 8ll );
	{
		int64 I$2;
		I$2 = 2ll;
		int64 TMP$573$2;
		TMP$573$2 = N$1;
		goto label$2166;
		label$2169:;
		{
			DC$1 = DA$1 + DB$1;
			DA$1 = DB$1;
			DB$1 = DC$1;
		}
		label$2167:;
		I$2 = I$2 + 1ll;
		label$2166:;
		if( I$2 <= TMP$573$2 ) goto label$2169;
		label$2168:;
	}
	fb$result$1 = DB$1;
	goto label$2148;
	label$2148:;
	return fb$result$1;
}

int64 MATHPRIMEFACTORSRAW_( double NDBL$1, struct $7FBARRAYIdE* OUTFACTORS$1 )
{
	boolean TMP$574$1;
	int64 TMP$575$1;
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2173:;
	boolean vr$1 = MATHISNAN_( NDBL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2175;
	boolean vr$2 = MATHISINF_( NDBL$1 );
	TMP$574$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2191;
	label$2175:;
	TMP$574$1 = (boolean)1ll;
	label$2191:;
	if( TMP$574$1 == (boolean)0ll ) goto label$2177;
	{
		fb$result$1 = -1ll;
		goto label$2174;
		label$2177:;
	}
	if( NDBL$1 == __builtin_floor( NDBL$1 ) ) goto label$2179;
	{
		fb$result$1 = -1ll;
		goto label$2174;
		label$2179:;
	}
	if( NDBL$1 < 0x1.p+1 ) goto label$2180;
	TMP$575$1 = (int64)-(NDBL$1 > 0x1.FEB3DD06766p+62);
	goto label$2192;
	label$2180:;
	TMP$575$1 = -1ll;
	label$2192:;
	if( TMP$575$1 == 0ll ) goto label$2182;
	{
		fb$result$1 = -1ll;
		goto label$2174;
		label$2182:;
	}
	int64 N$1;
	N$1 = fb_D2L( NDBL$1 );
	int64 CNT$1;
	CNT$1 = 0ll;
	label$2183:;
	if( (N$1 & 1ll) != 0ll ) goto label$2184;
	{
		fb_ArrayRedimPresvEx( (struct $7FBARRAYIvE*)OUTFACTORS$1, 8ull, -1, 0, 1ull, 0ll, CNT$1 );
		*(double*)((CNT$1 << (3ll & 63ll)) + *(int64*)OUTFACTORS$1) = 0x1.p+1;
		CNT$1 = CNT$1 + 1ll;
		N$1 = N$1 / 2ll;
	}
	goto label$2183;
	label$2184:;
	int64 D$1;
	D$1 = 3ll;
	label$2185:;
	if( D$1 > (N$1 / D$1) ) goto label$2186;
	{
		label$2187:;
		if( (N$1 % D$1) != 0ll ) goto label$2188;
		{
			fb_ArrayRedimPresvEx( (struct $7FBARRAYIvE*)OUTFACTORS$1, 8ull, -1, 0, 1ull, 0ll, CNT$1 );
			*(double*)((CNT$1 << (3ll & 63ll)) + *(int64*)OUTFACTORS$1) = (double)D$1;
			CNT$1 = CNT$1 + 1ll;
			N$1 = N$1 / D$1;
		}
		goto label$2187;
		label$2188:;
		D$1 = D$1 + 2ll;
	}
	goto label$2185;
	label$2186:;
	if( N$1 <= 1ll ) goto label$2190;
	{
		fb_ArrayRedimPresvEx( (struct $7FBARRAYIvE*)OUTFACTORS$1, 8ull, -1, 0, 1ull, 0ll, CNT$1 );
		*(double*)((CNT$1 << (3ll & 63ll)) + *(int64*)OUTFACTORS$1) = (double)N$1;
		CNT$1 = CNT$1 + 1ll;
	}
	label$2190:;
	label$2189:;
	fb$result$1 = CNT$1;
	goto label$2174;
	label$2174:;
	return fb$result$1;
}

double MATHTRAPZUNIFORM_( double* YS$1, int64 CNT$1, double DX$1 )
{
	int64 TMP$576$1;
	boolean TMP$577$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2193:;
	if( YS$1 == (double*)0ull ) goto label$2195;
	TMP$576$1 = (int64)-(CNT$1 < 2ll);
	goto label$2205;
	label$2195:;
	TMP$576$1 = -1ll;
	label$2205:;
	if( TMP$576$1 == 0ll ) goto label$2197;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$2194;
		label$2197:;
	}
	boolean vr$3 = MATHISNAN_( DX$1 );
	if( vr$3 != (boolean)0ll ) goto label$2198;
	boolean vr$4 = MATHISINF_( DX$1 );
	TMP$577$1 = (boolean)(vr$4 != (boolean)0ll);
	goto label$2206;
	label$2198:;
	TMP$577$1 = (boolean)1ll;
	label$2206:;
	if( TMP$577$1 == (boolean)0ll ) goto label$2200;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2194;
		label$2200:;
	}
	double SUMA$1;
	SUMA$1 = (*YS$1 + *(double*)((uint8*)((uint8*)YS$1 + (CNT$1 << (3ll & 63ll))) + -8ll)) * 0x1.p-1;
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$578$2;
		TMP$578$2 = CNT$1 + -2ll;
		goto label$2201;
		label$2204:;
		{
			SUMA$1 = SUMA$1 + *(double*)((uint8*)YS$1 + (I$2 << (3ll & 63ll)));
		}
		label$2202:;
		I$2 = I$2 + 1ll;
		label$2201:;
		if( I$2 <= TMP$578$2 ) goto label$2204;
		label$2203:;
	}
	fb$result$1 = SUMA$1 * DX$1;
	goto label$2194;
	label$2194:;
	return fb$result$1;
}

double MATHTRAPZXY_( double* XS$1, double* YS$1, int64 CNT$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2207:;
	if( (((int64)-(XS$1 == (double*)0ull) | (int64)-(YS$1 == (double*)0ull)) | (int64)-(CNT$1 < 2ll)) == 0ll ) goto label$2210;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2208;
		label$2210:;
	}
	double SUMA$1;
	SUMA$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$579$2;
		TMP$579$2 = CNT$1 + -2ll;
		goto label$2211;
		label$2214:;
		{
			SUMA$1 = SUMA$1 + (((*(double*)((uint8*)YS$1 + (I$2 << (3ll & 63ll))) + *(double*)((uint8*)((uint8*)YS$1 + (I$2 << (3ll & 63ll))) + 8ll)) * (*(double*)((uint8*)((uint8*)XS$1 + (I$2 << (3ll & 63ll))) + 8ll) - *(double*)((uint8*)XS$1 + (I$2 << (3ll & 63ll))))) * 0x1.p-1);
		}
		label$2212:;
		I$2 = I$2 + 1ll;
		label$2211:;
		if( I$2 <= TMP$579$2 ) goto label$2214;
		label$2213:;
	}
	fb$result$1 = SUMA$1;
	goto label$2208;
	label$2208:;
	return fb$result$1;
}

double MATHLGAMMA_( double X$1 )
{
	int64 TMP$580$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2215:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 == (boolean)0ll ) goto label$2218;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$2216;
		label$2218:;
	}
	boolean vr$3 = MATHISINF_( X$1 );
	if( vr$3 == (boolean)0ll ) goto label$2220;
	{
		if( X$1 <= 0x0p+0 ) goto label$2222;
		{
			double vr$4 = MATHINF_(  );
			fb$result$1 = vr$4;
			goto label$2216;
			label$2222:;
		}
		double vr$5 = MATHNAN_(  );
		fb$result$1 = vr$5;
		goto label$2216;
	}
	label$2220:;
	label$2219:;
	if( X$1 > 0x0p+0 ) goto label$2223;
	TMP$580$1 = (int64)-(X$1 == __builtin_floor( X$1 ));
	goto label$2234;
	label$2223:;
	TMP$580$1 = 0ll;
	label$2234:;
	if( TMP$580$1 == 0ll ) goto label$2225;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2216;
		label$2225:;
	}
	static double C$1[9] = { 0x1.FFFFFFFFFF95p-1, 0x1.52429B6C30B05p+9, -0x1.3AC8E8ED4171Bp+10, 0x1.81A9661D3B4D8p+9, -0x1.613AE51A32F5Dp+7, 0x1.903C27F8B9C81p+3, -0x1.1BCB2992B2855p-3, 0x1.4F0514E4E324Fp-17, 0x1.435508F3FAEEFp-23 };
	static struct $8FBARRAY1IdE tmp$581$1 = { (double*)C$1, (double*)C$1, 72ll, 8ll, 1ll, 49ll, { { 9ll, 0ll, 8ll } } };
	if( X$1 >= 0x1.p-1 ) goto label$2227;
	{
		double SINPIX$2;
		SINPIX$2 = __builtin_fabs( __builtin_sin( (X$1 * 0x1.921FB54442D18p+1) ) );
		if( SINPIX$2 > 0x1.CD2B297D889BCp-54 ) goto label$2229;
		{
			double vr$12 = MATHNAN_(  );
			fb$result$1 = vr$12;
			goto label$2216;
			label$2229:;
		}
		double vr$16 = MATHLGAMMA_( 0x1.p+0 - X$1 );
		fb$result$1 = __builtin_log( (0x1.921FB54442D18p+1 / SINPIX$2) ) - vr$16;
		goto label$2216;
	}
	label$2227:;
	label$2226:;
	double Z$1;
	Z$1 = X$1 + -0x1.p+0;
	double ACC$1;
	ACC$1 = *(double*)C$1;
	{
		int64 I$2;
		I$2 = 1ll;
		label$2233:;
		{
			ACC$1 = ACC$1 + (*(double*)((int64)(double*)C$1 + (I$2 << (3ll & 63ll))) / (Z$1 + (double)I$2));
		}
		label$2231:;
		I$2 = I$2 + 1ll;
		label$2230:;
		if( I$2 <= 8ll ) goto label$2233;
		label$2232:;
	}
	double T$1;
	T$1 = Z$1 + 0x1.Ep+2;
	fb$result$1 = ((((Z$1 + 0x1.p-1) * __builtin_log( T$1 )) - T$1) + __builtin_log( ACC$1 )) + 0x1.D67F1C864BEB5p-1;
	goto label$2216;
	label$2216:;
	return fb$result$1;
}

double MATHGAMMA_( double X$1 )
{
	int64 TMP$582$1;
	int64 TMP$583$1;
	int64 TMP$584$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2235:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 == (boolean)0ll ) goto label$2238;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$2236;
		label$2238:;
	}
	boolean vr$3 = MATHISINF_( X$1 );
	if( vr$3 == (boolean)0ll ) goto label$2240;
	{
		if( X$1 <= 0x0p+0 ) goto label$2242;
		{
			double vr$4 = MATHINF_(  );
			fb$result$1 = vr$4;
			goto label$2236;
			label$2242:;
		}
		double vr$5 = MATHNAN_(  );
		fb$result$1 = vr$5;
		goto label$2236;
	}
	label$2240:;
	label$2239:;
	if( X$1 > 0x0p+0 ) goto label$2243;
	TMP$582$1 = (int64)-(X$1 == __builtin_floor( X$1 ));
	goto label$2258;
	label$2243:;
	TMP$582$1 = 0ll;
	label$2258:;
	if( TMP$582$1 == 0ll ) goto label$2245;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2236;
		label$2245:;
	}
	if( X$1 <= 0x1.573F7CED91687p+7 ) goto label$2247;
	{
		double vr$9 = MATHINF_(  );
		fb$result$1 = vr$9;
		goto label$2236;
		label$2247:;
	}
	if( X$1 != __builtin_floor( X$1 ) ) goto label$2248;
	TMP$583$1 = (int64)-(X$1 >= 0x1.p+0);
	goto label$2259;
	label$2248:;
	TMP$583$1 = 0ll;
	label$2259:;
	if( TMP$583$1 == 0ll ) goto label$2249;
	TMP$584$1 = (int64)-(X$1 <= 0x1.5p+4);
	goto label$2260;
	label$2249:;
	TMP$584$1 = 0ll;
	label$2260:;
	if( TMP$584$1 == 0ll ) goto label$2251;
	{
		double vr$14 = MATHFACT_( X$1 + -0x1.p+0 );
		fb$result$1 = vr$14;
		goto label$2236;
	}
	label$2251:;
	label$2250:;
	double LG$1;
	double vr$15 = MATHLGAMMA_( X$1 );
	LG$1 = vr$15;
	boolean vr$16 = MATHISINF_( LG$1 );
	if( vr$16 == (boolean)0ll ) goto label$2253;
	{
		double vr$17 = MATHNAN_(  );
		fb$result$1 = vr$17;
		goto label$2236;
		label$2253:;
	}
	double RES$1;
	RES$1 = __builtin_exp( LG$1 );
	if( X$1 >= 0x0p+0 ) goto label$2255;
	{
		int64 K$2;
		K$2 = fb_D2L( __builtin_floor( X$1 ) );
		if( (__builtin_llabs( K$2 ) & 1ll) != 1ll ) goto label$2257;
		{
			RES$1 = -RES$1;
			label$2257:;
		}
	}
	label$2255:;
	label$2254:;
	fb$result$1 = RES$1;
	goto label$2236;
	label$2236:;
	return fb$result$1;
}

double MATHERF_( double X$1 )
{
	double TMP$586$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2261:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 == (boolean)0ll ) goto label$2264;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$2262;
		label$2264:;
	}
	boolean vr$3 = MATHISINF_( X$1 );
	if( vr$3 == (boolean)0ll ) goto label$2266;
	{
		double TMP$585$2;
		if( X$1 <= 0x0p+0 ) goto label$2267;
		TMP$585$2 = 0x1.p+0;
		goto label$2273;
		label$2267:;
		TMP$585$2 = -0x1.p+0;
		label$2273:;
		fb$result$1 = TMP$585$2;
		goto label$2262;
		label$2266:;
	}
	if( X$1 != 0x0p+0 ) goto label$2269;
	{
		fb$result$1 = 0x0p+0;
		goto label$2262;
		label$2269:;
	}
	double SGNX$1;
	if( X$1 >= 0x0p+0 ) goto label$2270;
	TMP$586$1 = -0x1.p+0;
	goto label$2274;
	label$2270:;
	TMP$586$1 = 0x1.p+0;
	label$2274:;
	SGNX$1 = TMP$586$1;
	double AX$1;
	AX$1 = __builtin_fabs( X$1 );
	if( AX$1 <= 0x1.8p+2 ) goto label$2272;
	{
		fb$result$1 = SGNX$1;
		goto label$2262;
		label$2272:;
	}
	double T$1;
	T$1 = 0x1.p+0 / ((AX$1 * 0x1.4F740A93D7B8Cp-2) + 0x1.p+0);
	double POLY$1;
	POLY$1 = ((((((((T$1 * 0x1.0FB844255A12Dp+0) + -0x1.7401C57014C39p+0) * T$1) + 0x1.6BE1C55BAE157p+0) * T$1) + -0x1.23531CC3C1469p-2) * T$1) + 0x1.04F20C6EC5A7Ep-2) * T$1;
	double Y$1;
	Y$1 = -(POLY$1 * __builtin_exp( (-AX$1 * AX$1) )) + 0x1.p+0;
	fb$result$1 = SGNX$1 * Y$1;
	goto label$2262;
	label$2262:;
	return fb$result$1;
}

double MATHERFC_( double X$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2275:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 == (boolean)0ll ) goto label$2278;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$2276;
		label$2278:;
	}
	boolean vr$3 = MATHISINF_( X$1 );
	if( vr$3 == (boolean)0ll ) goto label$2280;
	{
		if( X$1 <= 0x0p+0 ) goto label$2282;
		{
			fb$result$1 = 0x0p+0;
			goto label$2276;
			label$2282:;
		}
		fb$result$1 = 0x1.p+1;
		goto label$2276;
	}
	label$2280:;
	label$2279:;
	if( X$1 >= 0x0p+0 ) goto label$2284;
	{
		double vr$5 = MATHERFC_( -X$1 );
		fb$result$1 = -vr$5 + 0x1.p+1;
		goto label$2276;
		label$2284:;
	}
	double T$1;
	T$1 = 0x1.p+0 / ((X$1 * 0x1.4F740A93D7B8Cp-2) + 0x1.p+0);
	double POLY$1;
	POLY$1 = ((((((((T$1 * 0x1.0FB844255A12Dp+0) + -0x1.7401C57014C39p+0) * T$1) + 0x1.6BE1C55BAE157p+0) * T$1) + -0x1.23531CC3C1469p-2) * T$1) + 0x1.04F20C6EC5A7Ep-2) * T$1;
	fb$result$1 = POLY$1 * __builtin_exp( (-X$1 * X$1) );
	goto label$2276;
	label$2276:;
	return fb$result$1;
}

double MATHNORMPDF_( double X$1, double MU$1, double SIGMA$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2285:;
	boolean vr$1 = MATHISINF_( X$1 );
	boolean vr$2 = MATHISINF_( MU$1 );
	boolean vr$4 = MATHISINF_( SIGMA$1 );
	if( (boolean)((boolean)(vr$1 | vr$2) | vr$4) == (boolean)0ll ) goto label$2288;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2286;
		label$2288:;
	}
	if( SIGMA$1 > 0x0p+0 ) goto label$2290;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		goto label$2286;
		label$2290:;
	}
	double Z$1;
	Z$1 = (X$1 - MU$1) / SIGMA$1;
	fb$result$1 = (0x1.9884533D43651p-2 / SIGMA$1) * __builtin_exp( ((Z$1 * Z$1) * -0x1.p-1) );
	goto label$2286;
	label$2286:;
	return fb$result$1;
}

double MATHNORMCDF_( double X$1, double MU$1, double SIGMA$1 )
{
	boolean TMP$587$1;
	boolean TMP$588$1;
	boolean TMP$589$1;
	boolean TMP$590$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2291:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 != (boolean)0ll ) goto label$2293;
	boolean vr$2 = MATHISNAN_( MU$1 );
	TMP$587$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2303;
	label$2293:;
	TMP$587$1 = (boolean)1ll;
	label$2303:;
	if( TMP$587$1 != (boolean)0ll ) goto label$2294;
	boolean vr$4 = MATHISNAN_( SIGMA$1 );
	TMP$588$1 = (boolean)(vr$4 != (boolean)0ll);
	goto label$2304;
	label$2294:;
	TMP$588$1 = (boolean)1ll;
	label$2304:;
	if( TMP$588$1 == (boolean)0ll ) goto label$2296;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2292;
		label$2296:;
	}
	boolean vr$7 = MATHISINF_( X$1 );
	if( vr$7 != (boolean)0ll ) goto label$2297;
	boolean vr$8 = MATHISINF_( MU$1 );
	TMP$589$1 = (boolean)(vr$8 != (boolean)0ll);
	goto label$2305;
	label$2297:;
	TMP$589$1 = (boolean)1ll;
	label$2305:;
	if( TMP$589$1 != (boolean)0ll ) goto label$2298;
	boolean vr$10 = MATHISINF_( SIGMA$1 );
	TMP$590$1 = (boolean)(vr$10 != (boolean)0ll);
	goto label$2306;
	label$2298:;
	TMP$590$1 = (boolean)1ll;
	label$2306:;
	if( TMP$590$1 == (boolean)0ll ) goto label$2300;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2292;
		label$2300:;
	}
	if( SIGMA$1 > 0x0p+0 ) goto label$2302;
	{
		double vr$13 = MATHNAN_(  );
		fb$result$1 = vr$13;
		goto label$2292;
		label$2302:;
	}
	double Z$1;
	Z$1 = (X$1 - MU$1) / SIGMA$1;
	double vr$18 = MATHERFC_( -Z$1 * 0x1.6A09E667F3BCDp-1 );
	fb$result$1 = vr$18 * 0x1.p-1;
	goto label$2292;
	label$2292:;
	return fb$result$1;
}

double MATHNORMINV_( double P$1, double MU$1, double SIGMA$1 )
{
	boolean TMP$591$1;
	boolean TMP$592$1;
	boolean TMP$593$1;
	boolean TMP$594$1;
	int64 TMP$595$1;
	int64 TMP$596$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2307:;
	boolean vr$1 = MATHISNAN_( P$1 );
	if( vr$1 != (boolean)0ll ) goto label$2309;
	boolean vr$2 = MATHISNAN_( MU$1 );
	TMP$591$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2324;
	label$2309:;
	TMP$591$1 = (boolean)1ll;
	label$2324:;
	if( TMP$591$1 != (boolean)0ll ) goto label$2310;
	boolean vr$4 = MATHISNAN_( SIGMA$1 );
	TMP$592$1 = (boolean)(vr$4 != (boolean)0ll);
	goto label$2325;
	label$2310:;
	TMP$592$1 = (boolean)1ll;
	label$2325:;
	if( TMP$592$1 == (boolean)0ll ) goto label$2312;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2308;
		label$2312:;
	}
	boolean vr$7 = MATHISINF_( P$1 );
	if( vr$7 != (boolean)0ll ) goto label$2313;
	boolean vr$8 = MATHISINF_( MU$1 );
	TMP$593$1 = (boolean)(vr$8 != (boolean)0ll);
	goto label$2326;
	label$2313:;
	TMP$593$1 = (boolean)1ll;
	label$2326:;
	if( TMP$593$1 != (boolean)0ll ) goto label$2314;
	boolean vr$10 = MATHISINF_( SIGMA$1 );
	TMP$594$1 = (boolean)(vr$10 != (boolean)0ll);
	goto label$2327;
	label$2314:;
	TMP$594$1 = (boolean)1ll;
	label$2327:;
	if( TMP$594$1 == (boolean)0ll ) goto label$2316;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2308;
		label$2316:;
	}
	if( SIGMA$1 <= 0x0p+0 ) goto label$2317;
	TMP$595$1 = (int64)-(P$1 <= 0x0p+0);
	goto label$2328;
	label$2317:;
	TMP$595$1 = -1ll;
	label$2328:;
	if( TMP$595$1 != 0ll ) goto label$2318;
	TMP$596$1 = (int64)-(P$1 >= 0x1.p+0);
	goto label$2329;
	label$2318:;
	TMP$596$1 = -1ll;
	label$2329:;
	if( TMP$596$1 == 0ll ) goto label$2320;
	{
		double vr$15 = MATHNAN_(  );
		fb$result$1 = vr$15;
		goto label$2308;
		label$2320:;
	}
	double Q$1;
	__builtin_memset( &Q$1, 0, 8ll );
	double R$1;
	__builtin_memset( &R$1, 0, 8ll );
	double Z$1;
	__builtin_memset( &Z$1, 0, 8ll );
	if( P$1 >= 0x1.8D4FDF3B645A2p-6 ) goto label$2322;
	{
		Q$1 = __builtin_sqrt( (__builtin_log( P$1 ) * -0x1.p+1) );
		Z$1 = ((((((((((Q$1 * -0x1.FE30D924ACFEp-8) + -0x1.4A224C0E881B8p-2) * Q$1) + -0x1.334C0C1701758p+1) * Q$1) + -0x1.465DA2C703A1Ap+1) * Q$1) + 0x1.17FA7F4EA4DC7p+2) * Q$1) + 0x1.7815C1E3FCFA2p+1) / ((((((((Q$1 * 0x1.FE2D857AC9FD4p-8) + 0x1.4A34D2B590364p-2) * Q$1) + 0x1.38FA27C8AE616p+1) * Q$1) + 0x1.E09076895B119p+1) * Q$1) + 0x1.p+0);
	}
	goto label$2321;
	label$2322:;
	if( P$1 > 0x1.F395810624DD3p-1 ) goto label$2323;
	{
		Q$1 = P$1 + -0x1.p-1;
		R$1 = Q$1 * Q$1;
		Z$1 = (((((((((((R$1 * -0x1.3D931BC1E0525p+5) + 0x1.B9E467034039Bp+7) * R$1) + -0x1.13EDB2DC53B99p+8) * R$1) + 0x1.14B72B40B401Bp+7) * R$1) + -0x1.EAA3034C08BCDp+4) * R$1) + 0x1.40D9320575479p+1) * Q$1) / ((((((((((R$1 * -0x1.B3CF0CE3004C4p+5) + 0x1.432BF2CF04277p+7) * R$1) + -0x1.3765E0B02D8D2p+7) * R$1) + 0x1.0B348B1A7E9BEp+6) * R$1) + -0x1.A8FB57E147826p+3) * R$1) + 0x1.p+0);
	}
	goto label$2321;
	label$2323:;
	{
		Q$1 = __builtin_sqrt( (__builtin_log( (0x1.p+0 - P$1) ) * -0x1.p+1) );
		Z$1 = -((((((((((Q$1 * -0x1.FE30D924ACFEp-8) + -0x1.4A224C0E881B8p-2) * Q$1) + -0x1.334C0C1701758p+1) * Q$1) + -0x1.465DA2C703A1Ap+1) * Q$1) + 0x1.17FA7F4EA4DC7p+2) * Q$1) + 0x1.7815C1E3FCFA2p+1) / ((((((((Q$1 * 0x1.FE2D857AC9FD4p-8) + 0x1.4A34D2B590364p-2) * Q$1) + 0x1.38FA27C8AE616p+1) * Q$1) + 0x1.E09076895B119p+1) * Q$1) + 0x1.p+0);
	}
	label$2321:;
	fb$result$1 = MU$1 + (SIGMA$1 * Z$1);
	goto label$2308;
	label$2308:;
	return fb$result$1;
}

double MATHLBETA_( double X$1, double Y$1 )
{
	boolean TMP$597$1;
	boolean TMP$598$1;
	int64 TMP$599$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2330:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 != (boolean)0ll ) goto label$2332;
	boolean vr$2 = MATHISNAN_( Y$1 );
	TMP$597$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2341;
	label$2332:;
	TMP$597$1 = (boolean)1ll;
	label$2341:;
	if( TMP$597$1 == (boolean)0ll ) goto label$2334;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2331;
		label$2334:;
	}
	boolean vr$5 = MATHISINF_( X$1 );
	if( vr$5 != (boolean)0ll ) goto label$2335;
	boolean vr$6 = MATHISINF_( Y$1 );
	TMP$598$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$2342;
	label$2335:;
	TMP$598$1 = (boolean)1ll;
	label$2342:;
	if( TMP$598$1 == (boolean)0ll ) goto label$2337;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2331;
		label$2337:;
	}
	if( X$1 <= 0x0p+0 ) goto label$2338;
	TMP$599$1 = (int64)-(Y$1 <= 0x0p+0);
	goto label$2343;
	label$2338:;
	TMP$599$1 = -1ll;
	label$2343:;
	if( TMP$599$1 == 0ll ) goto label$2340;
	{
		double vr$10 = MATHNAN_(  );
		fb$result$1 = vr$10;
		goto label$2331;
		label$2340:;
	}
	double vr$11 = MATHLGAMMA_( X$1 );
	double vr$12 = MATHLGAMMA_( Y$1 );
	double vr$15 = MATHLGAMMA_( X$1 + Y$1 );
	fb$result$1 = (vr$11 + vr$12) - vr$15;
	goto label$2331;
	label$2331:;
	return fb$result$1;
}

double MATHBETA_( double X$1, double Y$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2344:;
	double LB$1;
	double vr$1 = MATHLBETA_( X$1, Y$1 );
	LB$1 = vr$1;
	fb$result$1 = __builtin_exp( LB$1 );
	goto label$2345;
	label$2345:;
	return fb$result$1;
}

double MATHBINOMPDF_( double KDBL$1, double NDBL$1, double P$1 )
{
	boolean TMP$600$1;
	boolean TMP$601$1;
	boolean TMP$602$1;
	int64 TMP$603$1;
	int64 TMP$604$1;
	int64 TMP$605$1;
	int64 TMP$606$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2346:;
	boolean vr$1 = MATHISNAN_( KDBL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2348;
	boolean vr$2 = MATHISINF_( KDBL$1 );
	TMP$600$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2379;
	label$2348:;
	TMP$600$1 = (boolean)1ll;
	label$2379:;
	if( TMP$600$1 == (boolean)0ll ) goto label$2350;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2347;
		label$2350:;
	}
	boolean vr$5 = MATHISNAN_( NDBL$1 );
	if( vr$5 != (boolean)0ll ) goto label$2351;
	boolean vr$6 = MATHISINF_( NDBL$1 );
	TMP$601$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$2380;
	label$2351:;
	TMP$601$1 = (boolean)1ll;
	label$2380:;
	if( TMP$601$1 == (boolean)0ll ) goto label$2353;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2347;
		label$2353:;
	}
	boolean vr$9 = MATHISNAN_( P$1 );
	if( vr$9 != (boolean)0ll ) goto label$2354;
	boolean vr$10 = MATHISINF_( P$1 );
	TMP$602$1 = (boolean)(vr$10 != (boolean)0ll);
	goto label$2381;
	label$2354:;
	TMP$602$1 = (boolean)1ll;
	label$2381:;
	if( TMP$602$1 == (boolean)0ll ) goto label$2356;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2347;
		label$2356:;
	}
	if( KDBL$1 != __builtin_floor( KDBL$1 ) ) goto label$2357;
	TMP$603$1 = (int64)-(NDBL$1 != __builtin_floor( NDBL$1 ));
	goto label$2382;
	label$2357:;
	TMP$603$1 = -1ll;
	label$2382:;
	if( TMP$603$1 == 0ll ) goto label$2359;
	{
		double vr$16 = MATHNAN_(  );
		fb$result$1 = vr$16;
		goto label$2347;
		label$2359:;
	}
	if( KDBL$1 < 0x0p+0 ) goto label$2360;
	TMP$604$1 = (int64)-(NDBL$1 < 0x0p+0);
	goto label$2383;
	label$2360:;
	TMP$604$1 = -1ll;
	label$2383:;
	if( TMP$604$1 != 0ll ) goto label$2361;
	TMP$605$1 = (int64)-(KDBL$1 > NDBL$1);
	goto label$2384;
	label$2361:;
	TMP$605$1 = -1ll;
	label$2384:;
	if( TMP$605$1 == 0ll ) goto label$2363;
	{
		double vr$19 = MATHNAN_(  );
		fb$result$1 = vr$19;
		goto label$2347;
		label$2363:;
	}
	if( NDBL$1 <= 0x1.FEB3DD06766p+62 ) goto label$2365;
	{
		double vr$20 = MATHNAN_(  );
		fb$result$1 = vr$20;
		goto label$2347;
		label$2365:;
	}
	if( P$1 < 0x0p+0 ) goto label$2366;
	TMP$606$1 = (int64)-(P$1 > 0x1.p+0);
	goto label$2385;
	label$2366:;
	TMP$606$1 = -1ll;
	label$2385:;
	if( TMP$606$1 == 0ll ) goto label$2368;
	{
		double vr$22 = MATHNAN_(  );
		fb$result$1 = vr$22;
		goto label$2347;
		label$2368:;
	}
	int64 N$1;
	N$1 = fb_D2L( NDBL$1 );
	int64 K$1;
	K$1 = fb_D2L( KDBL$1 );
	if( P$1 != 0x0p+0 ) goto label$2370;
	{
		double TMP$607$2;
		if( K$1 != 0ll ) goto label$2371;
		TMP$607$2 = 0x1.p+0;
		goto label$2386;
		label$2371:;
		TMP$607$2 = 0x0p+0;
		label$2386:;
		fb$result$1 = TMP$607$2;
		goto label$2347;
		label$2370:;
	}
	if( P$1 != 0x1.p+0 ) goto label$2373;
	{
		double TMP$608$2;
		if( K$1 != N$1 ) goto label$2374;
		TMP$608$2 = 0x1.p+0;
		goto label$2387;
		label$2374:;
		TMP$608$2 = 0x0p+0;
		label$2387:;
		fb$result$1 = TMP$608$2;
		goto label$2347;
		label$2373:;
	}
	if( K$1 != 0ll ) goto label$2376;
	{
		double vr$27 = pow( 0x1.p+0 - P$1, (double)N$1 );
		fb$result$1 = vr$27;
		goto label$2347;
		label$2376:;
	}
	if( K$1 != N$1 ) goto label$2378;
	{
		double vr$29 = pow( P$1, (double)N$1 );
		fb$result$1 = vr$29;
		goto label$2347;
		label$2378:;
	}
	double LOGCOMB$1;
	double vr$32 = MATHLGAMMA_( (double)(N$1 + 1ll) );
	double vr$35 = MATHLGAMMA_( (double)(K$1 + 1ll) );
	double vr$40 = MATHLGAMMA_( (double)((N$1 - K$1) + 1ll) );
	LOGCOMB$1 = (vr$32 - vr$35) - vr$40;
	double LOGPROB$1;
	LOGPROB$1 = (LOGCOMB$1 + ((double)K$1 * __builtin_log( P$1 ))) + ((double)(N$1 - K$1) * __builtin_log( (0x1.p+0 - P$1) ));
	fb$result$1 = __builtin_exp( LOGPROB$1 );
	goto label$2347;
	label$2347:;
	return fb$result$1;
}

double MATHBINOMCDF_( double KDBL$1, double NDBL$1, double P$1 )
{
	boolean TMP$609$1;
	boolean TMP$610$1;
	boolean TMP$611$1;
	int64 TMP$612$1;
	int64 TMP$613$1;
	int64 TMP$614$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2388:;
	boolean vr$1 = MATHISNAN_( KDBL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2390;
	boolean vr$2 = MATHISINF_( KDBL$1 );
	TMP$609$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2418;
	label$2390:;
	TMP$609$1 = (boolean)1ll;
	label$2418:;
	if( TMP$609$1 == (boolean)0ll ) goto label$2392;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2389;
		label$2392:;
	}
	boolean vr$5 = MATHISNAN_( NDBL$1 );
	if( vr$5 != (boolean)0ll ) goto label$2393;
	boolean vr$6 = MATHISINF_( NDBL$1 );
	TMP$610$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$2419;
	label$2393:;
	TMP$610$1 = (boolean)1ll;
	label$2419:;
	if( TMP$610$1 == (boolean)0ll ) goto label$2395;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2389;
		label$2395:;
	}
	boolean vr$9 = MATHISNAN_( P$1 );
	if( vr$9 != (boolean)0ll ) goto label$2396;
	boolean vr$10 = MATHISINF_( P$1 );
	TMP$611$1 = (boolean)(vr$10 != (boolean)0ll);
	goto label$2420;
	label$2396:;
	TMP$611$1 = (boolean)1ll;
	label$2420:;
	if( TMP$611$1 == (boolean)0ll ) goto label$2398;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2389;
		label$2398:;
	}
	if( KDBL$1 != __builtin_floor( KDBL$1 ) ) goto label$2399;
	TMP$612$1 = (int64)-(NDBL$1 != __builtin_floor( NDBL$1 ));
	goto label$2421;
	label$2399:;
	TMP$612$1 = -1ll;
	label$2421:;
	if( TMP$612$1 == 0ll ) goto label$2401;
	{
		double vr$16 = MATHNAN_(  );
		fb$result$1 = vr$16;
		goto label$2389;
		label$2401:;
	}
	if( NDBL$1 < 0x0p+0 ) goto label$2402;
	TMP$613$1 = (int64)-(NDBL$1 > 0x1.FEB3DD06766p+62);
	goto label$2422;
	label$2402:;
	TMP$613$1 = -1ll;
	label$2422:;
	if( TMP$613$1 == 0ll ) goto label$2404;
	{
		double vr$18 = MATHNAN_(  );
		fb$result$1 = vr$18;
		goto label$2389;
		label$2404:;
	}
	if( P$1 < 0x0p+0 ) goto label$2405;
	TMP$614$1 = (int64)-(P$1 > 0x1.p+0);
	goto label$2423;
	label$2405:;
	TMP$614$1 = -1ll;
	label$2423:;
	if( TMP$614$1 == 0ll ) goto label$2407;
	{
		double vr$20 = MATHNAN_(  );
		fb$result$1 = vr$20;
		goto label$2389;
		label$2407:;
	}
	int64 N$1;
	N$1 = fb_D2L( NDBL$1 );
	int64 K$1;
	K$1 = fb_D2L( KDBL$1 );
	if( K$1 >= 0ll ) goto label$2409;
	{
		fb$result$1 = 0x0p+0;
		goto label$2389;
		label$2409:;
	}
	if( K$1 < N$1 ) goto label$2411;
	{
		fb$result$1 = 0x1.p+0;
		goto label$2389;
		label$2411:;
	}
	double ACC$1;
	ACC$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$615$2;
		TMP$615$2 = K$1;
		goto label$2412;
		label$2415:;
		{
			double vr$25 = MATHBINOMPDF_( (double)I$2, (double)N$1, P$1 );
			ACC$1 = ACC$1 + vr$25;
		}
		label$2413:;
		I$2 = I$2 + 1ll;
		label$2412:;
		if( I$2 <= TMP$615$2 ) goto label$2415;
		label$2414:;
	}
	if( ACC$1 <= 0x1.p+0 ) goto label$2417;
	{
		ACC$1 = 0x1.p+0;
		label$2417:;
	}
	fb$result$1 = ACC$1;
	goto label$2389;
	label$2389:;
	return fb$result$1;
}

double MATHPOISSPDF_( double KDBL$1, double LAM$1 )
{
	boolean TMP$616$1;
	boolean TMP$617$1;
	int64 TMP$618$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2424:;
	boolean vr$1 = MATHISNAN_( KDBL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2426;
	boolean vr$2 = MATHISINF_( KDBL$1 );
	TMP$616$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2444;
	label$2426:;
	TMP$616$1 = (boolean)1ll;
	label$2444:;
	if( TMP$616$1 == (boolean)0ll ) goto label$2428;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2425;
		label$2428:;
	}
	boolean vr$5 = MATHISNAN_( LAM$1 );
	if( vr$5 != (boolean)0ll ) goto label$2429;
	boolean vr$6 = MATHISINF_( LAM$1 );
	TMP$617$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$2445;
	label$2429:;
	TMP$617$1 = (boolean)1ll;
	label$2445:;
	if( TMP$617$1 == (boolean)0ll ) goto label$2431;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2425;
		label$2431:;
	}
	if( KDBL$1 == __builtin_floor( KDBL$1 ) ) goto label$2433;
	{
		double vr$10 = MATHNAN_(  );
		fb$result$1 = vr$10;
		goto label$2425;
		label$2433:;
	}
	if( KDBL$1 < 0x0p+0 ) goto label$2434;
	TMP$618$1 = (int64)-(KDBL$1 > 0x1.FEB3DD06766p+62);
	goto label$2446;
	label$2434:;
	TMP$618$1 = -1ll;
	label$2446:;
	if( TMP$618$1 == 0ll ) goto label$2436;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2425;
		label$2436:;
	}
	if( LAM$1 >= 0x0p+0 ) goto label$2438;
	{
		double vr$13 = MATHNAN_(  );
		fb$result$1 = vr$13;
		goto label$2425;
		label$2438:;
	}
	int64 K$1;
	K$1 = fb_D2L( KDBL$1 );
	if( LAM$1 != 0x0p+0 ) goto label$2440;
	{
		double TMP$619$2;
		if( K$1 != 0ll ) goto label$2441;
		TMP$619$2 = 0x1.p+0;
		goto label$2447;
		label$2441:;
		TMP$619$2 = 0x0p+0;
		label$2447:;
		fb$result$1 = TMP$619$2;
		goto label$2425;
		label$2440:;
	}
	if( K$1 != 0ll ) goto label$2443;
	{
		fb$result$1 = __builtin_exp( -LAM$1 );
		goto label$2425;
		label$2443:;
	}
	double LOGPROB$1;
	double vr$23 = MATHLGAMMA_( (double)(K$1 + 1ll) );
	LOGPROB$1 = (((double)K$1 * __builtin_log( LAM$1 )) - LAM$1) - vr$23;
	fb$result$1 = __builtin_exp( LOGPROB$1 );
	goto label$2425;
	label$2425:;
	return fb$result$1;
}

double MATHPOISSCDF_( double KDBL$1, double LAM$1 )
{
	boolean TMP$620$1;
	boolean TMP$621$1;
	int64 TMP$622$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2448:;
	boolean vr$1 = MATHISNAN_( KDBL$1 );
	if( vr$1 != (boolean)0ll ) goto label$2450;
	boolean vr$2 = MATHISINF_( KDBL$1 );
	TMP$620$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2469;
	label$2450:;
	TMP$620$1 = (boolean)1ll;
	label$2469:;
	if( TMP$620$1 == (boolean)0ll ) goto label$2452;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		goto label$2449;
		label$2452:;
	}
	boolean vr$5 = MATHISNAN_( LAM$1 );
	if( vr$5 != (boolean)0ll ) goto label$2453;
	boolean vr$6 = MATHISINF_( LAM$1 );
	TMP$621$1 = (boolean)(vr$6 != (boolean)0ll);
	goto label$2470;
	label$2453:;
	TMP$621$1 = (boolean)1ll;
	label$2470:;
	if( TMP$621$1 == (boolean)0ll ) goto label$2455;
	{
		double vr$8 = MATHNAN_(  );
		fb$result$1 = vr$8;
		goto label$2449;
		label$2455:;
	}
	if( KDBL$1 == __builtin_floor( KDBL$1 ) ) goto label$2457;
	{
		double vr$10 = MATHNAN_(  );
		fb$result$1 = vr$10;
		goto label$2449;
		label$2457:;
	}
	if( KDBL$1 < 0x0p+0 ) goto label$2458;
	TMP$622$1 = (int64)-(KDBL$1 > 0x1.FEB3DD06766p+62);
	goto label$2471;
	label$2458:;
	TMP$622$1 = -1ll;
	label$2471:;
	if( TMP$622$1 == 0ll ) goto label$2460;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2449;
		label$2460:;
	}
	if( LAM$1 >= 0x0p+0 ) goto label$2462;
	{
		double vr$13 = MATHNAN_(  );
		fb$result$1 = vr$13;
		goto label$2449;
		label$2462:;
	}
	int64 K$1;
	K$1 = fb_D2L( KDBL$1 );
	double ACC$1;
	ACC$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$623$2;
		TMP$623$2 = K$1;
		goto label$2463;
		label$2466:;
		{
			double vr$16 = MATHPOISSPDF_( (double)I$2, LAM$1 );
			ACC$1 = ACC$1 + vr$16;
		}
		label$2464:;
		I$2 = I$2 + 1ll;
		label$2463:;
		if( I$2 <= TMP$623$2 ) goto label$2466;
		label$2465:;
	}
	if( ACC$1 <= 0x1.p+0 ) goto label$2468;
	{
		ACC$1 = 0x1.p+0;
		label$2468:;
	}
	fb$result$1 = ACC$1;
	goto label$2449;
	label$2449:;
	return fb$result$1;
}

double MATHLERP_( double A$1, double B$1, double T$1 )
{
	boolean TMP$624$1;
	boolean TMP$625$1;
	boolean TMP$626$1;
	boolean TMP$627$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2472:;
	boolean vr$1 = MATHISNAN_( A$1 );
	if( vr$1 != (boolean)0ll ) goto label$2474;
	boolean vr$2 = MATHISNAN_( B$1 );
	TMP$624$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2482;
	label$2474:;
	TMP$624$1 = (boolean)1ll;
	label$2482:;
	if( TMP$624$1 != (boolean)0ll ) goto label$2475;
	boolean vr$4 = MATHISNAN_( T$1 );
	TMP$625$1 = (boolean)(vr$4 != (boolean)0ll);
	goto label$2483;
	label$2475:;
	TMP$625$1 = (boolean)1ll;
	label$2483:;
	if( TMP$625$1 == (boolean)0ll ) goto label$2477;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2473;
		label$2477:;
	}
	boolean vr$7 = MATHISINF_( A$1 );
	if( vr$7 != (boolean)0ll ) goto label$2478;
	boolean vr$8 = MATHISINF_( B$1 );
	TMP$626$1 = (boolean)(vr$8 != (boolean)0ll);
	goto label$2484;
	label$2478:;
	TMP$626$1 = (boolean)1ll;
	label$2484:;
	if( TMP$626$1 != (boolean)0ll ) goto label$2479;
	boolean vr$10 = MATHISINF_( T$1 );
	TMP$627$1 = (boolean)(vr$10 != (boolean)0ll);
	goto label$2485;
	label$2479:;
	TMP$627$1 = (boolean)1ll;
	label$2485:;
	if( TMP$627$1 == (boolean)0ll ) goto label$2481;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2473;
		label$2481:;
	}
	fb$result$1 = A$1 + (T$1 * (B$1 - A$1));
	goto label$2473;
	label$2473:;
	return fb$result$1;
}

double MATHCLAMP_( double X$1, double MINVAL$1, double MAXVAL$1 )
{
	boolean TMP$628$1;
	boolean TMP$629$1;
	boolean TMP$630$1;
	boolean TMP$631$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2486:;
	boolean vr$1 = MATHISNAN_( X$1 );
	if( vr$1 != (boolean)0ll ) goto label$2488;
	boolean vr$2 = MATHISNAN_( MINVAL$1 );
	TMP$628$1 = (boolean)(vr$2 != (boolean)0ll);
	goto label$2502;
	label$2488:;
	TMP$628$1 = (boolean)1ll;
	label$2502:;
	if( TMP$628$1 != (boolean)0ll ) goto label$2489;
	boolean vr$4 = MATHISNAN_( MAXVAL$1 );
	TMP$629$1 = (boolean)(vr$4 != (boolean)0ll);
	goto label$2503;
	label$2489:;
	TMP$629$1 = (boolean)1ll;
	label$2503:;
	if( TMP$629$1 == (boolean)0ll ) goto label$2491;
	{
		double vr$6 = MATHNAN_(  );
		fb$result$1 = vr$6;
		goto label$2487;
		label$2491:;
	}
	boolean vr$7 = MATHISINF_( X$1 );
	if( vr$7 != (boolean)0ll ) goto label$2492;
	boolean vr$8 = MATHISINF_( MINVAL$1 );
	TMP$630$1 = (boolean)(vr$8 != (boolean)0ll);
	goto label$2504;
	label$2492:;
	TMP$630$1 = (boolean)1ll;
	label$2504:;
	if( TMP$630$1 != (boolean)0ll ) goto label$2493;
	boolean vr$10 = MATHISINF_( MAXVAL$1 );
	TMP$631$1 = (boolean)(vr$10 != (boolean)0ll);
	goto label$2505;
	label$2493:;
	TMP$631$1 = (boolean)1ll;
	label$2505:;
	if( TMP$631$1 == (boolean)0ll ) goto label$2495;
	{
		double vr$12 = MATHNAN_(  );
		fb$result$1 = vr$12;
		goto label$2487;
		label$2495:;
	}
	if( MINVAL$1 <= MAXVAL$1 ) goto label$2497;
	{
		double vr$13 = MATHNAN_(  );
		fb$result$1 = vr$13;
		goto label$2487;
		label$2497:;
	}
	if( X$1 >= MINVAL$1 ) goto label$2499;
	{
		fb$result$1 = MINVAL$1;
		goto label$2487;
		label$2499:;
	}
	if( X$1 <= MAXVAL$1 ) goto label$2501;
	{
		fb$result$1 = MAXVAL$1;
		goto label$2487;
		label$2501:;
	}
	fb$result$1 = X$1;
	goto label$2487;
	label$2487:;
	return fb$result$1;
}

FBSTRING* CENCODE_( double RE$1, double IM$1 )
{
	FBSTRING TMP$633$1;
	FBSTRING TMP$634$1;
	FBSTRING TMP$635$1;
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$2506:;
	FBSTRING* vr$1 = fb_DoubleToStr( IM$1 );
	FBSTRING* vr$2 = fb_TRIM( (FBSTRING*)vr$1 );
	FBSTRING* vr$3 = fb_DoubleToStr( RE$1 );
	FBSTRING* vr$4 = fb_TRIM( (FBSTRING*)vr$3 );
	__builtin_memset( &TMP$633$1, 0, 24ll );
	FBSTRING* vr$7 = fb_StrConcat( &TMP$633$1, (void*)"CPLX:", 6ll, (void*)vr$4, -1ll );
	__builtin_memset( &TMP$634$1, 0, 24ll );
	FBSTRING* vr$10 = fb_StrConcat( &TMP$634$1, (void*)vr$7, -1ll, (void*)",", 2ll );
	__builtin_memset( &TMP$635$1, 0, 24ll );
	FBSTRING* vr$13 = fb_StrConcat( &TMP$635$1, (void*)vr$10, -1ll, (void*)vr$2, -1ll );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$13, -1ll, 0 );
	goto label$2507;
	label$2507:;
	FBSTRING* vr$16 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$16;
}

boolean CDECODE_( FBSTRING* RAWVAL$1, double* OUTRE$1, double* OUTIM$1 )
{
	boolean TMP$642$1;
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2535:;
	*OUTRE$1 = 0x0p+0;
	*OUTIM$1 = 0x0p+0;
	FBSTRING* vr$3 = fb_LEFT( (FBSTRING*)RAWVAL$1, 5ll );
	int32 vr$4 = fb_StrCompare( (void*)vr$3, -1ll, (void*)"CPLX:", 6ll );
	if( (int64)vr$4 == 0ll ) goto label$2538;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2536;
		label$2538:;
	}
	FBSTRING BODY$1;
	FBSTRING* vr$6 = fb_StrMid( (FBSTRING*)RAWVAL$1, 6ll, -1ll );
	fb_StrInit( (void*)&BODY$1, -1ll, (void*)vr$6, -1ll, 0 );
	int64 COMMAPOS$1;
	FBSTRING* vr$8 = fb_StrAllocTempDescZEx( (char*)",", 1ll );
	int64 vr$10 = fb_StrInstr( 1ll, (FBSTRING*)&BODY$1, (FBSTRING*)vr$8 );
	COMMAPOS$1 = vr$10;
	int64 vr$13 = fb_StrLen( (void*)&BODY$1, -1ll );
	if( ((int64)-(COMMAPOS$1 <= 1ll) | (int64)-(COMMAPOS$1 == vr$13)) == 0ll ) goto label$2540;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&BODY$1 );
		goto label$2536;
		label$2540:;
	}
	FBSTRING REPART$1;
	FBSTRING* vr$19 = fb_LEFT( (FBSTRING*)&BODY$1, COMMAPOS$1 + -1ll );
	fb_StrInit( (void*)&REPART$1, -1ll, (void*)vr$19, -1ll, 0 );
	FBSTRING IMPART$1;
	FBSTRING* vr$23 = fb_StrMid( (FBSTRING*)&BODY$1, COMMAPOS$1 + 1ll, -1ll );
	fb_StrInit( (void*)&IMPART$1, -1ll, (void*)vr$23, -1ll, 0 );
	boolean vr$26 = CISNUMERIC_( &REPART$1 );
	if( (boolean)(vr$26 == 0ll) != (boolean)0ll ) goto label$2541;
	boolean vr$29 = CISNUMERIC_( &IMPART$1 );
	TMP$642$1 = (boolean)((boolean)(vr$29 == 0ll) != (boolean)0ll);
	goto label$2544;
	label$2541:;
	TMP$642$1 = (boolean)1ll;
	label$2544:;
	if( TMP$642$1 == (boolean)0ll ) goto label$2543;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&IMPART$1 );
		fb_StrDelete( (FBSTRING*)&REPART$1 );
		fb_StrDelete( (FBSTRING*)&BODY$1 );
		goto label$2536;
		label$2543:;
	}
	double vr$36 = fb_VAL( (FBSTRING*)&REPART$1 );
	*OUTRE$1 = vr$36;
	double vr$39 = fb_VAL( (FBSTRING*)&IMPART$1 );
	*OUTIM$1 = vr$39;
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&IMPART$1 );
	fb_StrDelete( (FBSTRING*)&REPART$1 );
	fb_StrDelete( (FBSTRING*)&BODY$1 );
	goto label$2536;
	fb_StrDelete( (FBSTRING*)&IMPART$1 );
	fb_StrDelete( (FBSTRING*)&REPART$1 );
	fb_StrDelete( (FBSTRING*)&BODY$1 );
	label$2536:;
	return fb$result$1;
}

FBSTRING* CFORMAT_( double RE$1, double IM$1 )
{
	double TMP$643$1;
	double TMP$644$1;
	FBSTRING TMP$649$1;
	FBSTRING TMP$650$1;
	FBSTRING TMP$652$1;
	FBSTRING TMP$653$1;
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$2545:;
	double R$1;
	if( __builtin_fabs( RE$1 ) >= 0x1.203AF9EE75616p-50 ) goto label$2547;
	TMP$643$1 = 0x0p+0;
	goto label$2559;
	label$2547:;
	TMP$643$1 = RE$1;
	label$2559:;
	R$1 = TMP$643$1;
	double M$1;
	if( __builtin_fabs( IM$1 ) >= 0x1.203AF9EE75616p-50 ) goto label$2548;
	TMP$644$1 = 0x0p+0;
	goto label$2560;
	label$2548:;
	TMP$644$1 = IM$1;
	label$2560:;
	M$1 = TMP$644$1;
	if( M$1 != 0x0p+0 ) goto label$2550;
	{
		FBSTRING* vr$3 = fb_DoubleToStr( R$1 );
		FBSTRING* vr$4 = fb_TRIM( (FBSTRING*)vr$3 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$4, -1ll, 0 );
		goto label$2546;
		label$2550:;
	}
	FBSTRING IMSTR$1;
	__builtin_memset( &IMSTR$1, 0, 24ll );
	if( M$1 != 0x1.p+0 ) goto label$2552;
	{
		fb_StrAssign( (void*)&IMSTR$1, -1ll, (void*)"i", 2ll, 0 );
	}
	goto label$2551;
	label$2552:;
	if( M$1 != -0x1.p+0 ) goto label$2553;
	{
		fb_StrAssign( (void*)&IMSTR$1, -1ll, (void*)"-i", 3ll, 0 );
	}
	goto label$2551;
	label$2553:;
	{
		FBSTRING* vr$9 = fb_DoubleToStr( M$1 );
		FBSTRING* vr$10 = fb_TRIM( (FBSTRING*)vr$9 );
		fb_StrAssign( (void*)&IMSTR$1, -1ll, (void*)vr$10, -1ll, 0 );
		fb_StrConcatAssign( (void*)&IMSTR$1, -1ll, (void*)"i", 2ll, 0 );
	}
	label$2551:;
	if( R$1 != 0x0p+0 ) goto label$2555;
	{
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&IMSTR$1, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&IMSTR$1 );
		goto label$2546;
		label$2555:;
	}
	if( M$1 <= 0x0p+0 ) goto label$2557;
	{
		FBSTRING TMP$647$2;
		FBSTRING TMP$648$2;
		FBSTRING* vr$17 = fb_DoubleToStr( R$1 );
		FBSTRING* vr$18 = fb_TRIM( (FBSTRING*)vr$17 );
		__builtin_memset( &TMP$647$2, 0, 24ll );
		FBSTRING* vr$21 = fb_StrConcat( &TMP$647$2, (void*)vr$18, -1ll, (void*)" + ", 4ll );
		__builtin_memset( &TMP$648$2, 0, 24ll );
		FBSTRING* vr$24 = fb_StrConcat( &TMP$648$2, (void*)vr$21, -1ll, (void*)&IMSTR$1, -1ll );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$24, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&IMSTR$1 );
		goto label$2546;
		label$2557:;
	}
	double ABSIM$1;
	ABSIM$1 = __builtin_fabs( M$1 );
	FBSTRING ABSIMSTR$1;
	if( M$1 != -0x1.p+0 ) goto label$2558;
	fb_StrInit( (void*)&TMP$649$1, -1ll, (void*)"i", 2ll, 0 );
	goto label$2561;
	label$2558:;
	FBSTRING* vr$30 = fb_DoubleToStr( __builtin_fabs( ABSIM$1 ) );
	FBSTRING* vr$31 = fb_TRIM( (FBSTRING*)vr$30 );
	__builtin_memset( &TMP$650$1, 0, 24ll );
	FBSTRING* vr$34 = fb_StrConcat( &TMP$650$1, (void*)vr$31, -1ll, (void*)"i", 2ll );
	fb_StrInit( (void*)&TMP$649$1, -1ll, (void*)vr$34, -1ll, 0 );
	label$2561:;
	fb_StrInit( (void*)&ABSIMSTR$1, -1ll, (void*)&TMP$649$1, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&TMP$649$1 );
	FBSTRING* vr$40 = fb_DoubleToStr( R$1 );
	FBSTRING* vr$41 = fb_TRIM( (FBSTRING*)vr$40 );
	__builtin_memset( &TMP$652$1, 0, 24ll );
	FBSTRING* vr$44 = fb_StrConcat( &TMP$652$1, (void*)vr$41, -1ll, (void*)" - ", 4ll );
	__builtin_memset( &TMP$653$1, 0, 24ll );
	FBSTRING* vr$47 = fb_StrConcat( &TMP$653$1, (void*)vr$44, -1ll, (void*)&ABSIMSTR$1, -1ll );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$47, -1ll, 0 );
	fb_StrDelete( (FBSTRING*)&ABSIMSTR$1 );
	fb_StrDelete( (FBSTRING*)&IMSTR$1 );
	goto label$2546;
	fb_StrDelete( (FBSTRING*)&ABSIMSTR$1 );
	fb_StrDelete( (FBSTRING*)&IMSTR$1 );
	label$2546:;
	FBSTRING* vr$54 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$54;
}

double CABS_( double RE$1, double IM$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2562:;
	double A$1;
	A$1 = __builtin_fabs( RE$1 );
	double B$1;
	B$1 = __builtin_fabs( IM$1 );
	if( A$1 != 0x0p+0 ) goto label$2565;
	{
		fb$result$1 = B$1;
		goto label$2563;
		label$2565:;
	}
	if( B$1 != 0x0p+0 ) goto label$2567;
	{
		fb$result$1 = A$1;
		goto label$2563;
		label$2567:;
	}
	if( A$1 < B$1 ) goto label$2569;
	{
		double RATIO$2;
		RATIO$2 = B$1 / A$1;
		fb$result$1 = A$1 * __builtin_sqrt( ((RATIO$2 * RATIO$2) + 0x1.p+0) );
		goto label$2563;
	}
	goto label$2568;
	label$2569:;
	{
		double RATIO$2;
		RATIO$2 = A$1 / B$1;
		fb$result$1 = B$1 * __builtin_sqrt( ((RATIO$2 * RATIO$2) + 0x1.p+0) );
		goto label$2563;
	}
	label$2568:;
	label$2563:;
	return fb$result$1;
}

void CADD_( double R1$1, double I1$1, double R2$1, double I2$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2570:;
	*OUTRE$1 = R1$1 + R2$1;
	*OUTIM$1 = I1$1 + I2$1;
	label$2571:;
}

void CSUB_( double R1$1, double I1$1, double R2$1, double I2$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2572:;
	*OUTRE$1 = R1$1 - R2$1;
	*OUTIM$1 = I1$1 - I2$1;
	label$2573:;
}

void CMUL_( double R1$1, double I1$1, double R2$1, double I2$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2574:;
	*OUTRE$1 = (R1$1 * R2$1) - (I1$1 * I2$1);
	*OUTIM$1 = (R1$1 * I2$1) + (I1$1 * R2$1);
	label$2575:;
}

void CDIV_( double R1$1, double I1$1, double R2$1, double I2$1, double* OUTRE$1, double* OUTIM$1 )
{
	int64 TMP$654$1;
	label$2576:;
	*OUTRE$1 = 0x0p+0;
	*OUTIM$1 = 0x0p+0;
	if( R2$1 != 0x0p+0 ) goto label$2578;
	TMP$654$1 = (int64)-(I2$1 == 0x0p+0);
	goto label$2583;
	label$2578:;
	TMP$654$1 = 0ll;
	label$2583:;
	if( TMP$654$1 == 0ll ) goto label$2580;
	{
		FBSTRING TMP$656$2;
		__builtin_memset( &TMP$656$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$656$2, -1ll, (void*)"Division by zero in complex arithmetic", 39ll, 0 );
		EVALERROR_( &TMP$656$2 );
		fb_StrDelete( (FBSTRING*)&TMP$656$2 );
		*OUTRE$1 = 0x0p+0;
		*OUTIM$1 = 0x0p+0;
		goto label$2577;
	}
	label$2580:;
	label$2579:;
	if( __builtin_fabs( R2$1 ) < __builtin_fabs( I2$1 ) ) goto label$2582;
	{
		double RATIO$2;
		RATIO$2 = I2$1 / R2$1;
		double DENOM$2;
		DENOM$2 = R2$1 + (I2$1 * RATIO$2);
		*OUTRE$1 = (R1$1 + (I1$1 * RATIO$2)) / DENOM$2;
		*OUTIM$1 = (I1$1 - (R1$1 * RATIO$2)) / DENOM$2;
	}
	goto label$2581;
	label$2582:;
	{
		double RATIO$2;
		RATIO$2 = R2$1 / I2$1;
		double DENOM$2;
		DENOM$2 = I2$1 + (R2$1 * RATIO$2);
		*OUTRE$1 = ((R1$1 * RATIO$2) + I1$1) / DENOM$2;
		*OUTIM$1 = ((I1$1 * RATIO$2) - R1$1) / DENOM$2;
	}
	label$2581:;
	label$2577:;
}

void CPOW_( double R1$1, double I1$1, double R2$1, double I2$1, double* OUTRE$1, double* OUTIM$1 )
{
	int64 TMP$657$1;
	int64 TMP$660$1;
	int64 TMP$661$1;
	label$2584:;
	*OUTRE$1 = 0x0p+0;
	*OUTIM$1 = 0x0p+0;
	if( R1$1 != 0x0p+0 ) goto label$2586;
	TMP$657$1 = (int64)-(I1$1 == 0x0p+0);
	goto label$2605;
	label$2586:;
	TMP$657$1 = 0ll;
	label$2605:;
	if( TMP$657$1 == 0ll ) goto label$2588;
	{
		int64 TMP$658$2;
		double TMP$659$2;
		if( R2$1 != 0x0p+0 ) goto label$2589;
		TMP$658$2 = (int64)-(I2$1 == 0x0p+0);
		goto label$2606;
		label$2589:;
		TMP$658$2 = 0ll;
		label$2606:;
		if( TMP$658$2 == 0ll ) goto label$2590;
		TMP$659$2 = 0x1.p+0;
		goto label$2607;
		label$2590:;
		TMP$659$2 = 0x0p+0;
		label$2607:;
		*OUTRE$1 = TMP$659$2;
		*OUTIM$1 = 0x0p+0;
		goto label$2585;
	}
	label$2588:;
	label$2587:;
	if( I2$1 != 0x0p+0 ) goto label$2591;
	double vr$6 = fb_FIXDouble( R2$1 );
	TMP$660$1 = (int64)-(R2$1 == vr$6);
	goto label$2608;
	label$2591:;
	TMP$660$1 = 0ll;
	label$2608:;
	if( TMP$660$1 == 0ll ) goto label$2592;
	TMP$661$1 = (int64)-(__builtin_fabs( R2$1 ) <= 0x1.p+10);
	goto label$2609;
	label$2592:;
	TMP$661$1 = 0ll;
	label$2609:;
	if( TMP$661$1 == 0ll ) goto label$2594;
	{
		int64 N$2;
		N$2 = fb_D2L( R2$1 );
		boolean NEGEXP$2;
		NEGEXP$2 = (boolean)((int64)-(N$2 < 0ll) != 0ll);
		if( NEGEXP$2 == (boolean)0ll ) goto label$2596;
		{
			N$2 = -N$2;
			label$2596:;
		}
		double BASERE$2;
		BASERE$2 = R1$1;
		double BASEIM$2;
		BASEIM$2 = I1$1;
		double RESRE$2;
		RESRE$2 = 0x1.p+0;
		double RESIM$2;
		RESIM$2 = 0x0p+0;
		label$2597:;
		if( N$2 <= 0ll ) goto label$2598;
		{
			if( (N$2 & 1ll) == 0ll ) goto label$2600;
			{
				double TMPRE$4;
				TMPRE$4 = (RESRE$2 * BASERE$2) - (RESIM$2 * BASEIM$2);
				double TMPIM$4;
				TMPIM$4 = (RESRE$2 * BASEIM$2) + (RESIM$2 * BASERE$2);
				RESRE$2 = TMPRE$4;
				RESIM$2 = TMPIM$4;
			}
			label$2600:;
			label$2599:;
			N$2 = N$2 >> (1ll & 63ll);
			if( N$2 <= 0ll ) goto label$2602;
			{
				double BRE$4;
				BRE$4 = (BASERE$2 * BASERE$2) - (BASEIM$2 * BASEIM$2);
				double BIM$4;
				BIM$4 = (BASERE$2 * BASEIM$2) * 0x1.p+1;
				BASERE$2 = BRE$4;
				BASEIM$2 = BIM$4;
			}
			label$2602:;
			label$2601:;
		}
		goto label$2597;
		label$2598:;
		if( NEGEXP$2 == (boolean)0ll ) goto label$2604;
		{
			double INVRE$3;
			__builtin_memset( &INVRE$3, 0, 8ll );
			double INVIM$3;
			__builtin_memset( &INVIM$3, 0, 8ll );
			CDIV_( 0x1.p+0, 0x0p+0, RESRE$2, RESIM$2, &INVRE$3, &INVIM$3 );
			*OUTRE$1 = INVRE$3;
			*OUTIM$1 = INVIM$3;
		}
		goto label$2603;
		label$2604:;
		{
			*OUTRE$1 = RESRE$2;
			*OUTIM$1 = RESIM$2;
		}
		label$2603:;
		goto label$2585;
	}
	label$2594:;
	label$2593:;
	double LNRE$1;
	__builtin_memset( &LNRE$1, 0, 8ll );
	double LNIM$1;
	__builtin_memset( &LNIM$1, 0, 8ll );
	double PRODRE$1;
	__builtin_memset( &PRODRE$1, 0, 8ll );
	double PRODIM$1;
	__builtin_memset( &PRODIM$1, 0, 8ll );
	CLOG_( R1$1, I1$1, &LNRE$1, &LNIM$1 );
	CMUL_( R2$1, I2$1, LNRE$1, LNIM$1, &PRODRE$1, &PRODIM$1 );
	CEXP_( PRODRE$1, PRODIM$1, OUTRE$1, OUTIM$1 );
	label$2585:;
}

void CEXP_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2610:;
	double EA$1;
	EA$1 = __builtin_exp( RE$1 );
	*OUTRE$1 = EA$1 * __builtin_cos( IM$1 );
	*OUTIM$1 = EA$1 * __builtin_sin( IM$1 );
	label$2611:;
}

void CLOG_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	int64 TMP$662$1;
	label$2612:;
	if( RE$1 != 0x0p+0 ) goto label$2614;
	TMP$662$1 = (int64)-(IM$1 == 0x0p+0);
	goto label$2617;
	label$2614:;
	TMP$662$1 = 0ll;
	label$2617:;
	if( TMP$662$1 == 0ll ) goto label$2616;
	{
		FBSTRING TMP$664$2;
		double vr$1 = MATHINF_(  );
		*OUTRE$1 = -vr$1;
		*OUTIM$1 = 0x0p+0;
		__builtin_memset( &TMP$664$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$664$2, -1ll, (void*)"Domain error in CLOG(0)", 24ll, 0 );
		EVALERROR_( &TMP$664$2 );
		fb_StrDelete( (FBSTRING*)&TMP$664$2 );
		goto label$2613;
	}
	label$2616:;
	label$2615:;
	double vr$9 = CABS_( RE$1, IM$1 );
	*OUTRE$1 = __builtin_log( vr$9 );
	double vr$12 = atan2( IM$1, RE$1 );
	*OUTIM$1 = vr$12;
	label$2613:;
}

void CLOG10_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2618:;
	double LNRE$1;
	__builtin_memset( &LNRE$1, 0, 8ll );
	double LNIM$1;
	__builtin_memset( &LNIM$1, 0, 8ll );
	CLOG_( RE$1, IM$1, &LNRE$1, &LNIM$1 );
	*OUTRE$1 = LNRE$1 * 0x1.BCB7B1526E50Ep-2;
	*OUTIM$1 = LNIM$1 * 0x1.BCB7B1526E50Ep-2;
	label$2619:;
}

void CSQRT_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2620:;
	double MAG$1;
	double vr$0 = CABS_( RE$1, IM$1 );
	MAG$1 = vr$0;
	if( MAG$1 != 0x0p+0 ) goto label$2623;
	{
		*OUTRE$1 = 0x0p+0;
		*OUTIM$1 = 0x0p+0;
		goto label$2621;
	}
	label$2623:;
	label$2622:;
	if( RE$1 < 0x0p+0 ) goto label$2625;
	{
		double T$2;
		T$2 = __builtin_sqrt( ((MAG$1 + RE$1) * 0x1.p-1) );
		*OUTRE$1 = T$2;
		*OUTIM$1 = (IM$1 * 0x1.p-1) / T$2;
	}
	goto label$2624;
	label$2625:;
	{
		double TMP$665$2;
		double T$2;
		T$2 = __builtin_sqrt( ((MAG$1 - RE$1) * 0x1.p-1) );
		*OUTRE$1 = (__builtin_fabs( IM$1 ) * 0x1.p-1) / T$2;
		if( IM$1 < 0x0p+0 ) goto label$2626;
		TMP$665$2 = T$2;
		goto label$2627;
		label$2626:;
		TMP$665$2 = -T$2;
		label$2627:;
		*OUTIM$1 = TMP$665$2;
	}
	label$2624:;
	label$2621:;
}

void CSIN_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2628:;
	double EB$1;
	EB$1 = __builtin_exp( IM$1 );
	double EMB$1;
	EMB$1 = __builtin_exp( -IM$1 );
	*OUTRE$1 = (__builtin_sin( RE$1 ) * (EB$1 + EMB$1)) * 0x1.p-1;
	*OUTIM$1 = (__builtin_cos( RE$1 ) * (EB$1 - EMB$1)) * 0x1.p-1;
	label$2629:;
}

void CCOS_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2630:;
	double EB$1;
	EB$1 = __builtin_exp( IM$1 );
	double EMB$1;
	EMB$1 = __builtin_exp( -IM$1 );
	*OUTRE$1 = (__builtin_cos( RE$1 ) * (EB$1 + EMB$1)) * 0x1.p-1;
	*OUTIM$1 = (-(__builtin_sin( RE$1 )) * (EB$1 - EMB$1)) * 0x1.p-1;
	label$2631:;
}

void CTAN_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2632:;
	double SRE$1;
	__builtin_memset( &SRE$1, 0, 8ll );
	double SIM$1;
	__builtin_memset( &SIM$1, 0, 8ll );
	double CRE$1;
	__builtin_memset( &CRE$1, 0, 8ll );
	double CIM$1;
	__builtin_memset( &CIM$1, 0, 8ll );
	CSIN_( RE$1, IM$1, &SRE$1, &SIM$1 );
	CCOS_( RE$1, IM$1, &CRE$1, &CIM$1 );
	CDIV_( SRE$1, SIM$1, CRE$1, CIM$1, OUTRE$1, OUTIM$1 );
	label$2633:;
}

double MATHDEG_( double RADVAL$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2634:;
	boolean vr$1 = MATHISNAN_( RADVAL$1 );
	if( vr$1 == (boolean)0ll ) goto label$2637;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$2635;
		label$2637:;
	}
	fb$result$1 = RADVAL$1 * 0x1.CA5DC1A63C1F8p+5;
	goto label$2635;
	label$2635:;
	return fb$result$1;
}

double MATHRAD_( double DEGVAL$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2638:;
	boolean vr$1 = MATHISNAN_( DEGVAL$1 );
	if( vr$1 == (boolean)0ll ) goto label$2641;
	{
		double vr$2 = MATHNAN_(  );
		fb$result$1 = vr$2;
		goto label$2639;
		label$2641:;
	}
	fb$result$1 = DEGVAL$1 * 0x1.1DF46A2529D39p-6;
	goto label$2639;
	label$2639:;
	return fb$result$1;
}

void CSINH_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2642:;
	double EA$1;
	EA$1 = __builtin_exp( RE$1 );
	double EMA$1;
	EMA$1 = __builtin_exp( -RE$1 );
	*OUTRE$1 = ((EA$1 - EMA$1) * __builtin_cos( IM$1 )) * 0x1.p-1;
	*OUTIM$1 = ((EA$1 + EMA$1) * __builtin_sin( IM$1 )) * 0x1.p-1;
	label$2643:;
}

void CCOSH_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2644:;
	double EA$1;
	EA$1 = __builtin_exp( RE$1 );
	double EMA$1;
	EMA$1 = __builtin_exp( -RE$1 );
	*OUTRE$1 = ((EA$1 + EMA$1) * __builtin_cos( IM$1 )) * 0x1.p-1;
	*OUTIM$1 = ((EA$1 - EMA$1) * __builtin_sin( IM$1 )) * 0x1.p-1;
	label$2645:;
}

void CTANH_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2646:;
	double SHRE$1;
	__builtin_memset( &SHRE$1, 0, 8ll );
	double SHIM$1;
	__builtin_memset( &SHIM$1, 0, 8ll );
	double CHRE$1;
	__builtin_memset( &CHRE$1, 0, 8ll );
	double CHIM$1;
	__builtin_memset( &CHIM$1, 0, 8ll );
	CSINH_( RE$1, IM$1, &SHRE$1, &SHIM$1 );
	CCOSH_( RE$1, IM$1, &CHRE$1, &CHIM$1 );
	CDIV_( SHRE$1, SHIM$1, CHRE$1, CHIM$1, OUTRE$1, OUTIM$1 );
	label$2647:;
}

void CASIN_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2648:;
	double Z2RE$1;
	__builtin_memset( &Z2RE$1, 0, 8ll );
	double Z2IM$1;
	__builtin_memset( &Z2IM$1, 0, 8ll );
	CMUL_( RE$1, IM$1, RE$1, IM$1, &Z2RE$1, &Z2IM$1 );
	double SQRE$1;
	__builtin_memset( &SQRE$1, 0, 8ll );
	double SQIM$1;
	__builtin_memset( &SQIM$1, 0, 8ll );
	CSQRT_( 0x1.p+0 - Z2RE$1, -Z2IM$1, &SQRE$1, &SQIM$1 );
	double ARGRE$1;
	ARGRE$1 = -IM$1 + SQRE$1;
	double ARGIM$1;
	ARGIM$1 = RE$1 + SQIM$1;
	double LNRE$1;
	__builtin_memset( &LNRE$1, 0, 8ll );
	double LNIM$1;
	__builtin_memset( &LNIM$1, 0, 8ll );
	CLOG_( ARGRE$1, ARGIM$1, &LNRE$1, &LNIM$1 );
	*OUTRE$1 = LNIM$1;
	*OUTIM$1 = -LNRE$1;
	label$2649:;
}

void CACOS_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2650:;
	double ASRE$1;
	__builtin_memset( &ASRE$1, 0, 8ll );
	double ASIM$1;
	__builtin_memset( &ASIM$1, 0, 8ll );
	CASIN_( RE$1, IM$1, &ASRE$1, &ASIM$1 );
	*OUTRE$1 = 0x1.921FB54442D18p+0 - ASRE$1;
	*OUTIM$1 = -ASIM$1;
	label$2651:;
}

void CATAN_( double RE$1, double IM$1, double* OUTRE$1, double* OUTIM$1 )
{
	label$2652:;
	double QRE$1;
	__builtin_memset( &QRE$1, 0, 8ll );
	double QIM$1;
	__builtin_memset( &QIM$1, 0, 8ll );
	CDIV_( IM$1 + 0x1.p+0, -RE$1, 0x1.p+0 - IM$1, RE$1, &QRE$1, &QIM$1 );
	double LNRE$1;
	__builtin_memset( &LNRE$1, 0, 8ll );
	double LNIM$1;
	__builtin_memset( &LNIM$1, 0, 8ll );
	CLOG_( QRE$1, QIM$1, &LNRE$1, &LNIM$1 );
	*OUTRE$1 = LNIM$1 * -0x1.p-1;
	*OUTIM$1 = LNRE$1 * 0x1.p-1;
	label$2653:;
}

double CPOLAR_( double RE$1, double IM$1, int64 MODO$1 )
{
	double TMP$666$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2654:;
	if( MODO$1 != 1ll ) goto label$2656;
	double vr$1 = atan2( IM$1, RE$1 );
	TMP$666$1 = vr$1;
	goto label$2657;
	label$2656:;
	double vr$2 = CABS_( RE$1, IM$1 );
	TMP$666$1 = vr$2;
	label$2657:;
	fb$result$1 = TMP$666$1;
	goto label$2655;
	label$2655:;
	return fb$result$1;
}

int64 RGCD_( int64 A$1, int64 B$1 )
{
	int64 TMP$667$1;
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2658:;
	int64 X$1;
	X$1 = __builtin_llabs( A$1 );
	int64 Y$1;
	Y$1 = __builtin_llabs( B$1 );
	label$2660:;
	if( Y$1 == 0ll ) goto label$2661;
	{
		int64 R$2;
		R$2 = X$1 % Y$1;
		X$1 = Y$1;
		Y$1 = R$2;
	}
	goto label$2660;
	label$2661:;
	if( X$1 != 0ll ) goto label$2662;
	TMP$667$1 = 1ll;
	goto label$2663;
	label$2662:;
	TMP$667$1 = X$1;
	label$2663:;
	fb$result$1 = TMP$667$1;
	goto label$2659;
	label$2659:;
	return fb$result$1;
}

void RNORMALIZE_( int64* NUM$1, int64* DEN$1 )
{
	label$2664:;
	if( *(int64*)DEN$1 != 0ll ) goto label$2667;
	{
		FBSTRING TMP$669$2;
		__builtin_memset( &TMP$669$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$669$2, -1ll, (void*)"Division by zero in rational number (denominator = 0)", 54ll, 0 );
		EVALERROR_( &TMP$669$2 );
		fb_StrDelete( (FBSTRING*)&TMP$669$2 );
		*NUM$1 = 0ll;
		*DEN$1 = 1ll;
		goto label$2665;
	}
	label$2667:;
	label$2666:;
	if( *(int64*)NUM$1 != 0ll ) goto label$2669;
	{
		*DEN$1 = 1ll;
		goto label$2665;
		label$2669:;
	}
	if( *(int64*)DEN$1 >= 0ll ) goto label$2671;
	{
		if( *(int64*)NUM$1 != -9223372036854775808ull ) goto label$2673;
		{
			*NUM$1 = 9223372036854775807ll;
			*DEN$1 = 1ll;
			goto label$2665;
		}
		label$2673:;
		label$2672:;
		*NUM$1 = -(*(int64*)NUM$1);
		*DEN$1 = -(*(int64*)DEN$1);
	}
	label$2671:;
	label$2670:;
	int64 G$1;
	int64 vr$22 = RGCD_( __builtin_llabs( *(int64*)NUM$1 ), *DEN$1 );
	G$1 = vr$22;
	if( G$1 <= 1ll ) goto label$2675;
	{
		*NUM$1 = *(int64*)NUM$1 / G$1;
		*DEN$1 = *(int64*)DEN$1 / G$1;
		label$2675:;
	}
	label$2665:;
}

FBSTRING* RENCODE_( int64 NUM$1, int64 DEN$1 )
{
	FBSTRING TMP$673$1;
	FBSTRING TMP$674$1;
	FBSTRING TMP$675$1;
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$2676:;
	if( DEN$1 != 0ll ) goto label$2679;
	{
		FBSTRING TMP$671$2;
		__builtin_memset( &TMP$671$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$671$2, -1ll, (void*)"Cannot encode rational with zero denominator", 45ll, 0 );
		EVALERROR_( &TMP$671$2 );
		fb_StrDelete( (FBSTRING*)&TMP$671$2 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"", 1ll, 0 );
		goto label$2677;
	}
	label$2679:;
	label$2678:;
	int64 N$1;
	N$1 = NUM$1;
	int64 D$1;
	D$1 = DEN$1;
	RNORMALIZE_( &N$1, &D$1 );
	FBSTRING* vr$8 = fb_LongintToStr( D$1 );
	FBSTRING* vr$9 = fb_TRIM( (FBSTRING*)vr$8 );
	FBSTRING* vr$10 = fb_LongintToStr( N$1 );
	FBSTRING* vr$11 = fb_TRIM( (FBSTRING*)vr$10 );
	__builtin_memset( &TMP$673$1, 0, 24ll );
	FBSTRING* vr$14 = fb_StrConcat( &TMP$673$1, (void*)"RAT:", 5ll, (void*)vr$11, -1ll );
	__builtin_memset( &TMP$674$1, 0, 24ll );
	FBSTRING* vr$17 = fb_StrConcat( &TMP$674$1, (void*)vr$14, -1ll, (void*)"/", 2ll );
	__builtin_memset( &TMP$675$1, 0, 24ll );
	FBSTRING* vr$20 = fb_StrConcat( &TMP$675$1, (void*)vr$17, -1ll, (void*)vr$9, -1ll );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$20, -1ll, 0 );
	goto label$2677;
	label$2677:;
	FBSTRING* vr$23 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$23;
}

boolean RISINTEGER_( FBSTRING* S$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2680:;
	FBSTRING T$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)S$1 );
	fb_StrInit( (void*)&T$1, -1ll, (void*)vr$1, -1ll, 0 );
	int64 vr$4 = fb_StrLen( (void*)&T$1, -1ll );
	if( vr$4 != 0ll ) goto label$2683;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&T$1 );
		goto label$2681;
		label$2683:;
	}
	FBSTRING* vr$7 = fb_LEFT( (FBSTRING*)&T$1, 1ll );
	int32 vr$8 = fb_StrCompare( (void*)vr$7, -1ll, (void*)"-", 2ll );
	FBSTRING* vr$12 = fb_LEFT( (FBSTRING*)&T$1, 1ll );
	int32 vr$13 = fb_StrCompare( (void*)vr$12, -1ll, (void*)"+", 2ll );
	if( ((int64)-((int64)vr$8 == 0ll) | (int64)-((int64)vr$13 == 0ll)) == 0ll ) goto label$2685;
	{
		FBSTRING* vr$18 = fb_StrMid( (FBSTRING*)&T$1, 2ll, -1ll );
		fb_StrAssign( (void*)&T$1, -1ll, (void*)vr$18, -1ll, 0 );
		label$2685:;
	}
	int64 vr$21 = fb_StrLen( (void*)&T$1, -1ll );
	if( vr$21 != 0ll ) goto label$2687;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&T$1 );
		goto label$2681;
		label$2687:;
	}
	{
		int64 K$2;
		K$2 = 1ll;
		int64 TMP$676$2;
		int64 vr$24 = fb_StrLen( (void*)&T$1, -1ll );
		TMP$676$2 = vr$24;
		goto label$2688;
		label$2691:;
		{
			FBSTRING C$3;
			FBSTRING* vr$26 = fb_StrMid( (FBSTRING*)&T$1, K$2, 1ll );
			fb_StrInit( (void*)&C$3, -1ll, (void*)vr$26, -1ll, 0 );
			int32 vr$29 = fb_StrCompare( (void*)&C$3, -1ll, (void*)"0", 2ll );
			int32 vr$33 = fb_StrCompare( (void*)&C$3, -1ll, (void*)"9", 2ll );
			if( ((int64)-((int64)vr$29 < 0ll) | (int64)-((int64)vr$33 > 0ll)) == 0ll ) goto label$2693;
			{
				fb$result$1 = (boolean)0ll;
				fb_StrDelete( (FBSTRING*)&C$3 );
				fb_StrDelete( (FBSTRING*)&T$1 );
				goto label$2681;
				label$2693:;
			}
			fb_StrDelete( (FBSTRING*)&C$3 );
		}
		label$2689:;
		K$2 = K$2 + 1ll;
		label$2688:;
		if( K$2 <= TMP$676$2 ) goto label$2691;
		label$2690:;
	}
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&T$1 );
	goto label$2681;
	fb_StrDelete( (FBSTRING*)&T$1 );
	label$2681:;
	return fb$result$1;
}

boolean RDECODE_( FBSTRING* RAWVAL$1, int64* OUTNUM$1, int64* OUTDEN$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2694:;
	FBSTRING* vr$1 = fb_LEFT( (FBSTRING*)RAWVAL$1, 4ll );
	int32 vr$2 = fb_StrCompare( (void*)vr$1, -1ll, (void*)"RAT:", 5ll );
	if( (int64)vr$2 == 0ll ) goto label$2697;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2695;
		label$2697:;
	}
	FBSTRING BODY$1;
	FBSTRING* vr$4 = fb_StrMid( (FBSTRING*)RAWVAL$1, 5ll, -1ll );
	fb_StrInit( (void*)&BODY$1, -1ll, (void*)vr$4, -1ll, 0 );
	int64 SLASHPOS$1;
	FBSTRING* vr$6 = fb_StrAllocTempDescZEx( (char*)"/", 1ll );
	int64 vr$8 = fb_StrInstr( 1ll, (FBSTRING*)&BODY$1, (FBSTRING*)vr$6 );
	SLASHPOS$1 = vr$8;
	int64 vr$11 = fb_StrLen( (void*)&BODY$1, -1ll );
	if( ((int64)-(SLASHPOS$1 <= 1ll) | (int64)-(SLASHPOS$1 == vr$11)) == 0ll ) goto label$2699;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&BODY$1 );
		goto label$2695;
		label$2699:;
	}
	FBSTRING NUMPART$1;
	FBSTRING* vr$17 = fb_LEFT( (FBSTRING*)&BODY$1, SLASHPOS$1 + -1ll );
	fb_StrInit( (void*)&NUMPART$1, -1ll, (void*)vr$17, -1ll, 0 );
	FBSTRING DENPART$1;
	FBSTRING* vr$21 = fb_StrMid( (FBSTRING*)&BODY$1, SLASHPOS$1 + 1ll, -1ll );
	fb_StrInit( (void*)&DENPART$1, -1ll, (void*)vr$21, -1ll, 0 );
	boolean vr$24 = RISINTEGER_( &NUMPART$1 );
	boolean vr$26 = RISINTEGER_( &DENPART$1 );
	if( (boolean)((boolean)(vr$24 & vr$26) == 0ll) == (boolean)0ll ) goto label$2701;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&DENPART$1 );
		fb_StrDelete( (FBSTRING*)&NUMPART$1 );
		fb_StrDelete( (FBSTRING*)&BODY$1 );
		goto label$2695;
		label$2701:;
	}
	int64 vr$33 = fb_VALLNG( (FBSTRING*)&NUMPART$1 );
	*OUTNUM$1 = vr$33;
	int64 vr$36 = fb_VALLNG( (FBSTRING*)&DENPART$1 );
	*OUTDEN$1 = vr$36;
	if( *(int64*)OUTDEN$1 != 0ll ) goto label$2703;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&DENPART$1 );
		fb_StrDelete( (FBSTRING*)&NUMPART$1 );
		fb_StrDelete( (FBSTRING*)&BODY$1 );
		goto label$2695;
		label$2703:;
	}
	RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&DENPART$1 );
	fb_StrDelete( (FBSTRING*)&NUMPART$1 );
	fb_StrDelete( (FBSTRING*)&BODY$1 );
	goto label$2695;
	fb_StrDelete( (FBSTRING*)&DENPART$1 );
	fb_StrDelete( (FBSTRING*)&NUMPART$1 );
	fb_StrDelete( (FBSTRING*)&BODY$1 );
	label$2695:;
	return fb$result$1;
}

FBSTRING* RFORMAT_( int64 NUM$1, int64 DEN$1 )
{
	FBSTRING TMP$680$1;
	FBSTRING TMP$681$1;
	FBSTRING fb$result$1;
	__builtin_memset( &fb$result$1, 0, 24ll );
	label$2704:;
	int64 N$1;
	N$1 = NUM$1;
	int64 D$1;
	D$1 = DEN$1;
	if( D$1 != 0ll ) goto label$2707;
	{
		FBSTRING TMP$679$2;
		if( N$1 != 0ll ) goto label$2709;
		{
			fb_StrInit( (void*)&fb$result$1, -1ll, (void*)"0", 2ll, 0 );
			goto label$2705;
			label$2709:;
		}
		if( N$1 <= 0ll ) goto label$2710;
		fb_StrInit( (void*)&TMP$679$2, -1ll, (void*)"inf", 4ll, 0 );
		goto label$2713;
		label$2710:;
		fb_StrInit( (void*)&TMP$679$2, -1ll, (void*)"-inf", 5ll, 0 );
		label$2713:;
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)&TMP$679$2, -1ll, 0 );
		fb_StrDelete( (FBSTRING*)&TMP$679$2 );
		goto label$2705;
	}
	label$2707:;
	label$2706:;
	RNORMALIZE_( &N$1, &D$1 );
	if( D$1 != 1ll ) goto label$2712;
	{
		FBSTRING* vr$9 = fb_LongintToStr( N$1 );
		FBSTRING* vr$10 = fb_TRIM( (FBSTRING*)vr$9 );
		fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$10, -1ll, 0 );
		goto label$2705;
		label$2712:;
	}
	FBSTRING* vr$12 = fb_LongintToStr( D$1 );
	FBSTRING* vr$13 = fb_TRIM( (FBSTRING*)vr$12 );
	FBSTRING* vr$14 = fb_LongintToStr( N$1 );
	FBSTRING* vr$15 = fb_TRIM( (FBSTRING*)vr$14 );
	__builtin_memset( &TMP$680$1, 0, 24ll );
	FBSTRING* vr$18 = fb_StrConcat( &TMP$680$1, (void*)vr$15, -1ll, (void*)"/", 2ll );
	__builtin_memset( &TMP$681$1, 0, 24ll );
	FBSTRING* vr$21 = fb_StrConcat( &TMP$681$1, (void*)vr$18, -1ll, (void*)vr$13, -1ll );
	fb_StrInit( (void*)&fb$result$1, -1ll, (void*)vr$21, -1ll, 0 );
	goto label$2705;
	label$2705:;
	FBSTRING* vr$24 = fb_StrAllocTempResult( (FBSTRING*)&fb$result$1 );
	return vr$24;
}

void RFROMDOUBLE_( double X$1, int64* OUTNUM$1, int64* OUTDEN$1, double TOL$1 )
{
	boolean TMP$682$1;
	double TMP$684$1;
	int64 TMP$686$1;
	label$2714:;
	*OUTNUM$1 = 0ll;
	*OUTDEN$1 = 1ll;
	boolean vr$2 = MATHISNAN_( X$1 );
	if( vr$2 != (boolean)0ll ) goto label$2716;
	boolean vr$3 = MATHISINF_( X$1 );
	TMP$682$1 = (boolean)(vr$3 != (boolean)0ll);
	goto label$2753;
	label$2716:;
	TMP$682$1 = (boolean)1ll;
	label$2753:;
	if( TMP$682$1 == (boolean)0ll ) goto label$2718;
	{
		goto label$2715;
		label$2718:;
	}
	if( X$1 != 0x0p+0 ) goto label$2720;
	{
		goto label$2715;
		label$2720:;
	}
	boolean NEG$1;
	NEG$1 = (boolean)((int64)-(X$1 < 0x0p+0) != 0ll);
	double V$1;
	V$1 = __builtin_fabs( X$1 );
	double vr$8 = fb_FIXDouble( V$1 );
	if( V$1 != vr$8 ) goto label$2722;
	{
		int64 TMP$683$2;
		if( V$1 <= 0x1.FEB3DD06766p+62 ) goto label$2724;
		{
			goto label$2715;
			label$2724:;
		}
		if( NEG$1 == (boolean)0ll ) goto label$2725;
		TMP$683$2 = -fb_D2L( V$1 );
		goto label$2754;
		label$2725:;
		TMP$683$2 = fb_D2L( V$1 );
		label$2754:;
		*OUTNUM$1 = TMP$683$2;
		*OUTDEN$1 = 1ll;
		RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
		goto label$2715;
	}
	label$2722:;
	label$2721:;
	double EPSVAL$1;
	if( TOL$1 <= 0x0p+0 ) goto label$2726;
	TMP$684$1 = TOL$1;
	goto label$2755;
	label$2726:;
	TMP$684$1 = 0x1.19799812DEA11p-40;
	label$2755:;
	EPSVAL$1 = TMP$684$1;
	int64 H1$1;
	H1$1 = 1ll;
	int64 H2$1;
	H2$1 = 0ll;
	int64 K1$1;
	K1$1 = 0ll;
	int64 K2$1;
	K2$1 = 1ll;
	double B$1;
	B$1 = V$1;
	{
		int64 ITER$2;
		ITER$2 = 1ll;
		label$2730:;
		{
			double TMP$685$3;
			if( B$1 <= 0x1.F399B1438A1p+62 ) goto label$2732;
			{
				goto label$2729;
				label$2732:;
			}
			int64 A$3;
			double vr$14 = fb_FIXDouble( B$1 );
			A$3 = fb_D2L( vr$14 );
			if( H1$1 == 0ll ) goto label$2734;
			{
				if( __builtin_llabs( A$3 ) <= ((-(__builtin_llabs( H2$1 )) + 9223372036854775807ll) / __builtin_llabs( H1$1 )) ) goto label$2736;
				{
					goto label$2729;
					label$2736:;
				}
			}
			label$2734:;
			label$2733:;
			if( K1$1 == 0ll ) goto label$2738;
			{
				if( __builtin_llabs( A$3 ) <= ((-(__builtin_llabs( K2$1 )) + 9223372036854775807ll) / __builtin_llabs( K1$1 )) ) goto label$2740;
				{
					goto label$2729;
					label$2740:;
				}
			}
			label$2738:;
			label$2737:;
			int64 NEXTH$3;
			NEXTH$3 = (A$3 * H1$1) + H2$1;
			int64 NEXTK$3;
			NEXTK$3 = (A$3 * K1$1) + K2$1;
			if( NEXTK$3 > 0ll ) goto label$2742;
			{
				goto label$2729;
				label$2742:;
			}
			if( NEXTK$3 <= 1000000000ll ) goto label$2744;
			{
				goto label$2729;
				label$2744:;
			}
			H2$1 = H1$1;
			H1$1 = NEXTH$3;
			K2$1 = K1$1;
			K1$1 = NEXTK$3;
			double APPROX$3;
			APPROX$3 = (double)H1$1 / (double)K1$1;
			if( V$1 <= 0x1.p+0 ) goto label$2745;
			TMP$685$3 = V$1;
			goto label$2756;
			label$2745:;
			TMP$685$3 = 0x1.p+0;
			label$2756:;
			if( __builtin_fabs( (V$1 - APPROX$3) ) > (EPSVAL$1 * TMP$685$3) ) goto label$2747;
			{
				goto label$2729;
				label$2747:;
			}
			double REMPART$3;
			REMPART$3 = B$1 - (double)A$3;
			if( REMPART$3 > 0x1.203AF9EE75616p-50 ) goto label$2749;
			{
				goto label$2729;
				label$2749:;
			}
			B$1 = 0x1.p+0 / REMPART$3;
		}
		label$2728:;
		ITER$2 = ITER$2 + 1ll;
		label$2727:;
		if( ITER$2 <= 64ll ) goto label$2730;
		label$2729:;
	}
	if( K1$1 != 0ll ) goto label$2751;
	{
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2715;
		label$2751:;
	}
	if( NEG$1 == (boolean)0ll ) goto label$2752;
	TMP$686$1 = -H1$1;
	goto label$2757;
	label$2752:;
	TMP$686$1 = H1$1;
	label$2757:;
	*OUTNUM$1 = TMP$686$1;
	*OUTDEN$1 = K1$1;
	RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
	label$2715:;
}

boolean RVALID_( int64 NUM$1, int64 DEN$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2758:;
	fb$result$1 = (boolean)((int64)-(DEN$1 != 0ll) != 0ll);
	goto label$2759;
	label$2759:;
	return fb$result$1;
}

void RADD_( int64 P1$1, int64 Q1$1, int64 P2$1, int64 Q2$1, int64* OUTNUM$1, int64* OUTDEN$1 )
{
	label$2760:;
	if( ((int64)-(Q1$1 == 0ll) | (int64)-(Q2$1 == 0ll)) == 0ll ) goto label$2763;
	{
		FBSTRING TMP$688$2;
		__builtin_memset( &TMP$688$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$688$2, -1ll, (void*)"Division by zero in rational addition", 38ll, 0 );
		EVALERROR_( &TMP$688$2 );
		fb_StrDelete( (FBSTRING*)&TMP$688$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2761;
	}
	label$2763:;
	label$2762:;
	int64 G$1;
	int64 vr$9 = RGCD_( Q1$1, Q2$1 );
	G$1 = vr$9;
	int64 Q1RED$1;
	Q1RED$1 = Q1$1 / G$1;
	int64 Q2RED$1;
	Q2RED$1 = Q2$1 / G$1;
	*OUTNUM$1 = (P1$1 * Q2RED$1) + (P2$1 * Q1RED$1);
	*OUTDEN$1 = Q1RED$1 * Q2$1;
	RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
	label$2761:;
}

void RSUB_( int64 P1$1, int64 Q1$1, int64 P2$1, int64 Q2$1, int64* OUTNUM$1, int64* OUTDEN$1 )
{
	label$2764:;
	if( ((int64)-(Q1$1 == 0ll) | (int64)-(Q2$1 == 0ll)) == 0ll ) goto label$2767;
	{
		FBSTRING TMP$689$2;
		__builtin_memset( &TMP$689$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$689$2, -1ll, (void*)"Division by zero in rational addition", 38ll, 0 );
		EVALERROR_( &TMP$689$2 );
		fb_StrDelete( (FBSTRING*)&TMP$689$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2765;
	}
	label$2767:;
	label$2766:;
	int64 G$1;
	int64 vr$9 = RGCD_( Q1$1, Q2$1 );
	G$1 = vr$9;
	int64 Q1RED$1;
	Q1RED$1 = Q1$1 / G$1;
	int64 Q2RED$1;
	Q2RED$1 = Q2$1 / G$1;
	*OUTNUM$1 = (P1$1 * Q2RED$1) - (P2$1 * Q1RED$1);
	*OUTDEN$1 = Q1RED$1 * Q2$1;
	RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
	label$2765:;
}

void RMUL_( int64 P1$1, int64 Q1$1, int64 P2$1, int64 Q2$1, int64* OUTNUM$1, int64* OUTDEN$1 )
{
	label$2768:;
	if( ((int64)-(Q1$1 == 0ll) | (int64)-(Q2$1 == 0ll)) == 0ll ) goto label$2771;
	{
		FBSTRING TMP$690$2;
		__builtin_memset( &TMP$690$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$690$2, -1ll, (void*)"Division by zero in rational addition", 38ll, 0 );
		EVALERROR_( &TMP$690$2 );
		fb_StrDelete( (FBSTRING*)&TMP$690$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2769;
	}
	label$2771:;
	label$2770:;
	int64 G1$1;
	int64 vr$9 = RGCD_( P1$1, Q2$1 );
	G1$1 = vr$9;
	int64 G2$1;
	int64 vr$10 = RGCD_( P2$1, Q1$1 );
	G2$1 = vr$10;
	*OUTNUM$1 = (P1$1 / G1$1) * (P2$1 / G2$1);
	*OUTDEN$1 = (Q1$1 / G2$1) * (Q2$1 / G1$1);
	RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
	label$2769:;
}

void RDIV_( int64 P1$1, int64 Q1$1, int64 P2$1, int64 Q2$1, int64* OUTNUM$1, int64* OUTDEN$1 )
{
	label$2772:;
	if( ((int64)-(Q1$1 == 0ll) | (int64)-(Q2$1 == 0ll)) == 0ll ) goto label$2775;
	{
		FBSTRING TMP$691$2;
		__builtin_memset( &TMP$691$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$691$2, -1ll, (void*)"Division by zero in rational addition", 38ll, 0 );
		EVALERROR_( &TMP$691$2 );
		fb_StrDelete( (FBSTRING*)&TMP$691$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2773;
	}
	label$2775:;
	label$2774:;
	if( P2$1 != 0ll ) goto label$2777;
	{
		FBSTRING TMP$693$2;
		__builtin_memset( &TMP$693$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$693$2, -1ll, (void*)"Division by zero in rational arithmetic", 40ll, 0 );
		EVALERROR_( &TMP$693$2 );
		fb_StrDelete( (FBSTRING*)&TMP$693$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2773;
	}
	label$2777:;
	label$2776:;
	RMUL_( P1$1, Q1$1, Q2$1, P2$1, OUTNUM$1, OUTDEN$1 );
	label$2773:;
}

boolean RMULOVERFLOW_( int64 A$1, int64 B$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2778:;
	if( ((int64)-(A$1 == 0ll) | (int64)-(B$1 == 0ll)) == 0ll ) goto label$2781;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2779;
		label$2781:;
	}
	int64 ABSA$1;
	ABSA$1 = __builtin_llabs( A$1 );
	int64 ABSB$1;
	ABSB$1 = __builtin_llabs( B$1 );
	if( ABSA$1 <= (9223372036854775807ll / ABSB$1) ) goto label$2783;
	{
		fb$result$1 = (boolean)1ll;
		goto label$2779;
		label$2783:;
	}
	fb$result$1 = (boolean)0ll;
	goto label$2779;
	label$2779:;
	return fb$result$1;
}

void RPOW_( int64 P$1, int64 Q$1, int64 EXPVAL$1, int64* OUTNUM$1, int64* OUTDEN$1 )
{
	label$2784:;
	if( Q$1 != 0ll ) goto label$2787;
	{
		FBSTRING TMP$694$2;
		__builtin_memset( &TMP$694$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$694$2, -1ll, (void*)"Division by zero in rational addition", 38ll, 0 );
		EVALERROR_( &TMP$694$2 );
		fb_StrDelete( (FBSTRING*)&TMP$694$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2785;
	}
	label$2787:;
	label$2786:;
	if( EXPVAL$1 != 0ll ) goto label$2789;
	{
		*OUTNUM$1 = 1ll;
		*OUTDEN$1 = 1ll;
		goto label$2785;
	}
	label$2789:;
	label$2788:;
	int64 BASEN$1;
	BASEN$1 = P$1;
	int64 BASED$1;
	BASED$1 = Q$1;
	int64 E$1;
	E$1 = EXPVAL$1;
	if( E$1 >= 0ll ) goto label$2791;
	{
		if( BASEN$1 != 0ll ) goto label$2793;
		{
			FBSTRING TMP$696$3;
			__builtin_memset( &TMP$696$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$696$3, -1ll, (void*)"Division by zero in negative rational power", 44ll, 0 );
			EVALERROR_( &TMP$696$3 );
			fb_StrDelete( (FBSTRING*)&TMP$696$3 );
			*OUTNUM$1 = 0ll;
			*OUTDEN$1 = 1ll;
			goto label$2785;
		}
		label$2793:;
		label$2792:;
		{
			int64 TMP$697$3;
			TMP$697$3 = BASEN$1;
			BASEN$1 = BASED$1;
			BASED$1 = TMP$697$3;
		}
		E$1 = -E$1;
	}
	label$2791:;
	label$2790:;
	RNORMALIZE_( &BASEN$1, &BASED$1 );
	int64 RESN$1;
	RESN$1 = 1ll;
	int64 RESD$1;
	RESD$1 = 1ll;
	label$2794:;
	if( E$1 <= 0ll ) goto label$2795;
	{
		if( (E$1 & 1ll) == 0ll ) goto label$2797;
		{
			boolean vr$18 = RMULOVERFLOW_( RESN$1, BASEN$1 );
			boolean vr$19 = RMULOVERFLOW_( RESD$1, BASED$1 );
			if( (boolean)(vr$18 | vr$19) == (boolean)0ll ) goto label$2799;
			{
				FBSTRING TMP$699$4;
				__builtin_memset( &TMP$699$4, 0, 24ll );
				fb_StrAssign( (void*)&TMP$699$4, -1ll, (void*)"Rational power overflow", 24ll, 0 );
				EVALERROR_( &TMP$699$4 );
				fb_StrDelete( (FBSTRING*)&TMP$699$4 );
				*OUTNUM$1 = 0ll;
				*OUTDEN$1 = 1ll;
				goto label$2785;
			}
			label$2799:;
			label$2798:;
			RESN$1 = RESN$1 * BASEN$1;
			RESD$1 = RESD$1 * BASED$1;
		}
		label$2797:;
		label$2796:;
		E$1 = E$1 >> (1ll & 63ll);
		if( E$1 <= 0ll ) goto label$2801;
		{
			boolean vr$30 = RMULOVERFLOW_( BASEN$1, BASEN$1 );
			boolean vr$31 = RMULOVERFLOW_( BASED$1, BASED$1 );
			if( (boolean)(vr$30 | vr$31) == (boolean)0ll ) goto label$2803;
			{
				FBSTRING TMP$700$4;
				__builtin_memset( &TMP$700$4, 0, 24ll );
				fb_StrAssign( (void*)&TMP$700$4, -1ll, (void*)"Rational power overflow", 24ll, 0 );
				EVALERROR_( &TMP$700$4 );
				fb_StrDelete( (FBSTRING*)&TMP$700$4 );
				*OUTNUM$1 = 0ll;
				*OUTDEN$1 = 1ll;
				goto label$2785;
			}
			label$2803:;
			label$2802:;
			BASEN$1 = BASEN$1 * BASEN$1;
			BASED$1 = BASED$1 * BASED$1;
		}
		label$2801:;
		label$2800:;
	}
	goto label$2794;
	label$2795:;
	*OUTNUM$1 = RESN$1;
	*OUTDEN$1 = RESD$1;
	RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
	label$2785:;
}

void RMOD_( int64 P1$1, int64 Q1$1, int64 P2$1, int64 Q2$1, int64* OUTNUM$1, int64* OUTDEN$1 )
{
	label$2804:;
	if( ((int64)-(Q1$1 == 0ll) | (int64)-(Q2$1 == 0ll)) == 0ll ) goto label$2807;
	{
		FBSTRING TMP$701$2;
		__builtin_memset( &TMP$701$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$701$2, -1ll, (void*)"Division by zero in rational addition", 38ll, 0 );
		EVALERROR_( &TMP$701$2 );
		fb_StrDelete( (FBSTRING*)&TMP$701$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2805;
	}
	label$2807:;
	label$2806:;
	if( P2$1 != 0ll ) goto label$2809;
	{
		FBSTRING TMP$703$2;
		__builtin_memset( &TMP$703$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$703$2, -1ll, (void*)"Division by zero in rational modulo", 36ll, 0 );
		EVALERROR_( &TMP$703$2 );
		fb_StrDelete( (FBSTRING*)&TMP$703$2 );
		*OUTNUM$1 = 0ll;
		*OUTDEN$1 = 1ll;
		goto label$2805;
	}
	label$2809:;
	label$2808:;
	int64 G$1;
	int64 vr$15 = RGCD_( Q1$1, Q2$1 );
	G$1 = vr$15;
	int64 Q1RED$1;
	Q1RED$1 = Q1$1 / G$1;
	int64 Q2RED$1;
	Q2RED$1 = Q2$1 / G$1;
	int64 ASCALED$1;
	ASCALED$1 = P1$1 * Q2RED$1;
	int64 BSCALED$1;
	BSCALED$1 = P2$1 * Q1RED$1;
	*OUTNUM$1 = ASCALED$1 % BSCALED$1;
	*OUTDEN$1 = Q1RED$1 * Q2$1;
	RNORMALIZE_( OUTNUM$1, OUTDEN$1 );
	label$2805:;
}

struct $9DICTLISTT* DICTLISTNEW_( void )
{
	struct $9DICTLISTT* fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2810:;
	struct $9DICTLISTT* DL$1;
	void* vr$1 = calloc( 24ull, 1ull );
	DL$1 = (struct $9DICTLISTT*)vr$1;
	*(int64*)DL$1 = 0ll;
	*(int64*)((uint8*)DL$1 + 8ll) = 16ll;
	void* vr$6 = calloc( (uint64)(*(int64*)((uint8*)DL$1 + 8ll) << (5ll & 63ll)), 1ull );
	*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) = (struct $9DICTITEMT*)vr$6;
	fb$result$1 = DL$1;
	goto label$2811;
	label$2811:;
	return fb$result$1;
}

struct $9DICTITEMT* DICTFIND_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1 )
{
	struct $9DICTITEMT* fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2812:;
	if( DL$1 != (struct $9DICTLISTT*)0ull ) goto label$2815;
	{
		fb$result$1 = (struct $9DICTITEMT*)0ull;
		goto label$2813;
		label$2815:;
	}
	FBSTRING LOWNAME$1;
	FBSTRING* vr$1 = fb_TRIM( (FBSTRING*)DICTNAME$1 );
	FBSTRING* vr$2 = fb_StrLcase2( (FBSTRING*)vr$1, 0 );
	fb_StrInit( (void*)&LOWNAME$1, -1ll, (void*)vr$2, -1ll, 0 );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$704$2;
		TMP$704$2 = *(int64*)DL$1 + -1ll;
		goto label$2816;
		label$2819:;
		{
			int32 vr$11 = fb_StrCompare( (void*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$2 << (5ll & 63ll))), -1ll, (void*)&LOWNAME$1, -1ll );
			if( (int64)vr$11 != 0ll ) goto label$2821;
			{
				fb$result$1 = (struct $9DICTITEMT*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$2 << (5ll & 63ll)));
				fb_StrDelete( (FBSTRING*)&LOWNAME$1 );
				goto label$2813;
				label$2821:;
			}
		}
		label$2817:;
		I$2 = I$2 + 1ll;
		label$2816:;
		if( I$2 <= TMP$704$2 ) goto label$2819;
		label$2818:;
	}
	fb$result$1 = (struct $9DICTITEMT*)0ull;
	fb_StrDelete( (FBSTRING*)&LOWNAME$1 );
	goto label$2813;
	fb_StrDelete( (FBSTRING*)&LOWNAME$1 );
	label$2813:;
	return fb$result$1;
}

void DICTCREATE_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1 )
{
	label$2822:;
	if( DL$1 != (struct $9DICTLISTT*)0ull ) goto label$2825;
	{
		goto label$2823;
		label$2825:;
	}
	FBSTRING CLEANNAME$1;
	FBSTRING* vr$0 = fb_TRIM( (FBSTRING*)DICTNAME$1 );
	fb_StrInit( (void*)&CLEANNAME$1, -1ll, (void*)vr$0, -1ll, 0 );
	int64 vr$3 = fb_StrLen( (void*)&CLEANNAME$1, -1ll );
	if( vr$3 != 0ll ) goto label$2827;
	{
		FBSTRING TMP$706$2;
		__builtin_memset( &TMP$706$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$706$2, -1ll, (void*)"Dictionary name cannot be empty", 32ll, 0 );
		EVALERROR_( &TMP$706$2 );
		fb_StrDelete( (FBSTRING*)&TMP$706$2 );
		fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
		goto label$2823;
	}
	label$2827:;
	label$2826:;
	struct $9DICTITEMT* EXISTING$1;
	struct $9DICTITEMT* vr$10 = DICTFIND_( DL$1, &CLEANNAME$1 );
	EXISTING$1 = vr$10;
	if( EXISTING$1 == (struct $9DICTITEMT*)0ull ) goto label$2829;
	{
		if( *(struct $4MAPT**)((uint8*)EXISTING$1 + 24ll) == (struct $4MAPT*)0ull ) goto label$2831;
		{
			MAPDELETE_( *(struct $4MAPT**)((uint8*)EXISTING$1 + 24ll) );
			*(struct $4MAPT**)((uint8*)EXISTING$1 + 24ll) = (struct $4MAPT*)0ull;
		}
		label$2831:;
		label$2830:;
		struct $4MAPT* vr$14 = MAPNEW_(  );
		*(struct $4MAPT**)((uint8*)EXISTING$1 + 24ll) = vr$14;
		fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
		goto label$2823;
	}
	label$2829:;
	label$2828:;
	if( *(int64*)DL$1 < *(int64*)((uint8*)DL$1 + 8ll) ) goto label$2833;
	{
		int64 OLDCAP$2;
		OLDCAP$2 = *(int64*)((uint8*)DL$1 + 8ll);
		if( OLDCAP$2 > 0ll ) goto label$2835;
		{
			OLDCAP$2 = 16ll;
			label$2835:;
		}
		int64 NEWCAP$2;
		NEWCAP$2 = OLDCAP$2 << (1ll & 63ll);
		struct $9DICTITEMT* NEWBUF$2;
		void* vr$22 = calloc( (uint64)(NEWCAP$2 << (5ll & 63ll)), 1ull );
		NEWBUF$2 = (struct $9DICTITEMT*)vr$22;
		if( NEWBUF$2 != (struct $9DICTITEMT*)0ull ) goto label$2837;
		{
			FBSTRING TMP$708$3;
			__builtin_memset( &TMP$708$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$708$3, -1ll, (void*)"Out of memory expanding dictionary list", 40ll, 0 );
			EVALERROR_( &TMP$708$3 );
			fb_StrDelete( (FBSTRING*)&TMP$708$3 );
			fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
			goto label$2823;
		}
		label$2837:;
		label$2836:;
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$709$3;
			TMP$709$3 = OLDCAP$2 + -1ll;
			goto label$2838;
			label$2841:;
			{
				fb_StrAssign( (void*)((uint8*)NEWBUF$2 + (I$3 << (5ll & 63ll))), -1ll, (void*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))), -1ll, 0 );
				*(struct $4MAPT**)((uint8*)((uint8*)NEWBUF$2 + (I$3 << (5ll & 63ll))) + 24ll) = *(struct $4MAPT**)((uint8*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))) + 24ll);
				fb_StrAssign( (void*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))), -1ll, (void*)"", 1ll, 0 );
				*(struct $4MAPT**)((uint8*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))) + 24ll) = (struct $4MAPT*)0ull;
			}
			label$2839:;
			I$3 = I$3 + 1ll;
			label$2838:;
			if( I$3 <= TMP$709$3 ) goto label$2841;
			label$2840:;
		}
		if( *(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) == (struct $9DICTITEMT*)0ull ) goto label$2843;
		{
			free( *(void**)((uint8*)DL$1 + 16ll) );
			label$2843:;
		}
		*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) = NEWBUF$2;
		*(int64*)((uint8*)DL$1 + 8ll) = NEWCAP$2;
	}
	label$2833:;
	label$2832:;
	fb_StrAssign( (void*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (*(int64*)DL$1 << (5ll & 63ll))), -1ll, (void*)&CLEANNAME$1, -1ll, 0 );
	struct $4MAPT* vr$59 = MAPNEW_(  );
	*(struct $4MAPT**)((uint8*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (*(int64*)DL$1 << (5ll & 63ll))) + 24ll) = vr$59;
	*(int64*)DL$1 = *(int64*)DL$1 + 1ll;
	fb_StrDelete( (FBSTRING*)&CLEANNAME$1 );
	label$2823:;
}

void DICTLISTDELETE_( struct $9DICTLISTT* DL$1 )
{
	label$2844:;
	if( DL$1 != (struct $9DICTLISTT*)0ull ) goto label$2847;
	{
		goto label$2845;
		label$2847:;
	}
	if( *(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) == (struct $9DICTITEMT*)0ull ) goto label$2849;
	{
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$710$3;
			TMP$710$3 = *(int64*)DL$1 + -1ll;
			goto label$2850;
			label$2853:;
			{
				fb_StrAssign( (void*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))), -1ll, (void*)"", 1ll, 0 );
				if( *(struct $4MAPT**)((uint8*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))) + 24ll) == (struct $4MAPT*)0ull ) goto label$2855;
				{
					MAPDELETE_( *(struct $4MAPT**)((uint8*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))) + 24ll) );
					*(struct $4MAPT**)((uint8*)((uint8*)*(struct $9DICTITEMT**)((uint8*)DL$1 + 16ll) + (I$3 << (5ll & 63ll))) + 24ll) = (struct $4MAPT*)0ull;
				}
				label$2855:;
				label$2854:;
			}
			label$2851:;
			I$3 = I$3 + 1ll;
			label$2850:;
			if( I$3 <= TMP$710$3 ) goto label$2853;
			label$2852:;
		}
		free( *(void**)((uint8*)DL$1 + 16ll) );
	}
	label$2849:;
	label$2848:;
	free( (void*)DL$1 );
	label$2845:;
}

int64 DICTLEN_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2856:;
	struct $9DICTITEMT* D$1;
	struct $9DICTITEMT* vr$1 = DICTFIND_( DL$1, DICTNAME$1 );
	D$1 = vr$1;
	if( D$1 != (struct $9DICTITEMT*)0ull ) goto label$2859;
	{
		FBSTRING TMP$712$2;
		FBSTRING TMP$713$2;
		__builtin_memset( &TMP$713$2, 0, 24ll );
		__builtin_memset( &TMP$712$2, 0, 24ll );
		FBSTRING* vr$5 = fb_StrConcat( &TMP$712$2, (void*)"Dictionary not defined in DLEN: ", 33ll, (void*)DICTNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$713$2, -1ll, (void*)vr$5, -1ll, 0 );
		EVALERROR_( &TMP$713$2 );
		fb_StrDelete( (FBSTRING*)&TMP$713$2 );
		fb$result$1 = 0ll;
		goto label$2857;
	}
	label$2859:;
	label$2858:;
	if( *(struct $4MAPT**)((uint8*)D$1 + 24ll) != (struct $4MAPT*)0ull ) goto label$2861;
	{
		fb$result$1 = 0ll;
		goto label$2857;
		label$2861:;
	}
	fb$result$1 = *(int64*)((uint8*)*(struct $4MAPT**)((uint8*)D$1 + 24ll) + 16ll);
	goto label$2857;
	label$2857:;
	return fb$result$1;
}

boolean DICTHASKEY_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1, FBSTRING* KEY$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2862:;
	struct $9DICTITEMT* D$1;
	struct $9DICTITEMT* vr$1 = DICTFIND_( DL$1, DICTNAME$1 );
	D$1 = vr$1;
	if( ((int64)-(D$1 == (struct $9DICTITEMT*)0ull) | (int64)-(*(struct $4MAPT**)((uint8*)D$1 + 24ll) == (struct $4MAPT*)0ull)) == 0ll ) goto label$2865;
	{
		fb$result$1 = (boolean)0ll;
		goto label$2863;
		label$2865:;
	}
	boolean vr$7 = MAPHASKEY_( *(struct $4MAPT**)((uint8*)D$1 + 24ll), KEY$1 );
	fb$result$1 = vr$7;
	goto label$2863;
	label$2863:;
	return fb$result$1;
}

void DICTDELKEY_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1, FBSTRING* KEY$1 )
{
	label$2866:;
	struct $9DICTITEMT* D$1;
	struct $9DICTITEMT* vr$0 = DICTFIND_( DL$1, DICTNAME$1 );
	D$1 = vr$0;
	if( ((int64)-(D$1 == (struct $9DICTITEMT*)0ull) | (int64)-(*(struct $4MAPT**)((uint8*)D$1 + 24ll) == (struct $4MAPT*)0ull)) == 0ll ) goto label$2869;
	{
		FBSTRING TMP$715$2;
		FBSTRING TMP$716$2;
		__builtin_memset( &TMP$716$2, 0, 24ll );
		__builtin_memset( &TMP$715$2, 0, 24ll );
		FBSTRING* vr$8 = fb_StrConcat( &TMP$715$2, (void*)"Dictionary not defined in DDEL: ", 33ll, (void*)DICTNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$716$2, -1ll, (void*)vr$8, -1ll, 0 );
		EVALERROR_( &TMP$716$2 );
		fb_StrDelete( (FBSTRING*)&TMP$716$2 );
		goto label$2867;
	}
	label$2869:;
	label$2868:;
	struct $4MAPT* M$1;
	M$1 = *(struct $4MAPT**)((uint8*)D$1 + 24ll);
	if( ((int64)-(*(int64*)((uint8*)M$1 + 8ll) <= 0ll) | (int64)-(*(int64*)((uint8*)M$1 + 16ll) <= 0ll)) == 0ll ) goto label$2871;
	{
		goto label$2867;
		label$2871:;
	}
	int64 IDX$1;
	int64 vr$19 = HASHKEY_( KEY$1, *(int64*)((uint8*)M$1 + 8ll) );
	IDX$1 = vr$19;
	int64 STARTIDX$1;
	STARTIDX$1 = IDX$1;
	label$2872:;
	if( *(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 48ll) == (boolean)0ll ) goto label$2873;
	{
		int32 vr$27 = fb_StrCompare( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)), -1ll, (void*)KEY$1, -1ll );
		if( (int64)vr$27 != 0ll ) goto label$2875;
		{
			*(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 48ll) = (boolean)0ll;
			fb_StrAssign( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)), -1ll, (void*)"", 1ll, 0 );
			fb_StrAssign( (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (IDX$1 * 56ll)) + 24ll), -1ll, (void*)"", 1ll, 0 );
			*(int64*)((uint8*)M$1 + 16ll) = *(int64*)((uint8*)M$1 + 16ll) + -1ll;
			int64 MAXKEEP$3;
			MAXKEEP$3 = *(int64*)((uint8*)M$1 + 8ll);
			FBSTRING REKEYS$3[1024];
			__builtin_memset( (FBSTRING*)REKEYS$3, 0, 24576ll );
			struct $8FBARRAY1I8FBSTRINGE tmp$717$3;
			*(FBSTRING**)&tmp$717$3 = (FBSTRING*)REKEYS$3;
			*(FBSTRING**)((uint8*)&tmp$717$3 + 8ll) = (FBSTRING*)REKEYS$3;
			*(int64*)((uint8*)&tmp$717$3 + 16ll) = 24576ll;
			*(int64*)((uint8*)&tmp$717$3 + 24ll) = 24ll;
			*(int64*)((uint8*)&tmp$717$3 + 32ll) = 1ll;
			*(int64*)((uint8*)&tmp$717$3 + 40ll) = 49ll;
			*(int64*)((uint8*)&tmp$717$3 + 48ll) = 1024ll;
			*(int64*)((uint8*)&tmp$717$3 + 56ll) = 0ll;
			*(int64*)((uint8*)&tmp$717$3 + 64ll) = 1023ll;
			FBSTRING REVALS$3[1024];
			__builtin_memset( (FBSTRING*)REVALS$3, 0, 24576ll );
			struct $8FBARRAY1I8FBSTRINGE tmp$718$3;
			*(FBSTRING**)&tmp$718$3 = (FBSTRING*)REVALS$3;
			*(FBSTRING**)((uint8*)&tmp$718$3 + 8ll) = (FBSTRING*)REVALS$3;
			*(int64*)((uint8*)&tmp$718$3 + 16ll) = 24576ll;
			*(int64*)((uint8*)&tmp$718$3 + 24ll) = 24ll;
			*(int64*)((uint8*)&tmp$718$3 + 32ll) = 1ll;
			*(int64*)((uint8*)&tmp$718$3 + 40ll) = 49ll;
			*(int64*)((uint8*)&tmp$718$3 + 48ll) = 1024ll;
			*(int64*)((uint8*)&tmp$718$3 + 56ll) = 0ll;
			*(int64*)((uint8*)&tmp$718$3 + 64ll) = 1023ll;
			int64 RECNT$3;
			RECNT$3 = 0ll;
			int64 SCANIDX$3;
			SCANIDX$3 = (IDX$1 + 1ll) % *(int64*)((uint8*)M$1 + 8ll);
			label$2876:;
			if( ((int64)-(*(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (SCANIDX$3 * 56ll)) + 48ll)) & (int64)-(RECNT$3 < MAXKEEP$3)) == 0ll ) goto label$2877;
			{
				fb_StrAssign( (void*)((int64)(FBSTRING*)REKEYS$3 + (RECNT$3 * 24ll)), -1ll, (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (SCANIDX$3 * 56ll)), -1ll, 0 );
				fb_StrAssign( (void*)((int64)(FBSTRING*)REVALS$3 + (RECNT$3 * 24ll)), -1ll, (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (SCANIDX$3 * 56ll)) + 24ll), -1ll, 0 );
				*(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (SCANIDX$3 * 56ll)) + 48ll) = (boolean)0ll;
				fb_StrAssign( (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (SCANIDX$3 * 56ll)), -1ll, (void*)"", 1ll, 0 );
				fb_StrAssign( (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (SCANIDX$3 * 56ll)) + 24ll), -1ll, (void*)"", 1ll, 0 );
				*(int64*)((uint8*)M$1 + 16ll) = *(int64*)((uint8*)M$1 + 16ll) + -1ll;
				RECNT$3 = RECNT$3 + 1ll;
				SCANIDX$3 = (SCANIDX$3 + 1ll) % *(int64*)((uint8*)M$1 + 8ll);
			}
			goto label$2876;
			label$2877:;
			{
				int64 K$4;
				K$4 = 0ll;
				int64 TMP$719$4;
				TMP$719$4 = RECNT$3 + -1ll;
				goto label$2878;
				label$2881:;
				{
					MAPPUT_( M$1, (FBSTRING*)((int64)(FBSTRING*)REKEYS$3 + (K$4 * 24ll)), (FBSTRING*)((int64)(FBSTRING*)REVALS$3 + (K$4 * 24ll)) );
				}
				label$2879:;
				K$4 = K$4 + 1ll;
				label$2878:;
				if( K$4 <= TMP$719$4 ) goto label$2881;
				label$2880:;
			}
			fb_ArrayDestructStr( (struct $7FBARRAYIvE*)&tmp$718$3 );
			fb_ArrayDestructStr( (struct $7FBARRAYIvE*)&tmp$717$3 );
			goto label$2867;
			fb_ArrayDestructStr( (struct $7FBARRAYIvE*)&tmp$718$3 );
			fb_ArrayDestructStr( (struct $7FBARRAYIvE*)&tmp$717$3 );
		}
		label$2875:;
		label$2874:;
		IDX$1 = (IDX$1 + 1ll) % *(int64*)((uint8*)M$1 + 8ll);
		if( IDX$1 != STARTIDX$1 ) goto label$2883;
		{
			goto label$2873;
			label$2883:;
		}
	}
	goto label$2872;
	label$2873:;
	label$2867:;
}

void DICTCLEAR_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1 )
{
	label$2884:;
	struct $9DICTITEMT* D$1;
	struct $9DICTITEMT* vr$0 = DICTFIND_( DL$1, DICTNAME$1 );
	D$1 = vr$0;
	if( D$1 != (struct $9DICTITEMT*)0ull ) goto label$2887;
	{
		FBSTRING TMP$721$2;
		FBSTRING TMP$722$2;
		__builtin_memset( &TMP$722$2, 0, 24ll );
		__builtin_memset( &TMP$721$2, 0, 24ll );
		FBSTRING* vr$4 = fb_StrConcat( &TMP$721$2, (void*)"Dictionary not defined in DCLEAR: ", 35ll, (void*)DICTNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$722$2, -1ll, (void*)vr$4, -1ll, 0 );
		EVALERROR_( &TMP$722$2 );
		fb_StrDelete( (FBSTRING*)&TMP$722$2 );
		goto label$2885;
	}
	label$2887:;
	label$2886:;
	if( *(struct $4MAPT**)((uint8*)D$1 + 24ll) == (struct $4MAPT*)0ull ) goto label$2889;
	{
		MAPDELETE_( *(struct $4MAPT**)((uint8*)D$1 + 24ll) );
		label$2889:;
	}
	struct $4MAPT* vr$10 = MAPNEW_(  );
	*(struct $4MAPT**)((uint8*)D$1 + 24ll) = vr$10;
	label$2885:;
}

boolean DICTKEYSTOARRAY_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1, FBSTRING* ARRNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2890:;
	struct $9DICTITEMT* D$1;
	struct $9DICTITEMT* vr$1 = DICTFIND_( DL$1, DICTNAME$1 );
	D$1 = vr$1;
	if( ((int64)-(D$1 == (struct $9DICTITEMT*)0ull) | (int64)-(*(struct $4MAPT**)((uint8*)D$1 + 24ll) == (struct $4MAPT*)0ull)) == 0ll ) goto label$2893;
	{
		FBSTRING TMP$724$2;
		FBSTRING TMP$725$2;
		__builtin_memset( &TMP$725$2, 0, 24ll );
		__builtin_memset( &TMP$724$2, 0, 24ll );
		FBSTRING* vr$9 = fb_StrConcat( &TMP$724$2, (void*)"Dictionary not defined in DKEYS: ", 34ll, (void*)DICTNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$725$2, -1ll, (void*)vr$9, -1ll, 0 );
		EVALERROR_( &TMP$725$2 );
		fb_StrDelete( (FBSTRING*)&TMP$725$2 );
		fb$result$1 = (boolean)0ll;
		goto label$2891;
	}
	label$2893:;
	label$2892:;
	FBSTRING CLEANARR$1;
	FBSTRING* vr$13 = fb_TRIM( (FBSTRING*)ARRNAME$1 );
	fb_StrInit( (void*)&CLEANARR$1, -1ll, (void*)vr$13, -1ll, 0 );
	FBSTRING* vr$16 = fb_RIGHT( (FBSTRING*)&CLEANARR$1, 1ll );
	int32 vr$17 = fb_StrCompare( (void*)vr$16, -1ll, (void*)"$", 2ll );
	if( (int64)vr$17 == 0ll ) goto label$2895;
	{
		FBSTRING TMP$727$2;
		FBSTRING TMP$728$2;
		__builtin_memset( &TMP$728$2, 0, 24ll );
		__builtin_memset( &TMP$727$2, 0, 24ll );
		FBSTRING* vr$23 = fb_StrConcat( &TMP$727$2, (void*)"Expected destination string array in DKEYS: ", 45ll, (void*)&CLEANARR$1, -1ll );
		fb_StrAssign( (void*)&TMP$728$2, -1ll, (void*)vr$23, -1ll, 0 );
		EVALERROR_( &TMP$728$2 );
		fb_StrDelete( (FBSTRING*)&TMP$728$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2891;
	}
	label$2895:;
	label$2894:;
	struct $4MAPT* M$1;
	M$1 = *(struct $4MAPT**)((uint8*)D$1 + 24ll);
	int64 TOTAL$1;
	TOTAL$1 = *(int64*)((uint8*)M$1 + 16ll);
	if( TOTAL$1 > 0ll ) goto label$2897;
	{
		boolean vr$31 = ARRAYCREATE_( G_ARRAYS$, &CLEANARR$1, 1ll, 0ll, -1ll, 0ll, 0ll );
		fb$result$1 = vr$31;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2891;
		label$2897:;
	}
	boolean vr$35 = ARRAYCREATE_( G_ARRAYS$, &CLEANARR$1, 1ll, 0ll, TOTAL$1 + -1ll, 0ll, 0ll );
	if( (boolean)(vr$35 == 0ll) == (boolean)0ll ) goto label$2899;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2891;
		label$2899:;
	}
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$39 = ARRAYFIND_( G_ARRAYS$, &CLEANARR$1 );
	ARR$1 = vr$39;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$2901;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2891;
		label$2901:;
	}
	int64 OUTIDX$1;
	OUTIDX$1 = 0ll;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$729$2;
		TMP$729$2 = *(int64*)((uint8*)M$1 + 8ll) + -1ll;
		goto label$2902;
		label$2905:;
		{
			if( *(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (I$2 * 56ll)) + 48ll) == (boolean)0ll ) goto label$2907;
			{
				if( OUTIDX$1 >= TOTAL$1 ) goto label$2909;
				{
					fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (OUTIDX$1 * 24ll)), -1ll, (void*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (I$2 * 56ll)), -1ll, 0 );
					OUTIDX$1 = OUTIDX$1 + 1ll;
				}
				label$2909:;
				label$2908:;
			}
			label$2907:;
			label$2906:;
		}
		label$2903:;
		I$2 = I$2 + 1ll;
		label$2902:;
		if( I$2 <= TMP$729$2 ) goto label$2905;
		label$2904:;
	}
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
	goto label$2891;
	fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
	label$2891:;
	return fb$result$1;
}

boolean DICTVALSTOARRAY_( struct $9DICTLISTT* DL$1, FBSTRING* DICTNAME$1, FBSTRING* ARRNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2910:;
	struct $9DICTITEMT* D$1;
	struct $9DICTITEMT* vr$1 = DICTFIND_( DL$1, DICTNAME$1 );
	D$1 = vr$1;
	if( ((int64)-(D$1 == (struct $9DICTITEMT*)0ull) | (int64)-(*(struct $4MAPT**)((uint8*)D$1 + 24ll) == (struct $4MAPT*)0ull)) == 0ll ) goto label$2913;
	{
		FBSTRING TMP$731$2;
		FBSTRING TMP$732$2;
		__builtin_memset( &TMP$732$2, 0, 24ll );
		__builtin_memset( &TMP$731$2, 0, 24ll );
		FBSTRING* vr$9 = fb_StrConcat( &TMP$731$2, (void*)"Dictionary not defined in DVALS: ", 34ll, (void*)DICTNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$732$2, -1ll, (void*)vr$9, -1ll, 0 );
		EVALERROR_( &TMP$732$2 );
		fb_StrDelete( (FBSTRING*)&TMP$732$2 );
		fb$result$1 = (boolean)0ll;
		goto label$2911;
	}
	label$2913:;
	label$2912:;
	FBSTRING CLEANARR$1;
	FBSTRING* vr$13 = fb_TRIM( (FBSTRING*)ARRNAME$1 );
	fb_StrInit( (void*)&CLEANARR$1, -1ll, (void*)vr$13, -1ll, 0 );
	boolean ISSTRARR$1;
	FBSTRING* vr$16 = fb_RIGHT( (FBSTRING*)&CLEANARR$1, 1ll );
	int32 vr$17 = fb_StrCompare( (void*)vr$16, -1ll, (void*)"$", 2ll );
	ISSTRARR$1 = (boolean)((int64)-((int64)vr$17 == 0ll) != 0ll);
	int64 vr$22 = fb_StrLen( (void*)&CLEANARR$1, -1ll );
	if( vr$22 != 0ll ) goto label$2915;
	{
		FBSTRING TMP$734$2;
		__builtin_memset( &TMP$734$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$734$2, -1ll, (void*)"Expected destination array in DVALS", 36ll, 0 );
		EVALERROR_( &TMP$734$2 );
		fb_StrDelete( (FBSTRING*)&TMP$734$2 );
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2911;
	}
	label$2915:;
	label$2914:;
	struct $4MAPT* M$1;
	M$1 = *(struct $4MAPT**)((uint8*)D$1 + 24ll);
	int64 TOTAL$1;
	TOTAL$1 = *(int64*)((uint8*)M$1 + 16ll);
	if( TOTAL$1 > 0ll ) goto label$2917;
	{
		boolean vr$31 = ARRAYCREATE_( G_ARRAYS$, &CLEANARR$1, 1ll, 0ll, -1ll, 0ll, 0ll );
		fb$result$1 = vr$31;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2911;
		label$2917:;
	}
	boolean vr$35 = ARRAYCREATE_( G_ARRAYS$, &CLEANARR$1, 1ll, 0ll, TOTAL$1 + -1ll, 0ll, 0ll );
	if( (boolean)(vr$35 == 0ll) == (boolean)0ll ) goto label$2919;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2911;
		label$2919:;
	}
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$39 = ARRAYFIND_( G_ARRAYS$, &CLEANARR$1 );
	ARR$1 = vr$39;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$2921;
	{
		fb$result$1 = (boolean)0ll;
		fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
		goto label$2911;
		label$2921:;
	}
	int64 OUTIDX$1;
	OUTIDX$1 = 0ll;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$735$2;
		TMP$735$2 = *(int64*)((uint8*)M$1 + 8ll) + -1ll;
		goto label$2922;
		label$2925:;
		{
			if( *(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (I$2 * 56ll)) + 48ll) == (boolean)0ll ) goto label$2927;
			{
				if( OUTIDX$1 < TOTAL$1 ) goto label$2929;
				{
					goto label$2924;
					label$2929:;
				}
				FBSTRING RAWVAL$4;
				fb_StrInit( (void*)&RAWVAL$4, -1ll, (void*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)M$1 + (I$2 * 56ll)) + 24ll), -1ll, 0 );
				int64 RP$4;
				RP$4 = 0ll;
				int64 RQ$4;
				RQ$4 = 1ll;
				boolean ISRAT$4;
				boolean vr$54 = RDECODE_( &RAWVAL$4, &RP$4, &RQ$4 );
				ISRAT$4 = vr$54;
				double CRE$4;
				CRE$4 = 0x0p+0;
				double CIM$4;
				CIM$4 = 0x0p+0;
				boolean ISCPLX$4;
				boolean vr$58 = CDECODE_( &RAWVAL$4, &CRE$4, &CIM$4 );
				ISCPLX$4 = vr$58;
				FBSTRING CLEANVAL$4;
				FBSTRING* vr$60 = fb_TRIM( (FBSTRING*)&RAWVAL$4 );
				FBSTRING* vr$61 = fb_StrLcase2( (FBSTRING*)vr$60, 0 );
				fb_StrInit( (void*)&CLEANVAL$4, -1ll, (void*)vr$61, -1ll, 0 );
				if( ISSTRARR$1 == (boolean)0ll ) goto label$2931;
				{
					if( ISRAT$4 == (boolean)0ll ) goto label$2933;
					{
						FBSTRING* vr$63 = RFORMAT_( RP$4, RQ$4 );
						fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (OUTIDX$1 * 24ll)), -1ll, (void*)vr$63, -1ll, 0 );
					}
					goto label$2932;
					label$2933:;
					if( ISCPLX$4 == (boolean)0ll ) goto label$2934;
					{
						FBSTRING* vr$67 = CFORMAT_( CRE$4, CIM$4 );
						fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (OUTIDX$1 * 24ll)), -1ll, (void*)vr$67, -1ll, 0 );
					}
					goto label$2932;
					label$2934:;
					{
						fb_StrAssign( (void*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (OUTIDX$1 * 24ll)), -1ll, (void*)&RAWVAL$4, -1ll, 0 );
					}
					label$2932:;
				}
				goto label$2930;
				label$2931:;
				{
					if( ISRAT$4 == (boolean)0ll ) goto label$2936;
					{
						*(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (OUTIDX$1 << (3ll & 63ll))) = (double)RP$4 / (double)RQ$4;
					}
					goto label$2935;
					label$2936:;
					if( ISCPLX$4 == (boolean)0ll ) goto label$2937;
					{
						*(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (OUTIDX$1 << (3ll & 63ll))) = CRE$4;
					}
					goto label$2935;
					label$2937:;
					int32 vr$85 = fb_StrCompare( (void*)&CLEANVAL$4, -1ll, (void*)"true", 5ll );
					if( (int64)vr$85 != 0ll ) goto label$2938;
					{
						*(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (OUTIDX$1 << (3ll & 63ll))) = -0x1.p+0;
					}
					goto label$2935;
					label$2938:;
					int32 vr$91 = fb_StrCompare( (void*)&CLEANVAL$4, -1ll, (void*)"false", 6ll );
					if( (int64)vr$91 != 0ll ) goto label$2939;
					{
						*(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (OUTIDX$1 << (3ll & 63ll))) = 0x0p+0;
					}
					goto label$2935;
					label$2939:;
					{
						double vr$97 = fb_VAL( (FBSTRING*)&RAWVAL$4 );
						*(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (OUTIDX$1 << (3ll & 63ll))) = vr$97;
					}
					label$2935:;
				}
				label$2930:;
				OUTIDX$1 = OUTIDX$1 + 1ll;
				fb_StrDelete( (FBSTRING*)&CLEANVAL$4 );
				fb_StrDelete( (FBSTRING*)&RAWVAL$4 );
			}
			label$2927:;
			label$2926:;
		}
		label$2923:;
		I$2 = I$2 + 1ll;
		label$2922:;
		if( I$2 <= TMP$735$2 ) goto label$2925;
		label$2924:;
	}
	fb$result$1 = (boolean)1ll;
	fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
	goto label$2911;
	fb_StrDelete( (FBSTRING*)&CLEANARR$1 );
	label$2911:;
	return fb$result$1;
}

boolean DICTMERGE_( struct $9DICTLISTT* DL$1, FBSTRING* DSTNAME$1, FBSTRING* SRCNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$2940:;
	struct $9DICTITEMT* DDST$1;
	struct $9DICTITEMT* vr$1 = DICTFIND_( DL$1, DSTNAME$1 );
	DDST$1 = vr$1;
	if( ((int64)-(DDST$1 == (struct $9DICTITEMT*)0ull) | (int64)-(*(struct $4MAPT**)((uint8*)DDST$1 + 24ll) == (struct $4MAPT*)0ull)) == 0ll ) goto label$2943;
	{
		FBSTRING TMP$739$2;
		FBSTRING TMP$740$2;
		__builtin_memset( &TMP$740$2, 0, 24ll );
		__builtin_memset( &TMP$739$2, 0, 24ll );
		FBSTRING* vr$9 = fb_StrConcat( &TMP$739$2, (void*)"Destination dictionary not defined in DMERGE: ", 47ll, (void*)DSTNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$740$2, -1ll, (void*)vr$9, -1ll, 0 );
		EVALERROR_( &TMP$740$2 );
		fb_StrDelete( (FBSTRING*)&TMP$740$2 );
		fb$result$1 = (boolean)0ll;
		goto label$2941;
	}
	label$2943:;
	label$2942:;
	struct $9DICTITEMT* DSRC$1;
	struct $9DICTITEMT* vr$13 = DICTFIND_( DL$1, SRCNAME$1 );
	DSRC$1 = vr$13;
	if( ((int64)-(DSRC$1 == (struct $9DICTITEMT*)0ull) | (int64)-(*(struct $4MAPT**)((uint8*)DSRC$1 + 24ll) == (struct $4MAPT*)0ull)) == 0ll ) goto label$2945;
	{
		FBSTRING TMP$742$2;
		FBSTRING TMP$743$2;
		__builtin_memset( &TMP$743$2, 0, 24ll );
		__builtin_memset( &TMP$742$2, 0, 24ll );
		FBSTRING* vr$21 = fb_StrConcat( &TMP$742$2, (void*)"Source dictionary not defined in DMERGE: ", 42ll, (void*)SRCNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$743$2, -1ll, (void*)vr$21, -1ll, 0 );
		EVALERROR_( &TMP$743$2 );
		fb_StrDelete( (FBSTRING*)&TMP$743$2 );
		fb$result$1 = (boolean)0ll;
		goto label$2941;
	}
	label$2945:;
	label$2944:;
	if( DDST$1 != DSRC$1 ) goto label$2947;
	{
		fb$result$1 = (boolean)1ll;
		goto label$2941;
		label$2947:;
	}
	struct $4MAPT* MSRC$1;
	MSRC$1 = *(struct $4MAPT**)((uint8*)DSRC$1 + 24ll);
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$744$2;
		TMP$744$2 = *(int64*)((uint8*)MSRC$1 + 8ll) + -1ll;
		goto label$2948;
		label$2951:;
		{
			if( *(boolean*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)MSRC$1 + (I$2 * 56ll)) + 48ll) == (boolean)0ll ) goto label$2953;
			{
				MAPPUT_( *(struct $4MAPT**)((uint8*)DDST$1 + 24ll), (FBSTRING*)((uint8*)*(struct $9MAPENTRYT**)MSRC$1 + (I$2 * 56ll)), (FBSTRING*)((uint8*)((uint8*)*(struct $9MAPENTRYT**)MSRC$1 + (I$2 * 56ll)) + 24ll) );
			}
			label$2953:;
			label$2952:;
		}
		label$2949:;
		I$2 = I$2 + 1ll;
		label$2948:;
		if( I$2 <= TMP$744$2 ) goto label$2951;
		label$2950:;
	}
	fb$result$1 = (boolean)1ll;
	goto label$2941;
	label$2941:;
	return fb$result$1;
}

struct $10ARRAYITEMT* MXENSURE1D_( FBSTRING* DESTNAME$1, int64 N$1 )
{
	struct $10ARRAYITEMT* fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2972:;
	if( N$1 >= 1ll ) goto label$2975;
	{
		fb$result$1 = (struct $10ARRAYITEMT*)0ull;
		goto label$2973;
		label$2975:;
	}
	boolean vr$2 = ARRAYCREATE_( G_ARRAYS$, DESTNAME$1, 1ll, 0ll, N$1 + -1ll, 0ll, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$2977;
	{
		fb$result$1 = (struct $10ARRAYITEMT*)0ull;
		goto label$2973;
		label$2977:;
	}
	struct $10ARRAYITEMT* vr$4 = ARRAYFIND_( G_ARRAYS$, DESTNAME$1 );
	fb$result$1 = vr$4;
	goto label$2973;
	label$2973:;
	return fb$result$1;
}

double MXID_( FBSTRING* DESTNAME$1, int64 N$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2978:;
	if( N$1 >= 1ll ) goto label$2981;
	{
		FBSTRING* vr$1 = fb_StrAllocTempDescZEx( (char*)"Invalid matrix size in MXID", 27ll );
		fb_PrintString( 0, (FBSTRING*)vr$1, 1 );
		fb$result$1 = 0x0p+0;
		goto label$2979;
		label$2981:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$2 = MXENSURE2D_( DESTNAME$1, N$1, N$1 );
	DST$1 = vr$2;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$2983;
	{
		fb$result$1 = 0x0p+0;
		goto label$2979;
		label$2983:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$748$2;
		TMP$748$2 = N$1 + -1ll;
		goto label$2984;
		label$2987:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (((I$2 * N$1) + I$2) << (3ll & 63ll))) = 0x1.p+0;
		}
		label$2985:;
		I$2 = I$2 + 1ll;
		label$2984:;
		if( I$2 <= TMP$748$2 ) goto label$2987;
		label$2986:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$2979;
	label$2979:;
	return fb$result$1;
}

double MXONES_( FBSTRING* DESTNAME$1, int64 ROWS$1, int64 COLS$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2988:;
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$1 = MXENSURE2D_( DESTNAME$1, ROWS$1, COLS$1 );
	DST$1 = vr$1;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$2991;
	{
		FBSTRING* vr$2 = fb_StrAllocTempDescZEx( (char*)"Invalid matrix size in MXONES", 29ll );
		fb_PrintString( 0, (FBSTRING*)vr$2, 1 );
		fb$result$1 = 0x0p+0;
		goto label$2989;
		label$2991:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$750$2;
		TMP$750$2 = (ROWS$1 * COLS$1) + -1ll;
		goto label$2992;
		label$2995:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$2 << (3ll & 63ll))) = 0x1.p+0;
		}
		label$2993:;
		I$2 = I$2 + 1ll;
		label$2992:;
		if( I$2 <= TMP$750$2 ) goto label$2995;
		label$2994:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$2989;
	label$2989:;
	return fb$result$1;
}

double MXZEROS_( FBSTRING* DESTNAME$1, int64 ROWS$1, int64 COLS$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$2996:;
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$1 = MXENSURE2D_( DESTNAME$1, ROWS$1, COLS$1 );
	DST$1 = vr$1;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$2999;
	{
		FBSTRING* vr$2 = fb_StrAllocTempDescZEx( (char*)"Invalid matrix size in MXZEROS", 30ll );
		fb_PrintString( 0, (FBSTRING*)vr$2, 1 );
		fb$result$1 = 0x0p+0;
		goto label$2997;
		label$2999:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$2997;
	label$2997:;
	return fb$result$1;
}

double MXRND_( FBSTRING* DESTNAME$1, int64 ROWS$1, int64 COLS$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3000:;
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$1 = MXENSURE2D_( DESTNAME$1, ROWS$1, COLS$1 );
	DST$1 = vr$1;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3003;
	{
		FBSTRING* vr$2 = fb_StrAllocTempDescZEx( (char*)"Invalid matrix size in MXRND", 28ll );
		fb_PrintString( 0, (FBSTRING*)vr$2, 1 );
		fb$result$1 = 0x0p+0;
		goto label$3001;
		label$3003:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$753$2;
		TMP$753$2 = (ROWS$1 * COLS$1) + -1ll;
		goto label$3004;
		label$3007:;
		{
			double vr$5 = fb_Rnd( 0x1.p+0f );
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$2 << (3ll & 63ll))) = vr$5;
		}
		label$3005:;
		I$2 = I$2 + 1ll;
		label$3004:;
		if( I$2 <= TMP$753$2 ) goto label$3007;
		label$3006:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3001;
	label$3001:;
	return fb$result$1;
}

double MXCOPY_( FBSTRING* SRCNAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3008:;
	struct $10ARRAYITEMT* SRC$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, SRCNAME$1 );
	SRC$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( SRC$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3011;
	{
		FBSTRING* vr$4 = fb_StrAllocTempDescZEx( (char*)"Invalid numeric vector/matrix in MXCOPY", 39ll );
		fb_PrintString( 0, (FBSTRING*)vr$4, 1 );
		fb$result$1 = 0x0p+0;
		goto label$3009;
		label$3011:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	if( *(int64*)((uint8*)SRC$1 + 32ll) != 1ll ) goto label$3013;
	{
		R$1 = (*(int64*)((uint8*)SRC$1 + 48ll) - *(int64*)((uint8*)SRC$1 + 40ll)) + 1ll;
		struct $10ARRAYITEMT* DST$2;
		struct $10ARRAYITEMT* vr$13 = MXENSURE1D_( DESTNAME$1, R$1 );
		DST$2 = vr$13;
		if( DST$2 != (struct $10ARRAYITEMT*)0ull ) goto label$3015;
		{
			fb$result$1 = 0x0p+0;
			goto label$3009;
			label$3015:;
		}
		{
			I$1 = 0ll;
			int64 TMP$755$3;
			TMP$755$3 = R$1 + -1ll;
			goto label$3016;
			label$3019:;
			{
				*(double*)((uint8*)*(double**)((uint8*)DST$2 + 72ll) + (I$1 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (I$1 << (3ll & 63ll)));
			}
			label$3017:;
			I$1 = I$1 + 1ll;
			label$3016:;
			if( I$1 <= TMP$755$3 ) goto label$3019;
			label$3018:;
		}
	}
	goto label$3012;
	label$3013:;
	{
		MXSHAPE_( SRC$1, &R$1, &C$1 );
		struct $10ARRAYITEMT* DST$2;
		struct $10ARRAYITEMT* vr$24 = MXENSURE2D_( DESTNAME$1, R$1, C$1 );
		DST$2 = vr$24;
		if( DST$2 != (struct $10ARRAYITEMT*)0ull ) goto label$3021;
		{
			fb$result$1 = 0x0p+0;
			goto label$3009;
			label$3021:;
		}
		{
			I$1 = 0ll;
			int64 TMP$756$3;
			TMP$756$3 = (R$1 * C$1) + -1ll;
			goto label$3022;
			label$3025:;
			{
				*(double*)((uint8*)*(double**)((uint8*)DST$2 + 72ll) + (I$1 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (I$1 << (3ll & 63ll)));
			}
			label$3023:;
			I$1 = I$1 + 1ll;
			label$3022:;
			if( I$1 <= TMP$756$3 ) goto label$3025;
			label$3024:;
		}
	}
	label$3012:;
	fb$result$1 = 0x1.p+0;
	goto label$3009;
	label$3009:;
	return fb$result$1;
}

double MXOUTER_( FBSTRING* UNAME$1, FBSTRING* VNAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3026:;
	struct $10ARRAYITEMT* U$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, UNAME$1 );
	U$1 = vr$1;
	struct $10ARRAYITEMT* V$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, VNAME$1 );
	V$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( U$1, 1ll );
	boolean vr$4 = MXVALIDNUM_( V$1, 1ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3029;
	{
		FBSTRING TMP$758$2;
		__builtin_memset( &TMP$758$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$758$2, -1ll, (void*)"Invalid 1D numeric vectors in MXOUTER", 38ll, 0 );
		EVALERROR_( &TMP$758$2 );
		fb_StrDelete( (FBSTRING*)&TMP$758$2 );
		fb$result$1 = 0x0p+0;
		goto label$3027;
	}
	label$3029:;
	label$3028:;
	int64 M$1;
	M$1 = (*(int64*)((uint8*)U$1 + 48ll) - *(int64*)((uint8*)U$1 + 40ll)) + 1ll;
	int64 N$1;
	N$1 = (*(int64*)((uint8*)V$1 + 48ll) - *(int64*)((uint8*)V$1 + 40ll)) + 1ll;
	if( ((int64)-(M$1 < 1ll) | (int64)-(N$1 < 1ll)) == 0ll ) goto label$3031;
	{
		fb$result$1 = 0x0p+0;
		goto label$3027;
		label$3031:;
	}
	struct $8FBARRAY1IdE TMPU$1;
	*(double**)&TMPU$1 = (double*)0ull;
	*(double**)((uint8*)&TMPU$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&TMPU$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&TMPU$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&TMPU$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&TMPU$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&TMPU$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&TMPU$1, 8ull, -1, 0, 1ull, 0ll, M$1 + -1ll );
	struct $8FBARRAY1IdE TMPV$1;
	*(double**)&TMPV$1 = (double*)0ull;
	*(double**)((uint8*)&TMPV$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&TMPV$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&TMPV$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&TMPV$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&TMPV$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&TMPV$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&TMPV$1, 8ull, -1, 0, 1ull, 0ll, N$1 + -1ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	{
		I$1 = 0ll;
		int64 TMP$759$2;
		TMP$759$2 = M$1 + -1ll;
		goto label$3032;
		label$3035:;
		{
			*(double*)((I$1 << (3ll & 63ll)) + *(int64*)&TMPU$1) = *(double*)((uint8*)*(double**)((uint8*)U$1 + 72ll) + (I$1 << (3ll & 63ll)));
		}
		label$3033:;
		I$1 = I$1 + 1ll;
		label$3032:;
		if( I$1 <= TMP$759$2 ) goto label$3035;
		label$3034:;
	}
	{
		J$1 = 0ll;
		int64 TMP$760$2;
		TMP$760$2 = N$1 + -1ll;
		goto label$3036;
		label$3039:;
		{
			*(double*)((J$1 << (3ll & 63ll)) + *(int64*)&TMPV$1) = *(double*)((uint8*)*(double**)((uint8*)V$1 + 72ll) + (J$1 << (3ll & 63ll)));
		}
		label$3037:;
		J$1 = J$1 + 1ll;
		label$3036:;
		if( J$1 <= TMP$760$2 ) goto label$3039;
		label$3038:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$44 = MXENSURE2D_( DESTNAME$1, M$1, N$1 );
	DST$1 = vr$44;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3041;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPV$1 );
		fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPU$1 );
		goto label$3027;
		label$3041:;
	}
	{
		I$1 = 0ll;
		int64 TMP$761$2;
		TMP$761$2 = M$1 + -1ll;
		goto label$3042;
		label$3045:;
		{
			{
				J$1 = 0ll;
				int64 TMP$762$4;
				TMP$762$4 = N$1 + -1ll;
				goto label$3046;
				label$3049:;
				{
					*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (((I$1 * N$1) + J$1) << (3ll & 63ll))) = *(double*)((I$1 << (3ll & 63ll)) + *(int64*)&TMPU$1) * *(double*)((J$1 << (3ll & 63ll)) + *(int64*)&TMPV$1);
				}
				label$3047:;
				J$1 = J$1 + 1ll;
				label$3046:;
				if( J$1 <= TMP$762$4 ) goto label$3049;
				label$3048:;
			}
		}
		label$3043:;
		I$1 = I$1 + 1ll;
		label$3042:;
		if( I$1 <= TMP$761$2 ) goto label$3045;
		label$3044:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPV$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPU$1 );
	goto label$3027;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPV$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPU$1 );
	label$3027:;
	return fb$result$1;
}

double MXRESHAPE_( FBSTRING* SRCNAME$1, int64 ROWS$1, int64 COLS$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3050:;
	struct $10ARRAYITEMT* SRC$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, SRCNAME$1 );
	SRC$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( SRC$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3053;
	{
		FBSTRING TMP$764$2;
		__builtin_memset( &TMP$764$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$764$2, -1ll, (void*)"Invalid numeric vector/matrix in MXRESHAPE", 43ll, 0 );
		EVALERROR_( &TMP$764$2 );
		fb_StrDelete( (FBSTRING*)&TMP$764$2 );
		fb$result$1 = 0x0p+0;
		goto label$3051;
		label$3053:;
	}
	if( ((int64)-(ROWS$1 < 1ll) | (int64)-(COLS$1 < 1ll)) == 0ll ) goto label$3055;
	{
		FBSTRING TMP$766$2;
		__builtin_memset( &TMP$766$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$766$2, -1ll, (void*)"Invalid target dimensions in MXRESHAPE", 39ll, 0 );
		EVALERROR_( &TMP$766$2 );
		fb_StrDelete( (FBSTRING*)&TMP$766$2 );
		fb$result$1 = 0x0p+0;
		goto label$3051;
		label$3055:;
	}
	int64 ROLD$1;
	__builtin_memset( &ROLD$1, 0, 8ll );
	int64 COLD$1;
	__builtin_memset( &COLD$1, 0, 8ll );
	MXSHAPE_( SRC$1, &ROLD$1, &COLD$1 );
	int64 TOTAL$1;
	TOTAL$1 = ROLD$1 * COLD$1;
	if( TOTAL$1 == (ROWS$1 * COLS$1) ) goto label$3057;
	{
		FBSTRING TMP$771$2;
		__builtin_memset( &TMP$771$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$771$2, -1ll, (void*)"Element count mismatch in MXRESHAPE (\x22 & total vs \x22 & rows * cols)", 67ll, 0 );
		EVALERROR_( &TMP$771$2 );
		fb_StrDelete( (FBSTRING*)&TMP$771$2 );
		fb$result$1 = 0x0p+0;
		goto label$3051;
	}
	label$3057:;
	label$3056:;
	struct $8FBARRAY1IdE TMP$1;
	*(double**)&TMP$1 = (double*)0ull;
	*(double**)((uint8*)&TMP$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&TMP$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&TMP$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&TMP$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&TMP$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&TMP$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&TMP$1, 8ull, -1, 0, 1ull, 0ll, TOTAL$1 + -1ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$772$2;
		TMP$772$2 = TOTAL$1 + -1ll;
		goto label$3058;
		label$3061:;
		{
			*(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMP$1) = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (I$2 << (3ll & 63ll)));
		}
		label$3059:;
		I$2 = I$2 + 1ll;
		label$3058:;
		if( I$2 <= TMP$772$2 ) goto label$3061;
		label$3060:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$35 = MXENSURE2D_( DESTNAME$1, ROWS$1, COLS$1 );
	DST$1 = vr$35;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3063;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
		goto label$3051;
		label$3063:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$773$2;
		TMP$773$2 = TOTAL$1 + -1ll;
		goto label$3064;
		label$3067:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$2 << (3ll & 63ll))) = *(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMP$1);
		}
		label$3065:;
		I$2 = I$2 + 1ll;
		label$3064:;
		if( I$2 <= TMP$773$2 ) goto label$3067;
		label$3066:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	goto label$3051;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	label$3051:;
	return fb$result$1;
}

double MXLINSPACE_( FBSTRING* DESTNAME$1, double STARTVAL$1, double ENDVAL$1, int64 N$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3068:;
	if( N$1 >= 1ll ) goto label$3071;
	{
		FBSTRING TMP$775$2;
		__builtin_memset( &TMP$775$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$775$2, -1ll, (void*)"Invalid point count in MXLINSPACE", 34ll, 0 );
		EVALERROR_( &TMP$775$2 );
		fb_StrDelete( (FBSTRING*)&TMP$775$2 );
		fb$result$1 = 0x0p+0;
		goto label$3069;
		label$3071:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$5 = MXENSURE1D_( DESTNAME$1, N$1 );
	DST$1 = vr$5;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3073;
	{
		fb$result$1 = 0x0p+0;
		goto label$3069;
		label$3073:;
	}
	if( N$1 != 1ll ) goto label$3075;
	{
		*(*(double**)((uint8*)DST$1 + 72ll)) = STARTVAL$1;
	}
	goto label$3074;
	label$3075:;
	{
		double STEPVAL$2;
		STEPVAL$2 = (ENDVAL$1 - STARTVAL$1) / (double)(N$1 + -1ll);
		{
			int64 I$3;
			I$3 = 0ll;
			int64 TMP$776$3;
			TMP$776$3 = N$1 + -1ll;
			goto label$3076;
			label$3079:;
			{
				*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$3 << (3ll & 63ll))) = STARTVAL$1 + ((double)I$3 * STEPVAL$2);
			}
			label$3077:;
			I$3 = I$3 + 1ll;
			label$3076:;
			if( I$3 <= TMP$776$3 ) goto label$3079;
			label$3078:;
		}
		*(double*)((uint8*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (N$1 << (3ll & 63ll))) + -8ll) = ENDVAL$1;
	}
	label$3074:;
	fb$result$1 = 0x1.p+0;
	goto label$3069;
	label$3069:;
	return fb$result$1;
}

double MXDIAG_( FBSTRING* SRCNAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3080:;
	struct $10ARRAYITEMT* SRC$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, SRCNAME$1 );
	SRC$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( SRC$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3083;
	{
		FBSTRING TMP$778$2;
		__builtin_memset( &TMP$778$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$778$2, -1ll, (void*)"Type mismatch: MXDIAG requires numeric array/matrix", 52ll, 0 );
		EVALERROR_( &TMP$778$2 );
		fb_StrDelete( (FBSTRING*)&TMP$778$2 );
		fb$result$1 = 0x0p+0;
		goto label$3081;
		label$3083:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	if( *(int64*)((uint8*)SRC$1 + 32ll) != 1ll ) goto label$3085;
	{
		R$1 = (*(int64*)((uint8*)SRC$1 + 48ll) - *(int64*)((uint8*)SRC$1 + 40ll)) + 1ll;
		struct $10ARRAYITEMT* DST$2;
		struct $10ARRAYITEMT* vr$16 = MXENSURE2D_( DESTNAME$1, R$1, R$1 );
		DST$2 = vr$16;
		if( DST$2 != (struct $10ARRAYITEMT*)0ull ) goto label$3087;
		{
			FBSTRING TMP$780$3;
			__builtin_memset( &TMP$780$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$780$3, -1ll, (void*)"Type mismatch in MXDIAG destination", 36ll, 0 );
			EVALERROR_( &TMP$780$3 );
			fb_StrDelete( (FBSTRING*)&TMP$780$3 );
			fb$result$1 = 0x0p+0;
			goto label$3081;
			label$3087:;
		}
		{
			I$1 = 0ll;
			int64 TMP$781$3;
			TMP$781$3 = R$1 + -1ll;
			goto label$3088;
			label$3091:;
			{
				*(double*)((uint8*)*(double**)((uint8*)DST$2 + 72ll) + (((I$1 * R$1) + I$1) << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (I$1 << (3ll & 63ll)));
			}
			label$3089:;
			I$1 = I$1 + 1ll;
			label$3088:;
			if( I$1 <= TMP$781$3 ) goto label$3091;
			label$3090:;
		}
	}
	goto label$3084;
	label$3085:;
	{
		int64 TMP$782$2;
		MXSHAPE_( SRC$1, &R$1, &C$1 );
		int64 DLEN$2;
		if( R$1 >= C$1 ) goto label$3092;
		TMP$782$2 = R$1;
		goto label$3099;
		label$3092:;
		TMP$782$2 = C$1;
		label$3099:;
		DLEN$2 = TMP$782$2;
		struct $10ARRAYITEMT* DST$2;
		struct $10ARRAYITEMT* vr$33 = MXENSURE1D_( DESTNAME$1, DLEN$2 );
		DST$2 = vr$33;
		if( DST$2 != (struct $10ARRAYITEMT*)0ull ) goto label$3094;
		{
			FBSTRING TMP$783$3;
			__builtin_memset( &TMP$783$3, 0, 24ll );
			fb_StrAssign( (void*)&TMP$783$3, -1ll, (void*)"Type mismatch in MXDIAG destination", 36ll, 0 );
			EVALERROR_( &TMP$783$3 );
			fb_StrDelete( (FBSTRING*)&TMP$783$3 );
			fb$result$1 = 0x0p+0;
			goto label$3081;
			label$3094:;
		}
		{
			I$1 = 0ll;
			int64 TMP$784$3;
			TMP$784$3 = DLEN$2 + -1ll;
			goto label$3095;
			label$3098:;
			{
				*(double*)((uint8*)*(double**)((uint8*)DST$2 + 72ll) + (I$1 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (((I$1 * C$1) + I$1) << (3ll & 63ll)));
			}
			label$3096:;
			I$1 = I$1 + 1ll;
			label$3095:;
			if( I$1 <= TMP$784$3 ) goto label$3098;
			label$3097:;
		}
	}
	label$3084:;
	fb$result$1 = 0x1.p+0;
	goto label$3081;
	label$3081:;
	return fb$result$1;
}

double MXROWS_( FBSTRING* ARRNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3100:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3103;
	{
		FBSTRING TMP$786$2;
		__builtin_memset( &TMP$786$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$786$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$786$2 );
		fb_StrDelete( (FBSTRING*)&TMP$786$2 );
		fb$result$1 = 0x0p+0;
		goto label$3101;
		label$3103:;
	}
	fb$result$1 = (double)((*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll);
	goto label$3101;
	label$3101:;
	return fb$result$1;
}

double MXCOLS_( FBSTRING* ARRNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3104:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3107;
	{
		FBSTRING TMP$787$2;
		__builtin_memset( &TMP$787$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$787$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$787$2 );
		fb_StrDelete( (FBSTRING*)&TMP$787$2 );
		fb$result$1 = 0x0p+0;
		goto label$3105;
		label$3107:;
	}
	if( *(int64*)((uint8*)ARR$1 + 32ll) != 1ll ) goto label$3109;
	{
		fb$result$1 = 0x1.p+0;
		goto label$3105;
		label$3109:;
	}
	fb$result$1 = (double)((*(int64*)((uint8*)ARR$1 + 64ll) - *(int64*)((uint8*)ARR$1 + 56ll)) + 1ll);
	goto label$3105;
	label$3105:;
	return fb$result$1;
}

double MXTRACE_( FBSTRING* ARRNAME$1 )
{
	int64 TMP$790$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3110:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( ARR$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3113;
	{
		FBSTRING TMP$789$2;
		__builtin_memset( &TMP$789$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$789$2, -1ll, (void*)"Invalid numeric matrix", 23ll, 0 );
		EVALERROR_( &TMP$789$2 );
		fb_StrDelete( (FBSTRING*)&TMP$789$2 );
		fb$result$1 = 0x0p+0;
		goto label$3111;
		label$3113:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( ARR$1, &R$1, &C$1 );
	int64 LIM$1;
	if( R$1 >= C$1 ) goto label$3114;
	TMP$790$1 = R$1;
	goto label$3119;
	label$3114:;
	TMP$790$1 = C$1;
	label$3119:;
	LIM$1 = TMP$790$1;
	double ACC$1;
	ACC$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$791$2;
		TMP$791$2 = LIM$1 + -1ll;
		goto label$3115;
		label$3118:;
		{
			ACC$1 = ACC$1 + *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (((I$2 * C$1) + I$2) << (3ll & 63ll)));
		}
		label$3116:;
		I$2 = I$2 + 1ll;
		label$3115:;
		if( I$2 <= TMP$791$2 ) goto label$3118;
		label$3117:;
	}
	fb$result$1 = ACC$1;
	goto label$3111;
	label$3111:;
	return fb$result$1;
}

double MXNORM_( FBSTRING* ARRNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3120:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( ARR$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3123;
	{
		FBSTRING TMP$792$2;
		__builtin_memset( &TMP$792$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$792$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$792$2 );
		fb_StrDelete( (FBSTRING*)&TMP$792$2 );
		fb$result$1 = 0x0p+0;
		goto label$3121;
		label$3123:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	double V$1;
	__builtin_memset( &V$1, 0, 8ll );
	MXSHAPE_( ARR$1, &R$1, &C$1 );
	double SUMSQ$1;
	SUMSQ$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$793$2;
		TMP$793$2 = (R$1 * C$1) + -1ll;
		goto label$3124;
		label$3127:;
		{
			V$1 = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll)));
			SUMSQ$1 = SUMSQ$1 + (V$1 * V$1);
		}
		label$3125:;
		I$2 = I$2 + 1ll;
		label$3124:;
		if( I$2 <= TMP$793$2 ) goto label$3127;
		label$3126:;
	}
	fb$result$1 = __builtin_sqrt( SUMSQ$1 );
	goto label$3121;
	label$3121:;
	return fb$result$1;
}

double MXSUM_( FBSTRING* ARRNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3128:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( ARR$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3131;
	{
		FBSTRING TMP$794$2;
		__builtin_memset( &TMP$794$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$794$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$794$2 );
		fb_StrDelete( (FBSTRING*)&TMP$794$2 );
		fb$result$1 = 0x0p+0;
		goto label$3129;
		label$3131:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( ARR$1, &R$1, &C$1 );
	double ACC$1;
	ACC$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$795$2;
		TMP$795$2 = (R$1 * C$1) + -1ll;
		goto label$3132;
		label$3135:;
		{
			ACC$1 = ACC$1 + *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll)));
		}
		label$3133:;
		I$2 = I$2 + 1ll;
		label$3132:;
		if( I$2 <= TMP$795$2 ) goto label$3135;
		label$3134:;
	}
	fb$result$1 = ACC$1;
	goto label$3129;
	label$3129:;
	return fb$result$1;
}

double MXMEAN_( FBSTRING* ARRNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3136:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( ARR$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3139;
	{
		FBSTRING TMP$796$2;
		__builtin_memset( &TMP$796$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$796$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$796$2 );
		fb_StrDelete( (FBSTRING*)&TMP$796$2 );
		fb$result$1 = 0x0p+0;
		goto label$3137;
		label$3139:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( ARR$1, &R$1, &C$1 );
	int64 TOTAL$1;
	TOTAL$1 = R$1 * C$1;
	if( TOTAL$1 != 0ll ) goto label$3141;
	{
		fb$result$1 = 0x0p+0;
		goto label$3137;
		label$3141:;
	}
	double vr$13 = MXSUM_( ARRNAME$1 );
	fb$result$1 = vr$13 / (double)TOTAL$1;
	goto label$3137;
	label$3137:;
	return fb$result$1;
}

double MXMIN_( FBSTRING* ARRNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3142:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( ARR$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3145;
	{
		FBSTRING TMP$797$2;
		__builtin_memset( &TMP$797$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$797$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$797$2 );
		fb_StrDelete( (FBSTRING*)&TMP$797$2 );
		fb$result$1 = 0x0p+0;
		goto label$3143;
		label$3145:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( ARR$1, &R$1, &C$1 );
	double BEST$1;
	BEST$1 = *(*(double**)((uint8*)ARR$1 + 72ll));
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$798$2;
		TMP$798$2 = (R$1 * C$1) + -1ll;
		goto label$3146;
		label$3149:;
		{
			if( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll))) >= BEST$1 ) goto label$3151;
			{
				BEST$1 = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll)));
				label$3151:;
			}
		}
		label$3147:;
		I$2 = I$2 + 1ll;
		label$3146:;
		if( I$2 <= TMP$798$2 ) goto label$3149;
		label$3148:;
	}
	fb$result$1 = BEST$1;
	goto label$3143;
	label$3143:;
	return fb$result$1;
}

double MXMAX_( FBSTRING* ARRNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3152:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( ARR$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3155;
	{
		FBSTRING TMP$799$2;
		__builtin_memset( &TMP$799$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$799$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$799$2 );
		fb_StrDelete( (FBSTRING*)&TMP$799$2 );
		fb$result$1 = 0x0p+0;
		goto label$3153;
		label$3155:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( ARR$1, &R$1, &C$1 );
	double BEST$1;
	BEST$1 = *(*(double**)((uint8*)ARR$1 + 72ll));
	{
		int64 I$2;
		I$2 = 1ll;
		int64 TMP$800$2;
		TMP$800$2 = (R$1 * C$1) + -1ll;
		goto label$3156;
		label$3159:;
		{
			if( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll))) <= BEST$1 ) goto label$3161;
			{
				BEST$1 = *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll)));
				label$3161:;
			}
		}
		label$3157:;
		I$2 = I$2 + 1ll;
		label$3156:;
		if( I$2 <= TMP$800$2 ) goto label$3159;
		label$3158:;
	}
	fb$result$1 = BEST$1;
	goto label$3153;
	label$3153:;
	return fb$result$1;
}

double MXEQUAL_( FBSTRING* ANAME$1, FBSTRING* BNAME$1, double TOL$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3162:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 0ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 0ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3165;
	{
		fb$result$1 = 0x0p+0;
		goto label$3163;
		label$3165:;
	}
	if( *(int64*)((uint8*)A$1 + 32ll) == *(int64*)((uint8*)B$1 + 32ll) ) goto label$3167;
	{
		fb$result$1 = 0x0p+0;
		goto label$3163;
		label$3167:;
	}
	int64 R1$1;
	__builtin_memset( &R1$1, 0, 8ll );
	int64 C1$1;
	__builtin_memset( &C1$1, 0, 8ll );
	int64 R2$1;
	__builtin_memset( &R2$1, 0, 8ll );
	int64 C2$1;
	__builtin_memset( &C2$1, 0, 8ll );
	MXSHAPE_( A$1, &R1$1, &C1$1 );
	MXSHAPE_( B$1, &R2$1, &C2$1 );
	if( ((int64)-(R1$1 != R2$1) | (int64)-(C1$1 != C2$1)) == 0ll ) goto label$3169;
	{
		fb$result$1 = 0x0p+0;
		goto label$3163;
		label$3169:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$801$2;
		TMP$801$2 = (R1$1 * C1$1) + -1ll;
		goto label$3170;
		label$3173:;
		{
			if( __builtin_fabs( (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$2 << (3ll & 63ll))) - *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + (I$2 << (3ll & 63ll)))) ) <= TOL$1 ) goto label$3175;
			{
				fb$result$1 = 0x0p+0;
				goto label$3163;
				label$3175:;
			}
		}
		label$3171:;
		I$2 = I$2 + 1ll;
		label$3170:;
		if( I$2 <= TMP$801$2 ) goto label$3173;
		label$3172:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3163;
	label$3163:;
	return fb$result$1;
}

double MXROW_( FBSTRING* SRCNAME$1, int64 ROWIDX$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3176:;
	struct $10ARRAYITEMT* SRC$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, SRCNAME$1 );
	SRC$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( SRC$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3179;
	{
		FBSTRING TMP$802$2;
		__builtin_memset( &TMP$802$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$802$2, -1ll, (void*)"Invalid numeric matrix", 23ll, 0 );
		EVALERROR_( &TMP$802$2 );
		fb_StrDelete( (FBSTRING*)&TMP$802$2 );
		fb$result$1 = 0x0p+0;
		goto label$3177;
		label$3179:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( SRC$1, &R$1, &C$1 );
	int64 RELROW$1;
	RELROW$1 = ROWIDX$1 - *(int64*)((uint8*)SRC$1 + 40ll);
	if( ((int64)-(RELROW$1 < 0ll) | (int64)-(RELROW$1 >= R$1)) == 0ll ) goto label$3181;
	{
		FBSTRING TMP$804$2;
		__builtin_memset( &TMP$804$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$804$2, -1ll, (void*)"Row index out of range in MXROW)", 33ll, 0 );
		EVALERROR_( &TMP$804$2 );
		fb_StrDelete( (FBSTRING*)&TMP$804$2 );
		fb$result$1 = 0x0p+0;
		goto label$3177;
		label$3181:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$21 = MXENSURE1D_( DESTNAME$1, C$1 );
	DST$1 = vr$21;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3183;
	{
		fb$result$1 = 0x0p+0;
		goto label$3177;
		label$3183:;
	}
	{
		int64 J$2;
		J$2 = 0ll;
		int64 TMP$805$2;
		TMP$805$2 = C$1 + -1ll;
		goto label$3184;
		label$3187:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (J$2 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (((RELROW$1 * C$1) + J$2) << (3ll & 63ll)));
		}
		label$3185:;
		J$2 = J$2 + 1ll;
		label$3184:;
		if( J$2 <= TMP$805$2 ) goto label$3187;
		label$3186:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3177;
	label$3177:;
	return fb$result$1;
}

double MXCOL_( FBSTRING* SRCNAME$1, int64 COLIDX$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3188:;
	struct $10ARRAYITEMT* SRC$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, SRCNAME$1 );
	SRC$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( SRC$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3191;
	{
		FBSTRING TMP$806$2;
		__builtin_memset( &TMP$806$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$806$2, -1ll, (void*)"Invalid numeric matrix", 23ll, 0 );
		EVALERROR_( &TMP$806$2 );
		fb_StrDelete( (FBSTRING*)&TMP$806$2 );
		fb$result$1 = 0x0p+0;
		goto label$3189;
		label$3191:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( SRC$1, &R$1, &C$1 );
	int64 RELCOL$1;
	RELCOL$1 = COLIDX$1 - *(int64*)((uint8*)SRC$1 + 56ll);
	if( ((int64)-(RELCOL$1 < 0ll) | (int64)-(RELCOL$1 >= C$1)) == 0ll ) goto label$3193;
	{
		FBSTRING TMP$808$2;
		__builtin_memset( &TMP$808$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$808$2, -1ll, (void*)"Column index out of range in MXCOL", 35ll, 0 );
		EVALERROR_( &TMP$808$2 );
		fb_StrDelete( (FBSTRING*)&TMP$808$2 );
		fb$result$1 = 0x0p+0;
		goto label$3189;
		label$3193:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$21 = MXENSURE1D_( DESTNAME$1, R$1 );
	DST$1 = vr$21;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3195;
	{
		fb$result$1 = 0x0p+0;
		goto label$3189;
		label$3195:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$809$2;
		TMP$809$2 = R$1 + -1ll;
		goto label$3196;
		label$3199:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$2 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)SRC$1 + 72ll) + (((I$2 * C$1) + RELCOL$1) << (3ll & 63ll)));
		}
		label$3197:;
		I$2 = I$2 + 1ll;
		label$3196:;
		if( I$2 <= TMP$809$2 ) goto label$3199;
		label$3198:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3189;
	label$3189:;
	return fb$result$1;
}

double MXADDSUB_( FBSTRING* ANAME$1, FBSTRING* BNAME$1, FBSTRING* DESTNAME$1, int64 OPMODE$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3200:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 2ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 2ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3203;
	{
		FBSTRING TMP$811$2;
		__builtin_memset( &TMP$811$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$811$2, -1ll, (void*)"Invalid 2D numeric matrix in MXADD/MXSUB", 41ll, 0 );
		EVALERROR_( &TMP$811$2 );
		fb_StrDelete( (FBSTRING*)&TMP$811$2 );
		fb$result$1 = 0x0p+0;
		goto label$3201;
	}
	label$3203:;
	label$3202:;
	int64 R1$1;
	__builtin_memset( &R1$1, 0, 8ll );
	int64 C1$1;
	__builtin_memset( &C1$1, 0, 8ll );
	int64 R2$1;
	__builtin_memset( &R2$1, 0, 8ll );
	int64 C2$1;
	__builtin_memset( &C2$1, 0, 8ll );
	MXSHAPE_( A$1, &R1$1, &C1$1 );
	MXSHAPE_( B$1, &R2$1, &C2$1 );
	if( ((int64)-(R1$1 != R2$1) | (int64)-(C1$1 != C2$1)) == 0ll ) goto label$3205;
	{
		FBSTRING TMP$813$2;
		__builtin_memset( &TMP$813$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$813$2, -1ll, (void*)"Dimension mismatch in MXADD/MXSUB", 34ll, 0 );
		EVALERROR_( &TMP$813$2 );
		fb_StrDelete( (FBSTRING*)&TMP$813$2 );
		fb$result$1 = 0x0p+0;
		goto label$3201;
	}
	label$3205:;
	label$3204:;
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$26 = MXENSURE2D_( DESTNAME$1, R1$1, C1$1 );
	DST$1 = vr$26;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3207;
	{
		fb$result$1 = 0x0p+0;
		goto label$3201;
		label$3207:;
	}
	struct $10ARRAYITEMT* vr$27 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$27;
	struct $10ARRAYITEMT* vr$28 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$28;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$814$2;
		TMP$814$2 = (R1$1 * C1$1) + -1ll;
		goto label$3208;
		label$3211:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$2 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$2 << (3ll & 63ll))) + ((double)OPMODE$1 * *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + (I$2 << (3ll & 63ll))));
		}
		label$3209:;
		I$2 = I$2 + 1ll;
		label$3208:;
		if( I$2 <= TMP$814$2 ) goto label$3211;
		label$3210:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3201;
	label$3201:;
	return fb$result$1;
}

double MXSCALE_( FBSTRING* ANAME$1, double K$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3212:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3215;
	{
		FBSTRING TMP$815$2;
		__builtin_memset( &TMP$815$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$815$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$815$2 );
		fb_StrDelete( (FBSTRING*)&TMP$815$2 );
		fb$result$1 = 0x0p+0;
		goto label$3213;
		label$3215:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( *(int64*)((uint8*)A$1 + 32ll) != 1ll ) goto label$3217;
	{
		struct $10ARRAYITEMT* DST$2;
		struct $10ARRAYITEMT* vr$14 = MXENSURE1D_( DESTNAME$1, R$1 );
		DST$2 = vr$14;
		if( DST$2 != (struct $10ARRAYITEMT*)0ull ) goto label$3219;
		{
			fb$result$1 = 0x0p+0;
			goto label$3213;
			label$3219:;
		}
		{
			I$1 = 0ll;
			int64 TMP$816$3;
			TMP$816$3 = R$1 + -1ll;
			goto label$3220;
			label$3223:;
			{
				*(double*)((uint8*)*(double**)((uint8*)DST$2 + 72ll) + (I$1 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$1 << (3ll & 63ll))) * K$1;
			}
			label$3221:;
			I$1 = I$1 + 1ll;
			label$3220:;
			if( I$1 <= TMP$816$3 ) goto label$3223;
			label$3222:;
		}
	}
	goto label$3216;
	label$3217:;
	{
		struct $10ARRAYITEMT* DST$2;
		struct $10ARRAYITEMT* vr$24 = MXENSURE2D_( DESTNAME$1, R$1, C$1 );
		DST$2 = vr$24;
		if( DST$2 != (struct $10ARRAYITEMT*)0ull ) goto label$3225;
		{
			fb$result$1 = 0x0p+0;
			goto label$3213;
			label$3225:;
		}
		{
			I$1 = 0ll;
			int64 TMP$817$3;
			TMP$817$3 = (R$1 * C$1) + -1ll;
			goto label$3226;
			label$3229:;
			{
				*(double*)((uint8*)*(double**)((uint8*)DST$2 + 72ll) + (I$1 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$1 << (3ll & 63ll))) * K$1;
			}
			label$3227:;
			I$1 = I$1 + 1ll;
			label$3226:;
			if( I$1 <= TMP$817$3 ) goto label$3229;
			label$3228:;
		}
	}
	label$3216:;
	fb$result$1 = 0x1.p+0;
	goto label$3213;
	label$3213:;
	return fb$result$1;
}

double MXTRANS_( FBSTRING* ANAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3230:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3233;
	{
		FBSTRING TMP$819$2;
		__builtin_memset( &TMP$819$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$819$2, -1ll, (void*)"Invalid 2D numeric matrix in MXTRANS", 37ll, 0 );
		EVALERROR_( &TMP$819$2 );
		fb_StrDelete( (FBSTRING*)&TMP$819$2 );
		fb$result$1 = 0x0p+0;
		goto label$3231;
	}
	label$3233:;
	label$3232:;
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	struct $8FBARRAY1IdE TMP$1;
	*(double**)&TMP$1 = (double*)0ull;
	*(double**)((uint8*)&TMP$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&TMP$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&TMP$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&TMP$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&TMP$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&TMP$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&TMP$1, 8ull, -1, 0, 1ull, 0ll, (R$1 * C$1) + -1ll );
	{
		I$1 = 0ll;
		int64 TMP$820$2;
		TMP$820$2 = (R$1 * C$1) + -1ll;
		goto label$3234;
		label$3237:;
		{
			*(double*)((I$1 << (3ll & 63ll)) + *(int64*)&TMP$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$1 << (3ll & 63ll)));
		}
		label$3235:;
		I$1 = I$1 + 1ll;
		label$3234:;
		if( I$1 <= TMP$820$2 ) goto label$3237;
		label$3236:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$26 = MXENSURE2D_( DESTNAME$1, C$1, R$1 );
	DST$1 = vr$26;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3239;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
		goto label$3231;
		label$3239:;
	}
	{
		I$1 = 0ll;
		int64 TMP$821$2;
		TMP$821$2 = R$1 + -1ll;
		goto label$3240;
		label$3243:;
		{
			{
				J$1 = 0ll;
				int64 TMP$822$4;
				TMP$822$4 = C$1 + -1ll;
				goto label$3244;
				label$3247:;
				{
					*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (((J$1 * R$1) + I$1) << (3ll & 63ll))) = *(double*)((((I$1 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&TMP$1);
				}
				label$3245:;
				J$1 = J$1 + 1ll;
				label$3244:;
				if( J$1 <= TMP$822$4 ) goto label$3247;
				label$3246:;
			}
		}
		label$3241:;
		I$1 = I$1 + 1ll;
		label$3240:;
		if( I$1 <= TMP$821$2 ) goto label$3243;
		label$3242:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	goto label$3231;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	label$3231:;
	return fb$result$1;
}

double MXPROD_( FBSTRING* ANAME$1, FBSTRING* BNAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3248:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 2ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 2ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3251;
	{
		FBSTRING TMP$824$2;
		__builtin_memset( &TMP$824$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$824$2, -1ll, (void*)"Invalid 2D numeric matrix in MXPROD", 36ll, 0 );
		EVALERROR_( &TMP$824$2 );
		fb_StrDelete( (FBSTRING*)&TMP$824$2 );
		fb$result$1 = 0x0p+0;
		goto label$3249;
	}
	label$3251:;
	label$3250:;
	int64 R1$1;
	__builtin_memset( &R1$1, 0, 8ll );
	int64 C1$1;
	__builtin_memset( &C1$1, 0, 8ll );
	int64 R2$1;
	__builtin_memset( &R2$1, 0, 8ll );
	int64 C2$1;
	__builtin_memset( &C2$1, 0, 8ll );
	MXSHAPE_( A$1, &R1$1, &C1$1 );
	MXSHAPE_( B$1, &R2$1, &C2$1 );
	if( C1$1 == R2$1 ) goto label$3253;
	{
		FBSTRING TMP$826$2;
		__builtin_memset( &TMP$826$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$826$2, -1ll, (void*)"Dimension mismatch in MXPROD (cols of A must equal rows of B)", 62ll, 0 );
		EVALERROR_( &TMP$826$2 );
		fb_StrDelete( (FBSTRING*)&TMP$826$2 );
		fb$result$1 = 0x0p+0;
		goto label$3249;
	}
	label$3253:;
	label$3252:;
	struct $8FBARRAY1IdE RES$1;
	*(double**)&RES$1 = (double*)0ull;
	*(double**)((uint8*)&RES$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&RES$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&RES$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&RES$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&RES$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&RES$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&RES$1, 8ull, -1, 0, 1ull, 0ll, (R1$1 * C2$1) + -1ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$827$2;
		TMP$827$2 = R1$1 + -1ll;
		goto label$3254;
		label$3257:;
		{
			{
				int64 K$4;
				K$4 = 0ll;
				int64 TMP$828$4;
				TMP$828$4 = C1$1 + -1ll;
				goto label$3258;
				label$3261:;
				{
					double AIK$5;
					AIK$5 = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$2 * C1$1) + K$4) << (3ll & 63ll)));
					if( AIK$5 == 0x0p+0 ) goto label$3263;
					{
						{
							int64 J$7;
							J$7 = 0ll;
							int64 TMP$829$7;
							TMP$829$7 = C2$1 + -1ll;
							goto label$3264;
							label$3267:;
							{
								*(double*)((((I$2 * C2$1) + J$7) << (3ll & 63ll)) + *(int64*)&RES$1) = *(double*)((((I$2 * C2$1) + J$7) << (3ll & 63ll)) + *(int64*)&RES$1) + (AIK$5 * *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + (((K$4 * C2$1) + J$7) << (3ll & 63ll))));
							}
							label$3265:;
							J$7 = J$7 + 1ll;
							label$3264:;
							if( J$7 <= TMP$829$7 ) goto label$3267;
							label$3266:;
						}
					}
					label$3263:;
					label$3262:;
				}
				label$3259:;
				K$4 = K$4 + 1ll;
				label$3258:;
				if( K$4 <= TMP$828$4 ) goto label$3261;
				label$3260:;
			}
		}
		label$3255:;
		I$2 = I$2 + 1ll;
		label$3254:;
		if( I$2 <= TMP$827$2 ) goto label$3257;
		label$3256:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$53 = MXENSURE2D_( DESTNAME$1, R1$1, C2$1 );
	DST$1 = vr$53;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3269;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&RES$1 );
		goto label$3249;
		label$3269:;
	}
	{
		int64 IDX$2;
		IDX$2 = 0ll;
		int64 TMP$830$2;
		TMP$830$2 = (R1$1 * C2$1) + -1ll;
		goto label$3270;
		label$3273:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (IDX$2 << (3ll & 63ll))) = *(double*)((IDX$2 << (3ll & 63ll)) + *(int64*)&RES$1);
		}
		label$3271:;
		IDX$2 = IDX$2 + 1ll;
		label$3270:;
		if( IDX$2 <= TMP$830$2 ) goto label$3273;
		label$3272:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&RES$1 );
	goto label$3249;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&RES$1 );
	label$3249:;
	return fb$result$1;
}

double MXHADAMARD_( FBSTRING* ANAME$1, FBSTRING* BNAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3292:;
	double vr$1 = MXELEMOP_( ANAME$1, BNAME$1, DESTNAME$1, (boolean)0ll );
	fb$result$1 = vr$1;
	goto label$3293;
	label$3293:;
	return fb$result$1;
}

double MXDIVEL_( FBSTRING* ANAME$1, FBSTRING* BNAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3294:;
	double vr$1 = MXELEMOP_( ANAME$1, BNAME$1, DESTNAME$1, (boolean)1ll );
	fb$result$1 = vr$1;
	goto label$3295;
	label$3295:;
	return fb$result$1;
}

double MXINNEROP_( FBSTRING* ARRNAME$1, boolean ISPROD$1 )
{
	double TMP$841$1;
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3296:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( ARR$1, 0ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3299;
	{
		FBSTRING TMP$840$2;
		__builtin_memset( &TMP$840$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$840$2, -1ll, (void*)"Invalid numeric vector/matrix", 30ll, 0 );
		EVALERROR_( &TMP$840$2 );
		fb_StrDelete( (FBSTRING*)&TMP$840$2 );
		fb$result$1 = 0x0p+0;
		goto label$3297;
		label$3299:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( ARR$1, &R$1, &C$1 );
	double ACC$1;
	if( ISPROD$1 == (boolean)0ll ) goto label$3300;
	TMP$841$1 = 0x1.p+0;
	goto label$3307;
	label$3300:;
	TMP$841$1 = 0x0p+0;
	label$3307:;
	ACC$1 = TMP$841$1;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$842$2;
		TMP$842$2 = (R$1 * C$1) + -1ll;
		goto label$3301;
		label$3304:;
		{
			if( ISPROD$1 == (boolean)0ll ) goto label$3306;
			{
				ACC$1 = ACC$1 * *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll)));
			}
			goto label$3305;
			label$3306:;
			{
				ACC$1 = ACC$1 + *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$2 << (3ll & 63ll)));
				label$3305:;
			}
		}
		label$3302:;
		I$2 = I$2 + 1ll;
		label$3301:;
		if( I$2 <= TMP$842$2 ) goto label$3304;
		label$3303:;
	}
	fb$result$1 = ACC$1;
	goto label$3297;
	label$3297:;
	return fb$result$1;
}

double MXDIM_( FBSTRING* DESTNAME$1, int64 ROWS$1, int64 COLS$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3308:;
	struct $10ARRAYITEMT* vr$1 = MXENSURE2D_( DESTNAME$1, ROWS$1, COLS$1 );
	if( vr$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3311;
	{
		fb$result$1 = 0x0p+0;
		goto label$3309;
		label$3311:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3309;
	label$3309:;
	return fb$result$1;
}

int64 MXROWSCOUNT_( struct $10ARRAYITEMT* ARR$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3312:;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3315;
	{
		fb$result$1 = 0ll;
		goto label$3313;
		label$3315:;
	}
	fb$result$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll;
	goto label$3313;
	label$3313:;
	return fb$result$1;
}

int64 MXCOLSCOUNT_( struct $10ARRAYITEMT* ARR$1 )
{
	int64 fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3316:;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3319;
	{
		fb$result$1 = 0ll;
		goto label$3317;
		label$3319:;
	}
	if( *(int64*)((uint8*)ARR$1 + 32ll) != 1ll ) goto label$3321;
	{
		fb$result$1 = 1ll;
		goto label$3317;
		label$3321:;
	}
	fb$result$1 = (*(int64*)((uint8*)ARR$1 + 64ll) - *(int64*)((uint8*)ARR$1 + 56ll)) + 1ll;
	goto label$3317;
	label$3317:;
	return fb$result$1;
}

double MXPOWEL_( FBSTRING* ANAME$1, double PEXP$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3322:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3325;
	{
		FBSTRING TMP$844$2;
		__builtin_memset( &TMP$844$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$844$2, -1ll, (void*)"Invalid 2D numeric matrix in MXPOWEL", 37ll, 0 );
		EVALERROR_( &TMP$844$2 );
		fb_StrDelete( (FBSTRING*)&TMP$844$2 );
		fb$result$1 = 0x0p+0;
		goto label$3323;
		label$3325:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$12 = MXENSURE2D_( DESTNAME$1, R$1, C$1 );
	DST$1 = vr$12;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3327;
	{
		fb$result$1 = 0x0p+0;
		goto label$3323;
		label$3327:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$845$2;
		TMP$845$2 = (R$1 * C$1) + -1ll;
		goto label$3328;
		label$3331:;
		{
			double vr$18 = pow( *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$2 << (3ll & 63ll))), PEXP$1 );
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$2 << (3ll & 63ll))) = vr$18;
		}
		label$3329:;
		I$2 = I$2 + 1ll;
		label$3328:;
		if( I$2 <= TMP$845$2 ) goto label$3331;
		label$3330:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3323;
	label$3323:;
	return fb$result$1;
}

double MXDOT_( FBSTRING* ANAME$1, FBSTRING* BNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3332:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 1ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 1ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3335;
	{
		FBSTRING TMP$847$2;
		__builtin_memset( &TMP$847$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$847$2, -1ll, (void*)"Invalid numeric vectors in MXDOT", 33ll, 0 );
		EVALERROR_( &TMP$847$2 );
		fb_StrDelete( (FBSTRING*)&TMP$847$2 );
		fb$result$1 = 0x0p+0;
		goto label$3333;
	}
	label$3335:;
	label$3334:;
	int64 N1$1;
	N1$1 = (*(int64*)((uint8*)A$1 + 48ll) - *(int64*)((uint8*)A$1 + 40ll)) + 1ll;
	int64 N2$1;
	N2$1 = (*(int64*)((uint8*)B$1 + 48ll) - *(int64*)((uint8*)B$1 + 40ll)) + 1ll;
	if( N1$1 == N2$1 ) goto label$3337;
	{
		FBSTRING TMP$849$2;
		__builtin_memset( &TMP$849$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$849$2, -1ll, (void*)"Dimension mismatch in MXDOT", 28ll, 0 );
		EVALERROR_( &TMP$849$2 );
		fb_StrDelete( (FBSTRING*)&TMP$849$2 );
		fb$result$1 = 0x0p+0;
		goto label$3333;
		label$3337:;
	}
	double ACC$1;
	ACC$1 = 0x0p+0;
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$850$2;
		TMP$850$2 = N1$1 + -1ll;
		goto label$3338;
		label$3341:;
		{
			ACC$1 = ACC$1 + (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$2 << (3ll & 63ll))) * *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + (I$2 << (3ll & 63ll))));
		}
		label$3339:;
		I$2 = I$2 + 1ll;
		label$3338:;
		if( I$2 <= TMP$850$2 ) goto label$3341;
		label$3340:;
	}
	fb$result$1 = ACC$1;
	goto label$3333;
	label$3333:;
	return fb$result$1;
}

boolean MXCROSS_( FBSTRING* ANAME$1, FBSTRING* BNAME$1, FBSTRING* DESTNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$3342:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 1ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 1ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3345;
	{
		FBSTRING TMP$852$2;
		__builtin_memset( &TMP$852$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$852$2, -1ll, (void*)"Invalid numeric vectors in MXCROSS", 35ll, 0 );
		EVALERROR_( &TMP$852$2 );
		fb_StrDelete( (FBSTRING*)&TMP$852$2 );
		fb$result$1 = (boolean)0ll;
		goto label$3343;
	}
	label$3345:;
	label$3344:;
	int64 N1$1;
	N1$1 = (*(int64*)((uint8*)A$1 + 48ll) - *(int64*)((uint8*)A$1 + 40ll)) + 1ll;
	int64 N2$1;
	N2$1 = (*(int64*)((uint8*)B$1 + 48ll) - *(int64*)((uint8*)B$1 + 40ll)) + 1ll;
	if( ((int64)-(N1$1 != 3ll) | (int64)-(N2$1 != 3ll)) == 0ll ) goto label$3347;
	{
		FBSTRING TMP$854$2;
		__builtin_memset( &TMP$854$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$854$2, -1ll, (void*)"MXCROSS requires 3D vectors", 28ll, 0 );
		EVALERROR_( &TMP$854$2 );
		fb_StrDelete( (FBSTRING*)&TMP$854$2 );
		fb$result$1 = (boolean)0ll;
		goto label$3343;
		label$3347:;
	}
	double X$1;
	X$1 = (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + 8ll) * *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + 16ll)) - (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + 16ll) * *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + 8ll));
	double Y$1;
	Y$1 = (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + 16ll) * *(*(double**)((uint8*)B$1 + 72ll))) - (*(*(double**)((uint8*)A$1 + 72ll)) * *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + 16ll));
	double Z$1;
	Z$1 = (*(*(double**)((uint8*)A$1 + 72ll)) * *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + 8ll)) - (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + 8ll) * *(*(double**)((uint8*)B$1 + 72ll)));
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$59 = MXENSURE1D_( DESTNAME$1, 3ll );
	DST$1 = vr$59;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3349;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3343;
		label$3349:;
	}
	*(*(double**)((uint8*)DST$1 + 72ll)) = X$1;
	*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + 8ll) = Y$1;
	*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + 16ll) = Z$1;
	fb$result$1 = (boolean)1ll;
	goto label$3343;
	label$3343:;
	return fb$result$1;
}

double MXDET_( FBSTRING* ANAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3350:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3353;
	{
		FBSTRING TMP$856$2;
		__builtin_memset( &TMP$856$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$856$2, -1ll, (void*)"Invalid 2D numeric matrix in MXDET", 35ll, 0 );
		EVALERROR_( &TMP$856$2 );
		fb_StrDelete( (FBSTRING*)&TMP$856$2 );
		fb$result$1 = 0x0p+0;
		goto label$3351;
		label$3353:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( R$1 == C$1 ) goto label$3355;
	{
		FBSTRING TMP$858$2;
		__builtin_memset( &TMP$858$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$858$2, -1ll, (void*)"Matrix must be square for MXDET", 32ll, 0 );
		EVALERROR_( &TMP$858$2 );
		fb_StrDelete( (FBSTRING*)&TMP$858$2 );
		fb$result$1 = 0x0p+0;
		goto label$3351;
		label$3355:;
	}
	struct $8FBARRAY1IdE M$1;
	*(double**)&M$1 = (double*)0ull;
	*(double**)((uint8*)&M$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&M$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&M$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&M$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&M$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&M$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&M$1, 8ull, -1, 0, 1ull, 0ll, (R$1 * R$1) + -1ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	{
		I$1 = 0ll;
		int64 TMP$859$2;
		TMP$859$2 = (R$1 * R$1) + -1ll;
		goto label$3356;
		label$3359:;
		{
			*(double*)((I$1 << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$1 << (3ll & 63ll)));
		}
		label$3357:;
		I$1 = I$1 + 1ll;
		label$3356:;
		if( I$1 <= TMP$859$2 ) goto label$3359;
		label$3358:;
	}
	double DET$1;
	DET$1 = 0x1.p+0;
	{
		int64 K$2;
		K$2 = 0ll;
		int64 TMP$860$2;
		TMP$860$2 = R$1 + -1ll;
		goto label$3360;
		label$3363:;
		{
			int64 PIVROW$3;
			PIVROW$3 = K$2;
			double MAXVAL$3;
			MAXVAL$3 = __builtin_fabs( *(double*)((((K$2 * R$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) );
			{
				I$1 = K$2 + 1ll;
				int64 TMP$861$4;
				TMP$861$4 = R$1 + -1ll;
				goto label$3364;
				label$3367:;
				{
					if( __builtin_fabs( *(double*)((((I$1 * R$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) ) <= MAXVAL$3 ) goto label$3369;
					{
						MAXVAL$3 = __builtin_fabs( *(double*)((((I$1 * R$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) );
						PIVROW$3 = I$1;
						label$3369:;
					}
				}
				label$3365:;
				I$1 = I$1 + 1ll;
				label$3364:;
				if( I$1 <= TMP$861$4 ) goto label$3367;
				label$3366:;
			}
			if( MAXVAL$3 >= 0x1.19799812DEA11p-40 ) goto label$3371;
			{
				fb$result$1 = 0x0p+0;
				fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
				goto label$3351;
				label$3371:;
			}
			if( PIVROW$3 == K$2 ) goto label$3373;
			{
				{
					J$1 = K$2;
					int64 TMP$862$5;
					TMP$862$5 = R$1 + -1ll;
					goto label$3374;
					label$3377:;
					{
						{
							double TMP$863$7;
							TMP$863$7 = *(double*)((((K$2 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1);
							*(double*)((((K$2 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((((PIVROW$3 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1);
							*(double*)((((PIVROW$3 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = TMP$863$7;
						}
					}
					label$3375:;
					J$1 = J$1 + 1ll;
					label$3374:;
					if( J$1 <= TMP$862$5 ) goto label$3377;
					label$3376:;
				}
				DET$1 = -DET$1;
			}
			label$3373:;
			label$3372:;
			double PIV$3;
			PIV$3 = *(double*)((((K$2 * R$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1);
			DET$1 = DET$1 * PIV$3;
			{
				I$1 = K$2 + 1ll;
				int64 TMP$864$4;
				TMP$864$4 = R$1 + -1ll;
				goto label$3378;
				label$3381:;
				{
					double FACTOR$5;
					FACTOR$5 = *(double*)((((I$1 * R$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) / PIV$3;
					{
						J$1 = K$2 + 1ll;
						int64 TMP$865$6;
						TMP$865$6 = R$1 + -1ll;
						goto label$3382;
						label$3385:;
						{
							*(double*)((((I$1 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((((I$1 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) - (FACTOR$5 * *(double*)((((K$2 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1));
						}
						label$3383:;
						J$1 = J$1 + 1ll;
						label$3382:;
						if( J$1 <= TMP$865$6 ) goto label$3385;
						label$3384:;
					}
				}
				label$3379:;
				I$1 = I$1 + 1ll;
				label$3378:;
				if( I$1 <= TMP$864$4 ) goto label$3381;
				label$3380:;
			}
		}
		label$3361:;
		K$2 = K$2 + 1ll;
		label$3360:;
		if( K$2 <= TMP$860$2 ) goto label$3363;
		label$3362:;
	}
	fb$result$1 = DET$1;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
	goto label$3351;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
	label$3351:;
	return fb$result$1;
}

double MXINV_( FBSTRING* ANAME$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3386:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3389;
	{
		FBSTRING TMP$867$2;
		__builtin_memset( &TMP$867$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$867$2, -1ll, (void*)"Invalid 2D numeric matrix in MXINV", 35ll, 0 );
		EVALERROR_( &TMP$867$2 );
		fb_StrDelete( (FBSTRING*)&TMP$867$2 );
		fb$result$1 = 0x0p+0;
		goto label$3387;
		label$3389:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( R$1 == C$1 ) goto label$3391;
	{
		FBSTRING TMP$869$2;
		__builtin_memset( &TMP$869$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$869$2, -1ll, (void*)"Matrix must be square for MXINV", 32ll, 0 );
		EVALERROR_( &TMP$869$2 );
		fb_StrDelete( (FBSTRING*)&TMP$869$2 );
		fb$result$1 = 0x0p+0;
		goto label$3387;
		label$3391:;
	}
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	struct $8FBARRAY1IdE AUG$1;
	*(double**)&AUG$1 = (double*)0ull;
	*(double**)((uint8*)&AUG$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&AUG$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&AUG$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&AUG$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&AUG$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&AUG$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&AUG$1, 8ull, -1, 0, 1ull, 0ll, ((R$1 * R$1) << (1ll & 63ll)) + -1ll );
	int64 W$1;
	W$1 = R$1 << (1ll & 63ll);
	{
		I$1 = 0ll;
		int64 TMP$870$2;
		TMP$870$2 = R$1 + -1ll;
		goto label$3392;
		label$3395:;
		{
			{
				J$1 = 0ll;
				int64 TMP$871$4;
				TMP$871$4 = R$1 + -1ll;
				goto label$3396;
				label$3399:;
				{
					*(double*)((((I$1 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$1 * R$1) + J$1) << (3ll & 63ll)));
				}
				label$3397:;
				J$1 = J$1 + 1ll;
				label$3396:;
				if( J$1 <= TMP$871$4 ) goto label$3399;
				label$3398:;
			}
			*(double*)(((((I$1 * W$1) + R$1) + I$1) << (3ll & 63ll)) + *(int64*)&AUG$1) = 0x1.p+0;
		}
		label$3393:;
		I$1 = I$1 + 1ll;
		label$3392:;
		if( I$1 <= TMP$870$2 ) goto label$3395;
		label$3394:;
	}
	{
		int64 K$2;
		K$2 = 0ll;
		int64 TMP$872$2;
		TMP$872$2 = R$1 + -1ll;
		goto label$3400;
		label$3403:;
		{
			int64 PIVROW$3;
			PIVROW$3 = K$2;
			double MAXVAL$3;
			MAXVAL$3 = __builtin_fabs( *(double*)((((K$2 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&AUG$1) );
			{
				I$1 = K$2 + 1ll;
				int64 TMP$873$4;
				TMP$873$4 = R$1 + -1ll;
				goto label$3404;
				label$3407:;
				{
					if( __builtin_fabs( *(double*)((((I$1 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&AUG$1) ) <= MAXVAL$3 ) goto label$3409;
					{
						MAXVAL$3 = __builtin_fabs( *(double*)((((I$1 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&AUG$1) );
						PIVROW$3 = I$1;
						label$3409:;
					}
				}
				label$3405:;
				I$1 = I$1 + 1ll;
				label$3404:;
				if( I$1 <= TMP$873$4 ) goto label$3407;
				label$3406:;
			}
			if( MAXVAL$3 >= 0x1.19799812DEA11p-40 ) goto label$3411;
			{
				fb$result$1 = 0x0p+0;
				fb_ArrayErase( (struct $7FBARRAYIvE*)&AUG$1 );
				goto label$3387;
				label$3411:;
			}
			if( PIVROW$3 == K$2 ) goto label$3413;
			{
				{
					J$1 = 0ll;
					int64 TMP$874$5;
					TMP$874$5 = W$1 + -1ll;
					goto label$3414;
					label$3417:;
					{
						{
							double TMP$875$7;
							TMP$875$7 = *(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1);
							*(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1) = *(double*)((((PIVROW$3 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1);
							*(double*)((((PIVROW$3 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1) = TMP$875$7;
						}
					}
					label$3415:;
					J$1 = J$1 + 1ll;
					label$3414:;
					if( J$1 <= TMP$874$5 ) goto label$3417;
					label$3416:;
				}
			}
			label$3413:;
			label$3412:;
			double PIV$3;
			PIV$3 = *(double*)((((K$2 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&AUG$1);
			{
				J$1 = 0ll;
				int64 TMP$876$4;
				TMP$876$4 = W$1 + -1ll;
				goto label$3418;
				label$3421:;
				{
					*(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1) = *(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1) / PIV$3;
				}
				label$3419:;
				J$1 = J$1 + 1ll;
				label$3418:;
				if( J$1 <= TMP$876$4 ) goto label$3421;
				label$3420:;
			}
			{
				I$1 = 0ll;
				int64 TMP$877$4;
				TMP$877$4 = R$1 + -1ll;
				goto label$3422;
				label$3425:;
				{
					if( I$1 == K$2 ) goto label$3427;
					{
						double FACTOR$6;
						FACTOR$6 = *(double*)((((I$1 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&AUG$1);
						{
							J$1 = 0ll;
							int64 TMP$878$7;
							TMP$878$7 = W$1 + -1ll;
							goto label$3428;
							label$3431:;
							{
								*(double*)((((I$1 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1) = *(double*)((((I$1 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1) - (FACTOR$6 * *(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1));
							}
							label$3429:;
							J$1 = J$1 + 1ll;
							label$3428:;
							if( J$1 <= TMP$878$7 ) goto label$3431;
							label$3430:;
						}
					}
					label$3427:;
					label$3426:;
				}
				label$3423:;
				I$1 = I$1 + 1ll;
				label$3422:;
				if( I$1 <= TMP$877$4 ) goto label$3425;
				label$3424:;
			}
		}
		label$3401:;
		K$2 = K$2 + 1ll;
		label$3400:;
		if( K$2 <= TMP$872$2 ) goto label$3403;
		label$3402:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$118 = MXENSURE2D_( DESTNAME$1, R$1, R$1 );
	DST$1 = vr$118;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3433;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&AUG$1 );
		goto label$3387;
		label$3433:;
	}
	{
		I$1 = 0ll;
		int64 TMP$879$2;
		TMP$879$2 = R$1 + -1ll;
		goto label$3434;
		label$3437:;
		{
			{
				J$1 = 0ll;
				int64 TMP$880$4;
				TMP$880$4 = R$1 + -1ll;
				goto label$3438;
				label$3441:;
				{
					*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (((I$1 * R$1) + J$1) << (3ll & 63ll))) = *(double*)(((((I$1 * W$1) + R$1) + J$1) << (3ll & 63ll)) + *(int64*)&AUG$1);
				}
				label$3439:;
				J$1 = J$1 + 1ll;
				label$3438:;
				if( J$1 <= TMP$880$4 ) goto label$3441;
				label$3440:;
			}
		}
		label$3435:;
		I$1 = I$1 + 1ll;
		label$3434:;
		if( I$1 <= TMP$879$2 ) goto label$3437;
		label$3436:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&AUG$1 );
	goto label$3387;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&AUG$1 );
	label$3387:;
	return fb$result$1;
}

double MXSOLVE_( FBSTRING* ANAME$1, FBSTRING* BNAME$1, FBSTRING* XNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3442:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 2ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 0ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3445;
	{
		FBSTRING TMP$882$2;
		__builtin_memset( &TMP$882$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$882$2, -1ll, (void*)"Invalid vector/matrix in MXSOLVE", 33ll, 0 );
		EVALERROR_( &TMP$882$2 );
		fb_StrDelete( (FBSTRING*)&TMP$882$2 );
		fb$result$1 = 0x0p+0;
		goto label$3443;
	}
	label$3445:;
	label$3444:;
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( R$1 == C$1 ) goto label$3447;
	{
		FBSTRING TMP$884$2;
		__builtin_memset( &TMP$884$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$884$2, -1ll, (void*)"MXSOLVE requires a square coefficient matrix A", 47ll, 0 );
		EVALERROR_( &TMP$884$2 );
		fb_StrDelete( (FBSTRING*)&TMP$884$2 );
		fb$result$1 = 0x0p+0;
		goto label$3443;
		label$3447:;
	}
	int64 BLEN$1;
	BLEN$1 = (*(int64*)((uint8*)B$1 + 48ll) - *(int64*)((uint8*)B$1 + 40ll)) + 1ll;
	if( ((int64)-(*(int64*)((uint8*)B$1 + 32ll) != 1ll) | (int64)-(BLEN$1 != R$1)) == 0ll ) goto label$3449;
	{
		FBSTRING TMP$886$2;
		__builtin_memset( &TMP$886$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$886$2, -1ll, (void*)"Dimension mismatch in MXSOLVE (size of b must match rows of A)", 63ll, 0 );
		EVALERROR_( &TMP$886$2 );
		fb_StrDelete( (FBSTRING*)&TMP$886$2 );
		fb$result$1 = 0x0p+0;
		goto label$3443;
	}
	label$3449:;
	label$3448:;
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	struct $8FBARRAY1IdE M$1;
	*(double**)&M$1 = (double*)0ull;
	*(double**)((uint8*)&M$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&M$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&M$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&M$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&M$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&M$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&M$1, 8ull, -1, 0, 1ull, 0ll, (R$1 * (R$1 + 1ll)) + -1ll );
	int64 W$1;
	W$1 = R$1 + 1ll;
	{
		I$1 = 0ll;
		int64 TMP$887$2;
		TMP$887$2 = R$1 + -1ll;
		goto label$3450;
		label$3453:;
		{
			{
				J$1 = 0ll;
				int64 TMP$888$4;
				TMP$888$4 = R$1 + -1ll;
				goto label$3454;
				label$3457:;
				{
					*(double*)((((I$1 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$1 * R$1) + J$1) << (3ll & 63ll)));
				}
				label$3455:;
				J$1 = J$1 + 1ll;
				label$3454:;
				if( J$1 <= TMP$888$4 ) goto label$3457;
				label$3456:;
			}
			*(double*)((((I$1 * W$1) + R$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + ((I$1 - *(int64*)((uint8*)B$1 + 40ll)) << (3ll & 63ll)));
		}
		label$3451:;
		I$1 = I$1 + 1ll;
		label$3450:;
		if( I$1 <= TMP$887$2 ) goto label$3453;
		label$3452:;
	}
	{
		int64 K$2;
		K$2 = 0ll;
		int64 TMP$889$2;
		TMP$889$2 = R$1 + -1ll;
		goto label$3458;
		label$3461:;
		{
			int64 PIVROW$3;
			PIVROW$3 = K$2;
			double MAXVAL$3;
			MAXVAL$3 = __builtin_fabs( *(double*)((((K$2 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) );
			{
				I$1 = K$2 + 1ll;
				int64 TMP$890$4;
				TMP$890$4 = R$1 + -1ll;
				goto label$3462;
				label$3465:;
				{
					if( __builtin_fabs( *(double*)((((I$1 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) ) <= MAXVAL$3 ) goto label$3467;
					{
						MAXVAL$3 = __builtin_fabs( *(double*)((((I$1 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) );
						PIVROW$3 = I$1;
						label$3467:;
					}
				}
				label$3463:;
				I$1 = I$1 + 1ll;
				label$3462:;
				if( I$1 <= TMP$890$4 ) goto label$3465;
				label$3464:;
			}
			if( MAXVAL$3 >= 0x1.19799812DEA11p-40 ) goto label$3469;
			{
				fb$result$1 = 0x0p+0;
				fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
				goto label$3443;
				label$3469:;
			}
			if( PIVROW$3 == K$2 ) goto label$3471;
			{
				{
					J$1 = K$2;
					int64 TMP$891$5;
					TMP$891$5 = W$1 + -1ll;
					goto label$3472;
					label$3475:;
					{
						{
							double TMP$892$7;
							TMP$892$7 = *(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1);
							*(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((((PIVROW$3 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1);
							*(double*)((((PIVROW$3 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = TMP$892$7;
						}
					}
					label$3473:;
					J$1 = J$1 + 1ll;
					label$3472:;
					if( J$1 <= TMP$891$5 ) goto label$3475;
					label$3474:;
				}
			}
			label$3471:;
			label$3470:;
			{
				I$1 = K$2 + 1ll;
				int64 TMP$893$4;
				TMP$893$4 = R$1 + -1ll;
				goto label$3476;
				label$3479:;
				{
					double FACTOR$5;
					FACTOR$5 = *(double*)((((I$1 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1) / *(double*)((((K$2 * W$1) + K$2) << (3ll & 63ll)) + *(int64*)&M$1);
					{
						J$1 = K$2 + 1ll;
						int64 TMP$894$6;
						TMP$894$6 = W$1 + -1ll;
						goto label$3480;
						label$3483:;
						{
							*(double*)((((I$1 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((((I$1 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) - (FACTOR$5 * *(double*)((((K$2 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1));
						}
						label$3481:;
						J$1 = J$1 + 1ll;
						label$3480:;
						if( J$1 <= TMP$894$6 ) goto label$3483;
						label$3482:;
					}
				}
				label$3477:;
				I$1 = I$1 + 1ll;
				label$3476:;
				if( I$1 <= TMP$893$4 ) goto label$3479;
				label$3478:;
			}
		}
		label$3459:;
		K$2 = K$2 + 1ll;
		label$3458:;
		if( K$2 <= TMP$889$2 ) goto label$3461;
		label$3460:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$129 = MXENSURE1D_( XNAME$1, R$1 );
	DST$1 = vr$129;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3485;
	{
		FBSTRING TMP$896$2;
		__builtin_memset( &TMP$896$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$896$2, -1ll, (void*)"Type mismatch in MXSOLVE destination", 37ll, 0 );
		EVALERROR_( &TMP$896$2 );
		fb_StrDelete( (FBSTRING*)&TMP$896$2 );
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
		goto label$3443;
		label$3485:;
	}
	{
		I$1 = R$1 + -1ll;
		goto label$3486;
		label$3489:;
		{
			double ACC$3;
			ACC$3 = *(double*)((((I$1 * W$1) + R$1) << (3ll & 63ll)) + *(int64*)&M$1);
			{
				J$1 = I$1 + 1ll;
				int64 TMP$897$4;
				TMP$897$4 = R$1 + -1ll;
				goto label$3490;
				label$3493:;
				{
					ACC$3 = ACC$3 - (*(double*)((((I$1 * W$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) * *(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (J$1 << (3ll & 63ll))));
				}
				label$3491:;
				J$1 = J$1 + 1ll;
				label$3490:;
				if( J$1 <= TMP$897$4 ) goto label$3493;
				label$3492:;
			}
			*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (I$1 << (3ll & 63ll))) = ACC$3 / *(double*)((((I$1 * W$1) + I$1) << (3ll & 63ll)) + *(int64*)&M$1);
		}
		label$3487:;
		I$1 = I$1 + -1ll;
		label$3486:;
		if( I$1 >= 0ll ) goto label$3489;
		label$3488:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
	goto label$3443;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
	label$3443:;
	return fb$result$1;
}

double MXLU_( FBSTRING* ANAME$1, FBSTRING* LNAME$1, FBSTRING* UNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3494:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3497;
	{
		FBSTRING TMP$899$2;
		__builtin_memset( &TMP$899$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$899$2, -1ll, (void*)"Invalid 2D numeric matrix in MXLU", 34ll, 0 );
		EVALERROR_( &TMP$899$2 );
		fb_StrDelete( (FBSTRING*)&TMP$899$2 );
		fb$result$1 = 0x0p+0;
		goto label$3495;
		label$3497:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( R$1 == C$1 ) goto label$3499;
	{
		FBSTRING TMP$901$2;
		__builtin_memset( &TMP$901$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$901$2, -1ll, (void*)"Matrix must be square for MXLU", 31ll, 0 );
		EVALERROR_( &TMP$901$2 );
		fb_StrDelete( (FBSTRING*)&TMP$901$2 );
		fb$result$1 = 0x0p+0;
		goto label$3495;
		label$3499:;
	}
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	int64 K$1;
	__builtin_memset( &K$1, 0, 8ll );
	struct $8FBARRAY1IdE L$1;
	*(double**)&L$1 = (double*)0ull;
	*(double**)((uint8*)&L$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&L$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&L$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&L$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&L$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&L$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&L$1, 8ull, -1, 0, 1ull, 0ll, (R$1 * R$1) + -1ll );
	struct $8FBARRAY1IdE U$1;
	*(double**)&U$1 = (double*)0ull;
	*(double**)((uint8*)&U$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&U$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&U$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&U$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&U$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&U$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&U$1, 8ull, -1, 0, 1ull, 0ll, (R$1 * R$1) + -1ll );
	{
		I$1 = 0ll;
		int64 TMP$902$2;
		TMP$902$2 = R$1 + -1ll;
		goto label$3500;
		label$3503:;
		{
			{
				K$1 = I$1;
				int64 TMP$903$4;
				TMP$903$4 = R$1 + -1ll;
				goto label$3504;
				label$3507:;
				{
					double SUMU$5;
					SUMU$5 = 0x0p+0;
					{
						J$1 = 0ll;
						int64 TMP$904$6;
						TMP$904$6 = I$1 + -1ll;
						goto label$3508;
						label$3511:;
						{
							SUMU$5 = SUMU$5 + (*(double*)((((I$1 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&L$1) * *(double*)((((J$1 * R$1) + K$1) << (3ll & 63ll)) + *(int64*)&U$1));
						}
						label$3509:;
						J$1 = J$1 + 1ll;
						label$3508:;
						if( J$1 <= TMP$904$6 ) goto label$3511;
						label$3510:;
					}
					*(double*)((((I$1 * R$1) + K$1) << (3ll & 63ll)) + *(int64*)&U$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$1 * R$1) + K$1) << (3ll & 63ll))) - SUMU$5;
				}
				label$3505:;
				K$1 = K$1 + 1ll;
				label$3504:;
				if( K$1 <= TMP$903$4 ) goto label$3507;
				label$3506:;
			}
			if( __builtin_fabs( *(double*)((((I$1 * R$1) + I$1) << (3ll & 63ll)) + *(int64*)&U$1) ) >= 0x1.19799812DEA11p-40 ) goto label$3513;
			{
				FBSTRING TMP$906$4;
				__builtin_memset( &TMP$906$4, 0, 24ll );
				fb_StrAssign( (void*)&TMP$906$4, -1ll, (void*)"Zero pivot encountered in MXLU", 31ll, 0 );
				EVALERROR_( &TMP$906$4 );
				fb_StrDelete( (FBSTRING*)&TMP$906$4 );
				fb$result$1 = 0x0p+0;
				fb_ArrayErase( (struct $7FBARRAYIvE*)&U$1 );
				fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
				goto label$3495;
				label$3513:;
			}
			*(double*)((((I$1 * R$1) + I$1) << (3ll & 63ll)) + *(int64*)&L$1) = 0x1.p+0;
			{
				K$1 = I$1 + 1ll;
				int64 TMP$907$4;
				TMP$907$4 = R$1 + -1ll;
				goto label$3514;
				label$3517:;
				{
					double SUML$5;
					SUML$5 = 0x0p+0;
					{
						J$1 = 0ll;
						int64 TMP$908$6;
						TMP$908$6 = I$1 + -1ll;
						goto label$3518;
						label$3521:;
						{
							SUML$5 = SUML$5 + (*(double*)((((K$1 * R$1) + J$1) << (3ll & 63ll)) + *(int64*)&L$1) * *(double*)((((J$1 * R$1) + I$1) << (3ll & 63ll)) + *(int64*)&U$1));
						}
						label$3519:;
						J$1 = J$1 + 1ll;
						label$3518:;
						if( J$1 <= TMP$908$6 ) goto label$3521;
						label$3520:;
					}
					*(double*)((((K$1 * R$1) + I$1) << (3ll & 63ll)) + *(int64*)&L$1) = (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((K$1 * R$1) + I$1) << (3ll & 63ll))) - SUML$5) / *(double*)((((I$1 * R$1) + I$1) << (3ll & 63ll)) + *(int64*)&U$1);
				}
				label$3515:;
				K$1 = K$1 + 1ll;
				label$3514:;
				if( K$1 <= TMP$907$4 ) goto label$3517;
				label$3516:;
			}
		}
		label$3501:;
		I$1 = I$1 + 1ll;
		label$3500:;
		if( I$1 <= TMP$902$2 ) goto label$3503;
		label$3502:;
	}
	struct $10ARRAYITEMT* DSTL$1;
	struct $10ARRAYITEMT* vr$98 = MXENSURE2D_( LNAME$1, R$1, R$1 );
	DSTL$1 = vr$98;
	struct $10ARRAYITEMT* DSTU$1;
	struct $10ARRAYITEMT* vr$99 = MXENSURE2D_( UNAME$1, R$1, R$1 );
	DSTU$1 = vr$99;
	if( ((int64)-(DSTL$1 == (struct $10ARRAYITEMT*)0ull) | (int64)-(DSTU$1 == (struct $10ARRAYITEMT*)0ull)) == 0ll ) goto label$3523;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&U$1 );
		fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
		goto label$3495;
		label$3523:;
	}
	{
		int64 IDX$2;
		IDX$2 = 0ll;
		int64 TMP$909$2;
		TMP$909$2 = (R$1 * R$1) + -1ll;
		goto label$3524;
		label$3527:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DSTL$1 + 72ll) + (IDX$2 << (3ll & 63ll))) = *(double*)((IDX$2 << (3ll & 63ll)) + *(int64*)&L$1);
			*(double*)((uint8*)*(double**)((uint8*)DSTU$1 + 72ll) + (IDX$2 << (3ll & 63ll))) = *(double*)((IDX$2 << (3ll & 63ll)) + *(int64*)&U$1);
		}
		label$3525:;
		IDX$2 = IDX$2 + 1ll;
		label$3524:;
		if( IDX$2 <= TMP$909$2 ) goto label$3527;
		label$3526:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&U$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
	goto label$3495;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&U$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
	label$3495:;
	return fb$result$1;
}

double MXQR_( FBSTRING* ANAME$1, FBSTRING* QNAME$1, FBSTRING* RNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3528:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3531;
	{
		FBSTRING TMP$911$2;
		__builtin_memset( &TMP$911$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$911$2, -1ll, (void*)"Invalid 2D numeric matrix in MXQR", 34ll, 0 );
		EVALERROR_( &TMP$911$2 );
		fb_StrDelete( (FBSTRING*)&TMP$911$2 );
		fb$result$1 = 0x0p+0;
		goto label$3529;
		label$3531:;
	}
	int64 M$1;
	__builtin_memset( &M$1, 0, 8ll );
	int64 N$1;
	__builtin_memset( &N$1, 0, 8ll );
	MXSHAPE_( A$1, &M$1, &N$1 );
	if( M$1 >= N$1 ) goto label$3533;
	{
		FBSTRING TMP$913$2;
		__builtin_memset( &TMP$913$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$913$2, -1ll, (void*)"MXQR requires rows >= columns", 30ll, 0 );
		EVALERROR_( &TMP$913$2 );
		fb_StrDelete( (FBSTRING*)&TMP$913$2 );
		fb$result$1 = 0x0p+0;
		goto label$3529;
		label$3533:;
	}
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	struct $8FBARRAY1IdE Q$1;
	*(double**)&Q$1 = (double*)0ull;
	*(double**)((uint8*)&Q$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&Q$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&Q$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&Q$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&Q$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&Q$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&Q$1, 8ull, -1, 0, 1ull, 0ll, (M$1 * N$1) + -1ll );
	struct $8FBARRAY1IdE R$1;
	*(double**)&R$1 = (double*)0ull;
	*(double**)((uint8*)&R$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&R$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&R$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&R$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&R$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&R$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&R$1, 8ull, -1, 0, 1ull, 0ll, (N$1 * N$1) + -1ll );
	{
		I$1 = 0ll;
		int64 TMP$914$2;
		TMP$914$2 = (M$1 * N$1) + -1ll;
		goto label$3534;
		label$3537:;
		{
			*(double*)((I$1 << (3ll & 63ll)) + *(int64*)&Q$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$1 << (3ll & 63ll)));
		}
		label$3535:;
		I$1 = I$1 + 1ll;
		label$3534:;
		if( I$1 <= TMP$914$2 ) goto label$3537;
		label$3536:;
	}
	{
		int64 K$2;
		K$2 = 0ll;
		int64 TMP$915$2;
		TMP$915$2 = N$1 + -1ll;
		goto label$3538;
		label$3541:;
		{
			double NORMSQ$3;
			NORMSQ$3 = 0x0p+0;
			{
				I$1 = 0ll;
				int64 TMP$916$4;
				TMP$916$4 = M$1 + -1ll;
				goto label$3542;
				label$3545:;
				{
					NORMSQ$3 = NORMSQ$3 + (*(double*)((((I$1 * N$1) + K$2) << (3ll & 63ll)) + *(int64*)&Q$1) * *(double*)((((I$1 * N$1) + K$2) << (3ll & 63ll)) + *(int64*)&Q$1));
				}
				label$3543:;
				I$1 = I$1 + 1ll;
				label$3542:;
				if( I$1 <= TMP$916$4 ) goto label$3545;
				label$3544:;
			}
			double RKK$3;
			RKK$3 = __builtin_sqrt( NORMSQ$3 );
			if( RKK$3 >= 0x1.19799812DEA11p-40 ) goto label$3547;
			{
				FBSTRING TMP$918$4;
				__builtin_memset( &TMP$918$4, 0, 24ll );
				fb_StrAssign( (void*)&TMP$918$4, -1ll, (void*)"Linearly dependent columns in MXQR", 35ll, 0 );
				EVALERROR_( &TMP$918$4 );
				fb_StrDelete( (FBSTRING*)&TMP$918$4 );
				fb$result$1 = 0x0p+0;
				fb_ArrayErase( (struct $7FBARRAYIvE*)&R$1 );
				fb_ArrayErase( (struct $7FBARRAYIvE*)&Q$1 );
				goto label$3529;
				label$3547:;
			}
			*(double*)((((K$2 * N$1) + K$2) << (3ll & 63ll)) + *(int64*)&R$1) = RKK$3;
			{
				I$1 = 0ll;
				int64 TMP$919$4;
				TMP$919$4 = M$1 + -1ll;
				goto label$3548;
				label$3551:;
				{
					*(double*)((((I$1 * N$1) + K$2) << (3ll & 63ll)) + *(int64*)&Q$1) = *(double*)((((I$1 * N$1) + K$2) << (3ll & 63ll)) + *(int64*)&Q$1) / RKK$3;
				}
				label$3549:;
				I$1 = I$1 + 1ll;
				label$3548:;
				if( I$1 <= TMP$919$4 ) goto label$3551;
				label$3550:;
			}
			{
				J$1 = K$2 + 1ll;
				int64 TMP$920$4;
				TMP$920$4 = N$1 + -1ll;
				goto label$3552;
				label$3555:;
				{
					double DOTVAL$5;
					DOTVAL$5 = 0x0p+0;
					{
						I$1 = 0ll;
						int64 TMP$921$6;
						TMP$921$6 = M$1 + -1ll;
						goto label$3556;
						label$3559:;
						{
							DOTVAL$5 = DOTVAL$5 + (*(double*)((((I$1 * N$1) + K$2) << (3ll & 63ll)) + *(int64*)&Q$1) * *(double*)((((I$1 * N$1) + J$1) << (3ll & 63ll)) + *(int64*)&Q$1));
						}
						label$3557:;
						I$1 = I$1 + 1ll;
						label$3556:;
						if( I$1 <= TMP$921$6 ) goto label$3559;
						label$3558:;
					}
					*(double*)((((K$2 * N$1) + J$1) << (3ll & 63ll)) + *(int64*)&R$1) = DOTVAL$5;
					{
						I$1 = 0ll;
						int64 TMP$922$6;
						TMP$922$6 = M$1 + -1ll;
						goto label$3560;
						label$3563:;
						{
							*(double*)((((I$1 * N$1) + J$1) << (3ll & 63ll)) + *(int64*)&Q$1) = *(double*)((((I$1 * N$1) + J$1) << (3ll & 63ll)) + *(int64*)&Q$1) - (DOTVAL$5 * *(double*)((((I$1 * N$1) + K$2) << (3ll & 63ll)) + *(int64*)&Q$1));
						}
						label$3561:;
						I$1 = I$1 + 1ll;
						label$3560:;
						if( I$1 <= TMP$922$6 ) goto label$3563;
						label$3562:;
					}
				}
				label$3553:;
				J$1 = J$1 + 1ll;
				label$3552:;
				if( J$1 <= TMP$920$4 ) goto label$3555;
				label$3554:;
			}
		}
		label$3539:;
		K$2 = K$2 + 1ll;
		label$3538:;
		if( K$2 <= TMP$915$2 ) goto label$3541;
		label$3540:;
	}
	struct $10ARRAYITEMT* DSTQ$1;
	struct $10ARRAYITEMT* vr$105 = MXENSURE2D_( QNAME$1, M$1, N$1 );
	DSTQ$1 = vr$105;
	struct $10ARRAYITEMT* DSTR$1;
	struct $10ARRAYITEMT* vr$106 = MXENSURE2D_( RNAME$1, N$1, N$1 );
	DSTR$1 = vr$106;
	if( ((int64)-(DSTQ$1 == (struct $10ARRAYITEMT*)0ull) | (int64)-(DSTR$1 == (struct $10ARRAYITEMT*)0ull)) == 0ll ) goto label$3565;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&R$1 );
		fb_ArrayErase( (struct $7FBARRAYIvE*)&Q$1 );
		goto label$3529;
		label$3565:;
	}
	{
		int64 IDX$2;
		IDX$2 = 0ll;
		int64 TMP$923$2;
		TMP$923$2 = (M$1 * N$1) + -1ll;
		goto label$3566;
		label$3569:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DSTQ$1 + 72ll) + (IDX$2 << (3ll & 63ll))) = *(double*)((IDX$2 << (3ll & 63ll)) + *(int64*)&Q$1);
		}
		label$3567:;
		IDX$2 = IDX$2 + 1ll;
		label$3566:;
		if( IDX$2 <= TMP$923$2 ) goto label$3569;
		label$3568:;
	}
	{
		int64 IDX$2;
		IDX$2 = 0ll;
		int64 TMP$924$2;
		TMP$924$2 = (N$1 * N$1) + -1ll;
		goto label$3570;
		label$3573:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DSTR$1 + 72ll) + (IDX$2 << (3ll & 63ll))) = *(double*)((IDX$2 << (3ll & 63ll)) + *(int64*)&R$1);
		}
		label$3571:;
		IDX$2 = IDX$2 + 1ll;
		label$3570:;
		if( IDX$2 <= TMP$924$2 ) goto label$3573;
		label$3572:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&R$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&Q$1 );
	goto label$3529;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&R$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&Q$1 );
	label$3529:;
	return fb$result$1;
}

double MXRANK_( FBSTRING* ANAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3574:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3577;
	{
		FBSTRING TMP$926$2;
		__builtin_memset( &TMP$926$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$926$2, -1ll, (void*)"Invalid 2D numeric matrix", 26ll, 0 );
		EVALERROR_( &TMP$926$2 );
		fb_StrDelete( (FBSTRING*)&TMP$926$2 );
		fb$result$1 = 0x0p+0;
		goto label$3575;
		label$3577:;
	}
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	struct $8FBARRAY1IdE M$1;
	*(double**)&M$1 = (double*)0ull;
	*(double**)((uint8*)&M$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&M$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&M$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&M$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&M$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&M$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&M$1, 8ull, -1, 0, 1ull, 0ll, (R$1 * C$1) + -1ll );
	{
		I$1 = 0ll;
		int64 TMP$927$2;
		TMP$927$2 = (R$1 * C$1) + -1ll;
		goto label$3578;
		label$3581:;
		{
			*(double*)((I$1 << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$1 << (3ll & 63ll)));
		}
		label$3579:;
		I$1 = I$1 + 1ll;
		label$3578:;
		if( I$1 <= TMP$927$2 ) goto label$3581;
		label$3580:;
	}
	int64 RANK$1;
	RANK$1 = 0ll;
	int64 ROW$1;
	ROW$1 = 0ll;
	{
		int64 COL$2;
		COL$2 = 0ll;
		int64 TMP$928$2;
		TMP$928$2 = C$1 + -1ll;
		goto label$3582;
		label$3585:;
		{
			if( ROW$1 < R$1 ) goto label$3587;
			{
				goto label$3584;
				label$3587:;
			}
			int64 PIVROW$3;
			PIVROW$3 = ROW$1;
			double MAXVAL$3;
			MAXVAL$3 = __builtin_fabs( *(double*)((((ROW$1 * C$1) + COL$2) << (3ll & 63ll)) + *(int64*)&M$1) );
			{
				I$1 = ROW$1 + 1ll;
				int64 TMP$929$4;
				TMP$929$4 = R$1 + -1ll;
				goto label$3588;
				label$3591:;
				{
					if( __builtin_fabs( *(double*)((((I$1 * C$1) + COL$2) << (3ll & 63ll)) + *(int64*)&M$1) ) <= MAXVAL$3 ) goto label$3593;
					{
						MAXVAL$3 = __builtin_fabs( *(double*)((((I$1 * C$1) + COL$2) << (3ll & 63ll)) + *(int64*)&M$1) );
						PIVROW$3 = I$1;
						label$3593:;
					}
				}
				label$3589:;
				I$1 = I$1 + 1ll;
				label$3588:;
				if( I$1 <= TMP$929$4 ) goto label$3591;
				label$3590:;
			}
			if( MAXVAL$3 >= 0x1.19799812DEA11p-40 ) goto label$3595;
			{
				goto label$3583;
				label$3595:;
			}
			if( PIVROW$3 == ROW$1 ) goto label$3597;
			{
				{
					J$1 = COL$2;
					int64 TMP$930$5;
					TMP$930$5 = C$1 + -1ll;
					goto label$3598;
					label$3601:;
					{
						{
							double TMP$931$7;
							TMP$931$7 = *(double*)((((ROW$1 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1);
							*(double*)((((ROW$1 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((((PIVROW$3 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1);
							*(double*)((((PIVROW$3 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = TMP$931$7;
						}
					}
					label$3599:;
					J$1 = J$1 + 1ll;
					label$3598:;
					if( J$1 <= TMP$930$5 ) goto label$3601;
					label$3600:;
				}
			}
			label$3597:;
			label$3596:;
			{
				I$1 = ROW$1 + 1ll;
				int64 TMP$932$4;
				TMP$932$4 = R$1 + -1ll;
				goto label$3602;
				label$3605:;
				{
					double FACTOR$5;
					FACTOR$5 = *(double*)((((I$1 * C$1) + COL$2) << (3ll & 63ll)) + *(int64*)&M$1) / *(double*)((((ROW$1 * C$1) + COL$2) << (3ll & 63ll)) + *(int64*)&M$1);
					{
						J$1 = COL$2;
						int64 TMP$933$6;
						TMP$933$6 = C$1 + -1ll;
						goto label$3606;
						label$3609:;
						{
							*(double*)((((I$1 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) = *(double*)((((I$1 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1) - (FACTOR$5 * *(double*)((((ROW$1 * C$1) + J$1) << (3ll & 63ll)) + *(int64*)&M$1));
						}
						label$3607:;
						J$1 = J$1 + 1ll;
						label$3606:;
						if( J$1 <= TMP$933$6 ) goto label$3609;
						label$3608:;
					}
				}
				label$3603:;
				I$1 = I$1 + 1ll;
				label$3602:;
				if( I$1 <= TMP$932$4 ) goto label$3605;
				label$3604:;
			}
			RANK$1 = RANK$1 + 1ll;
			ROW$1 = ROW$1 + 1ll;
		}
		label$3583:;
		COL$2 = COL$2 + 1ll;
		label$3582:;
		if( COL$2 <= TMP$928$2 ) goto label$3585;
		label$3584:;
	}
	fb$result$1 = (double)RANK$1;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
	goto label$3575;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&M$1 );
	label$3575:;
	return fb$result$1;
}

double MXPOW_( FBSTRING* ANAME$1, int64 PEXP$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3610:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3613;
	{
		FBSTRING TMP$934$2;
		__builtin_memset( &TMP$934$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$934$2, -1ll, (void*)"Invalid 2D numeric matrix", 26ll, 0 );
		EVALERROR_( &TMP$934$2 );
		fb_StrDelete( (FBSTRING*)&TMP$934$2 );
		fb$result$1 = 0x0p+0;
		goto label$3611;
		label$3613:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( ((int64)-(R$1 != C$1) | (int64)-(PEXP$1 < 0ll)) == 0ll ) goto label$3615;
	{
		FBSTRING TMP$936$2;
		__builtin_memset( &TMP$936$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$936$2, -1ll, (void*)"MXPOW requires square matrix and exponent >= 0", 47ll, 0 );
		EVALERROR_( &TMP$936$2 );
		fb_StrDelete( (FBSTRING*)&TMP$936$2 );
		fb$result$1 = 0x0p+0;
		goto label$3611;
		label$3615:;
	}
	if( PEXP$1 != 0ll ) goto label$3617;
	{
		double vr$19 = MXID_( DESTNAME$1, R$1 );
		fb$result$1 = vr$19;
		goto label$3611;
		label$3617:;
	}
	double vr$20 = MXCOPY_( ANAME$1, DESTNAME$1 );
	if( vr$20 != 0x0p+0 ) goto label$3619;
	{
		fb$result$1 = 0x0p+0;
		goto label$3611;
		label$3619:;
	}
	{
		int64 K$2;
		K$2 = 2ll;
		int64 TMP$937$2;
		TMP$937$2 = PEXP$1;
		goto label$3620;
		label$3623:;
		{
			double vr$21 = MXPROD_( DESTNAME$1, ANAME$1, DESTNAME$1 );
			if( vr$21 != 0x0p+0 ) goto label$3625;
			{
				fb$result$1 = 0x0p+0;
				goto label$3611;
				label$3625:;
			}
		}
		label$3621:;
		K$2 = K$2 + 1ll;
		label$3620:;
		if( K$2 <= TMP$937$2 ) goto label$3623;
		label$3622:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3611;
	label$3611:;
	return fb$result$1;
}

double MXSYM_( FBSTRING* ANAME$1, double TOL$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3626:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3629;
	{
		FBSTRING TMP$939$2;
		__builtin_memset( &TMP$939$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$939$2, -1ll, (void*)"Invalid 2D numeric matrix in MXSYM", 35ll, 0 );
		EVALERROR_( &TMP$939$2 );
		fb_StrDelete( (FBSTRING*)&TMP$939$2 );
		fb$result$1 = 0x0p+0;
		goto label$3627;
		label$3629:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( R$1 == C$1 ) goto label$3631;
	{
		fb$result$1 = 0x0p+0;
		goto label$3627;
		label$3631:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$940$2;
		TMP$940$2 = R$1 + -1ll;
		goto label$3632;
		label$3635:;
		{
			{
				int64 J$4;
				J$4 = I$2 + 1ll;
				int64 TMP$941$4;
				TMP$941$4 = R$1 + -1ll;
				goto label$3636;
				label$3639:;
				{
					if( __builtin_fabs( (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$2 * R$1) + J$4) << (3ll & 63ll))) - *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((J$4 * R$1) + I$2) << (3ll & 63ll)))) ) <= TOL$1 ) goto label$3641;
					{
						fb$result$1 = 0x0p+0;
						goto label$3627;
						label$3641:;
					}
				}
				label$3637:;
				J$4 = J$4 + 1ll;
				label$3636:;
				if( J$4 <= TMP$941$4 ) goto label$3639;
				label$3638:;
			}
		}
		label$3633:;
		I$2 = I$2 + 1ll;
		label$3632:;
		if( I$2 <= TMP$940$2 ) goto label$3635;
		label$3634:;
	}
	fb$result$1 = 0x1.p+0;
	goto label$3627;
	label$3627:;
	return fb$result$1;
}

double MXJACOBI_( FBSTRING* ANAME$1, FBSTRING* VALSNAME$1, FBSTRING* VECSNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3642:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3645;
	{
		FBSTRING TMP$943$2;
		__builtin_memset( &TMP$943$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$943$2, -1ll, (void*)"Invalid 2D numeric matrix in MXJACOBI", 38ll, 0 );
		EVALERROR_( &TMP$943$2 );
		fb_StrDelete( (FBSTRING*)&TMP$943$2 );
		fb$result$1 = 0x0p+0;
		goto label$3643;
		label$3645:;
	}
	int64 N$1;
	__builtin_memset( &N$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	int64 J$1;
	__builtin_memset( &J$1, 0, 8ll );
	MXSHAPE_( A$1, &N$1, &C$1 );
	if( N$1 == C$1 ) goto label$3647;
	{
		FBSTRING TMP$945$2;
		__builtin_memset( &TMP$945$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$945$2, -1ll, (void*)"Matrix must be square for MXJACOBI", 35ll, 0 );
		EVALERROR_( &TMP$945$2 );
		fb_StrDelete( (FBSTRING*)&TMP$945$2 );
		fb$result$1 = 0x0p+0;
		goto label$3643;
		label$3647:;
	}
	double vr$18 = MXSYM_( ANAME$1, 0x1.12E0BE826D695p-30 );
	if( vr$18 != 0x0p+0 ) goto label$3649;
	{
		FBSTRING TMP$947$2;
		__builtin_memset( &TMP$947$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$947$2, -1ll, (void*)"Matrix must be symmetric for MXJACOBI", 38ll, 0 );
		EVALERROR_( &TMP$947$2 );
		fb_StrDelete( (FBSTRING*)&TMP$947$2 );
		fb$result$1 = 0x0p+0;
		goto label$3643;
		label$3649:;
	}
	struct $8FBARRAY1IdE D$1;
	*(double**)&D$1 = (double*)0ull;
	*(double**)((uint8*)&D$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&D$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&D$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&D$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&D$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&D$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&D$1, 8ull, -1, 0, 1ull, 0ll, (N$1 * N$1) + -1ll );
	struct $8FBARRAY1IdE V$1;
	*(double**)&V$1 = (double*)0ull;
	*(double**)((uint8*)&V$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&V$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&V$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&V$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&V$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&V$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&V$1, 8ull, -1, 0, 1ull, 0ll, (N$1 * N$1) + -1ll );
	{
		I$1 = 0ll;
		int64 TMP$948$2;
		TMP$948$2 = N$1 + -1ll;
		goto label$3650;
		label$3653:;
		{
			{
				J$1 = 0ll;
				int64 TMP$949$4;
				TMP$949$4 = N$1 + -1ll;
				goto label$3654;
				label$3657:;
				{
					double TMP$950$5;
					*(double*)((((I$1 * N$1) + J$1) << (3ll & 63ll)) + *(int64*)&D$1) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$1 * N$1) + J$1) << (3ll & 63ll)));
					if( I$1 != J$1 ) goto label$3658;
					TMP$950$5 = 0x1.p+0;
					goto label$3710;
					label$3658:;
					TMP$950$5 = 0x0p+0;
					label$3710:;
					*(double*)((((I$1 * N$1) + J$1) << (3ll & 63ll)) + *(int64*)&V$1) = TMP$950$5;
				}
				label$3655:;
				J$1 = J$1 + 1ll;
				label$3654:;
				if( J$1 <= TMP$949$4 ) goto label$3657;
				label$3656:;
			}
		}
		label$3651:;
		I$1 = I$1 + 1ll;
		label$3650:;
		if( I$1 <= TMP$948$2 ) goto label$3653;
		label$3652:;
	}
	int64 MAXITER$1;
	MAXITER$1 = (N$1 * N$1) * 50ll;
	int64 ITER$1;
	ITER$1 = 0ll;
	label$3659:;
	if( ITER$1 >= MAXITER$1 ) goto label$3660;
	{
		double TMP$953$2;
		int64 P$2;
		P$2 = 0ll;
		int64 Q$2;
		Q$2 = 1ll;
		double MAXOFF$2;
		MAXOFF$2 = 0x0p+0;
		{
			I$1 = 0ll;
			int64 TMP$951$3;
			TMP$951$3 = N$1 + -1ll;
			goto label$3661;
			label$3664:;
			{
				{
					J$1 = I$1 + 1ll;
					int64 TMP$952$5;
					TMP$952$5 = N$1 + -1ll;
					goto label$3665;
					label$3668:;
					{
						double VABS$6;
						VABS$6 = __builtin_fabs( *(double*)((((I$1 * N$1) + J$1) << (3ll & 63ll)) + *(int64*)&D$1) );
						if( VABS$6 <= MAXOFF$2 ) goto label$3670;
						{
							MAXOFF$2 = VABS$6;
							P$2 = I$1;
							Q$2 = J$1;
						}
						label$3670:;
						label$3669:;
					}
					label$3666:;
					J$1 = J$1 + 1ll;
					label$3665:;
					if( J$1 <= TMP$952$5 ) goto label$3668;
					label$3667:;
				}
			}
			label$3662:;
			I$1 = I$1 + 1ll;
			label$3661:;
			if( I$1 <= TMP$951$3 ) goto label$3664;
			label$3663:;
		}
		if( MAXOFF$2 >= 0x1.C25C268497682p-44 ) goto label$3672;
		{
			goto label$3660;
			label$3672:;
		}
		double APP$2;
		APP$2 = *(double*)((((P$2 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&D$1);
		double AQQ$2;
		AQQ$2 = *(double*)((((Q$2 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&D$1);
		double APQ$2;
		APQ$2 = *(double*)((((P$2 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&D$1);
		double TAU$2;
		TAU$2 = (AQQ$2 - APP$2) / (APQ$2 * 0x1.p+1);
		double T$2;
		if( TAU$2 < 0x0p+0 ) goto label$3673;
		TMP$953$2 = 0x1.p+0 / (TAU$2 + __builtin_sqrt( ((TAU$2 * TAU$2) + 0x1.p+0) ));
		goto label$3711;
		label$3673:;
		TMP$953$2 = -0x1.p+0 / (-TAU$2 + __builtin_sqrt( ((TAU$2 * TAU$2) + 0x1.p+0) ));
		label$3711:;
		T$2 = TMP$953$2;
		double COST$2;
		COST$2 = 0x1.p+0 / __builtin_sqrt( ((T$2 * T$2) + 0x1.p+0) );
		double SINT$2;
		SINT$2 = T$2 * COST$2;
		*(double*)((((P$2 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&D$1) = APP$2 - (T$2 * APQ$2);
		*(double*)((((Q$2 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&D$1) = AQQ$2 + (T$2 * APQ$2);
		*(double*)((((P$2 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&D$1) = 0x0p+0;
		*(double*)((((Q$2 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&D$1) = 0x0p+0;
		{
			int64 K$3;
			K$3 = 0ll;
			int64 TMP$954$3;
			TMP$954$3 = N$1 + -1ll;
			goto label$3674;
			label$3677:;
			{
				if( ((int64)-(K$3 != P$2) & (int64)-(K$3 != Q$2)) == 0ll ) goto label$3679;
				{
					double DKP$5;
					DKP$5 = *(double*)((((K$3 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&D$1);
					double DKQ$5;
					DKQ$5 = *(double*)((((K$3 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&D$1);
					*(double*)((((K$3 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&D$1) = (COST$2 * DKP$5) - (SINT$2 * DKQ$5);
					*(double*)((((P$2 * N$1) + K$3) << (3ll & 63ll)) + *(int64*)&D$1) = *(double*)((((K$3 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&D$1);
					*(double*)((((K$3 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&D$1) = (SINT$2 * DKP$5) + (COST$2 * DKQ$5);
					*(double*)((((Q$2 * N$1) + K$3) << (3ll & 63ll)) + *(int64*)&D$1) = *(double*)((((K$3 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&D$1);
				}
				label$3679:;
				label$3678:;
				double VKP$4;
				VKP$4 = *(double*)((((K$3 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&V$1);
				double VKQ$4;
				VKQ$4 = *(double*)((((K$3 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&V$1);
				*(double*)((((K$3 * N$1) + P$2) << (3ll & 63ll)) + *(int64*)&V$1) = (COST$2 * VKP$4) - (SINT$2 * VKQ$4);
				*(double*)((((K$3 * N$1) + Q$2) << (3ll & 63ll)) + *(int64*)&V$1) = (SINT$2 * VKP$4) + (COST$2 * VKQ$4);
			}
			label$3675:;
			K$3 = K$3 + 1ll;
			label$3674:;
			if( K$3 <= TMP$954$3 ) goto label$3677;
			label$3676:;
		}
		ITER$1 = ITER$1 + 1ll;
	}
	goto label$3659;
	label$3660:;
	struct $8FBARRAY1IdE EIGVALS$1;
	*(double**)&EIGVALS$1 = (double*)0ull;
	*(double**)((uint8*)&EIGVALS$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&EIGVALS$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&EIGVALS$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&EIGVALS$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&EIGVALS$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&EIGVALS$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&EIGVALS$1, 8ull, -1, 0, 1ull, 0ll, N$1 + -1ll );
	{
		I$1 = 0ll;
		int64 TMP$955$2;
		TMP$955$2 = N$1 + -1ll;
		goto label$3680;
		label$3683:;
		{
			*(double*)((I$1 << (3ll & 63ll)) + *(int64*)&EIGVALS$1) = *(double*)((((I$1 * N$1) + I$1) << (3ll & 63ll)) + *(int64*)&D$1);
		}
		label$3681:;
		I$1 = I$1 + 1ll;
		label$3680:;
		if( I$1 <= TMP$955$2 ) goto label$3683;
		label$3682:;
	}
	{
		I$1 = 0ll;
		int64 TMP$956$2;
		TMP$956$2 = N$1 + -2ll;
		goto label$3684;
		label$3687:;
		{
			int64 MAXIDX$3;
			MAXIDX$3 = I$1;
			{
				J$1 = I$1 + 1ll;
				int64 TMP$957$4;
				TMP$957$4 = N$1 + -1ll;
				goto label$3688;
				label$3691:;
				{
					if( *(double*)((J$1 << (3ll & 63ll)) + *(int64*)&EIGVALS$1) <= *(double*)((MAXIDX$3 << (3ll & 63ll)) + *(int64*)&EIGVALS$1) ) goto label$3693;
					{
						MAXIDX$3 = J$1;
						label$3693:;
					}
				}
				label$3689:;
				J$1 = J$1 + 1ll;
				label$3688:;
				if( J$1 <= TMP$957$4 ) goto label$3691;
				label$3690:;
			}
			if( MAXIDX$3 == I$1 ) goto label$3695;
			{
				{
					double TMP$958$5;
					TMP$958$5 = *(double*)((I$1 << (3ll & 63ll)) + *(int64*)&EIGVALS$1);
					*(double*)((I$1 << (3ll & 63ll)) + *(int64*)&EIGVALS$1) = *(double*)((MAXIDX$3 << (3ll & 63ll)) + *(int64*)&EIGVALS$1);
					*(double*)((MAXIDX$3 << (3ll & 63ll)) + *(int64*)&EIGVALS$1) = TMP$958$5;
				}
				{
					int64 R$5;
					R$5 = 0ll;
					int64 TMP$959$5;
					TMP$959$5 = N$1 + -1ll;
					goto label$3696;
					label$3699:;
					{
						{
							double TMP$960$7;
							TMP$960$7 = *(double*)((((R$5 * N$1) + I$1) << (3ll & 63ll)) + *(int64*)&V$1);
							*(double*)((((R$5 * N$1) + I$1) << (3ll & 63ll)) + *(int64*)&V$1) = *(double*)((((R$5 * N$1) + MAXIDX$3) << (3ll & 63ll)) + *(int64*)&V$1);
							*(double*)((((R$5 * N$1) + MAXIDX$3) << (3ll & 63ll)) + *(int64*)&V$1) = TMP$960$7;
						}
					}
					label$3697:;
					R$5 = R$5 + 1ll;
					label$3696:;
					if( R$5 <= TMP$959$5 ) goto label$3699;
					label$3698:;
				}
			}
			label$3695:;
			label$3694:;
		}
		label$3685:;
		I$1 = I$1 + 1ll;
		label$3684:;
		if( I$1 <= TMP$956$2 ) goto label$3687;
		label$3686:;
	}
	struct $10ARRAYITEMT* DSTVALS$1;
	struct $10ARRAYITEMT* vr$223 = MXENSURE1D_( VALSNAME$1, N$1 );
	DSTVALS$1 = vr$223;
	struct $10ARRAYITEMT* DSTVECS$1;
	struct $10ARRAYITEMT* vr$224 = MXENSURE2D_( VECSNAME$1, N$1, N$1 );
	DSTVECS$1 = vr$224;
	if( ((int64)-(DSTVALS$1 == (struct $10ARRAYITEMT*)0ull) | (int64)-(DSTVECS$1 == (struct $10ARRAYITEMT*)0ull)) == 0ll ) goto label$3701;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&EIGVALS$1 );
		fb_ArrayErase( (struct $7FBARRAYIvE*)&V$1 );
		fb_ArrayErase( (struct $7FBARRAYIvE*)&D$1 );
		goto label$3643;
		label$3701:;
	}
	{
		I$1 = 0ll;
		int64 TMP$961$2;
		TMP$961$2 = N$1 + -1ll;
		goto label$3702;
		label$3705:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DSTVALS$1 + 72ll) + (I$1 << (3ll & 63ll))) = *(double*)((I$1 << (3ll & 63ll)) + *(int64*)&EIGVALS$1);
		}
		label$3703:;
		I$1 = I$1 + 1ll;
		label$3702:;
		if( I$1 <= TMP$961$2 ) goto label$3705;
		label$3704:;
	}
	{
		int64 IDX$2;
		IDX$2 = 0ll;
		int64 TMP$962$2;
		TMP$962$2 = (N$1 * N$1) + -1ll;
		goto label$3706;
		label$3709:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DSTVECS$1 + 72ll) + (IDX$2 << (3ll & 63ll))) = *(double*)((IDX$2 << (3ll & 63ll)) + *(int64*)&V$1);
		}
		label$3707:;
		IDX$2 = IDX$2 + 1ll;
		label$3706:;
		if( IDX$2 <= TMP$962$2 ) goto label$3709;
		label$3708:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&EIGVALS$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&V$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&D$1 );
	goto label$3643;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&EIGVALS$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&V$1 );
	fb_ArrayErase( (struct $7FBARRAYIvE*)&D$1 );
	label$3643:;
	return fb$result$1;
}

void MXPRINT_( FBSTRING* ARRNAME$1, FBSTRING* FMTSTR$1 )
{
	label$3712:;
	struct $10ARRAYITEMT* ARR$1;
	struct $10ARRAYITEMT* vr$0 = ARRAYFIND_( G_ARRAYS$, ARRNAME$1 );
	ARR$1 = vr$0;
	if( ARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3715;
	{
		FBSTRING TMP$964$2;
		FBSTRING TMP$965$2;
		__builtin_memset( &TMP$965$2, 0, 24ll );
		__builtin_memset( &TMP$964$2, 0, 24ll );
		FBSTRING* vr$4 = fb_StrConcat( &TMP$964$2, (void*)"Array not dimensioned: ", 24ll, (void*)ARRNAME$1, -1ll );
		fb_StrAssign( (void*)&TMP$965$2, -1ll, (void*)vr$4, -1ll, 0 );
		EVALERROR_( &TMP$965$2 );
		fb_StrDelete( (FBSTRING*)&TMP$965$2 );
		goto label$3713;
		label$3715:;
	}
	int64 N$1;
	__builtin_memset( &N$1, 0, 8ll );
	int64 I$1;
	__builtin_memset( &I$1, 0, 8ll );
	if( *(int64*)((uint8*)ARR$1 + 32ll) != 1ll ) goto label$3717;
	{
		N$1 = (*(int64*)((uint8*)ARR$1 + 48ll) - *(int64*)((uint8*)ARR$1 + 40ll)) + 1ll;
		{
			I$1 = 0ll;
			int64 TMP$966$3;
			TMP$966$3 = N$1 + -1ll;
			goto label$3718;
			label$3721:;
			{
				if( *(boolean*)((uint8*)ARR$1 + 24ll) == (boolean)0ll ) goto label$3723;
				{
					fb_PrintString( 0, (FBSTRING*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (I$1 * 24ll)), 0 );
					FBSTRING* vr$20 = fb_StrAllocTempDescZEx( (char*)" ", 1ll );
					fb_PrintString( 0, (FBSTRING*)vr$20, 0 );
				}
				goto label$3722;
				label$3723:;
				int64 vr$21 = fb_StrLen( (void*)FMTSTR$1, -1ll );
				if( vr$21 <= 0ll ) goto label$3724;
				{
					FBSTRING TMP$967$5;
					__builtin_memset( &TMP$967$5, 0, 24ll );
					fb_StrAssign( (void*)&TMP$967$5, -1ll, (void*)FMTSTR$1, -1ll, 0 );
					FBSTRING* vr$28 = STRFORMAT_( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$1 << (3ll & 63ll))), &TMP$967$5 );
					fb_PrintString( 0, (FBSTRING*)vr$28, 0 );
					fb_StrDelete( (FBSTRING*)&TMP$967$5 );
					FBSTRING* vr$30 = fb_StrAllocTempDescZEx( (char*)" ", 1ll );
					fb_PrintString( 0, (FBSTRING*)vr$30, 0 );
				}
				goto label$3722;
				label$3724:;
				{
					FBSTRING* vr$34 = fb_DoubleToStr( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (I$1 << (3ll & 63ll))) );
					FBSTRING* vr$35 = fb_TRIM( (FBSTRING*)vr$34 );
					fb_PrintString( 0, (FBSTRING*)vr$35, 0 );
					FBSTRING* vr$36 = fb_StrAllocTempDescZEx( (char*)" ", 1ll );
					fb_PrintString( 0, (FBSTRING*)vr$36, 0 );
				}
				label$3722:;
			}
			label$3719:;
			I$1 = I$1 + 1ll;
			label$3718:;
			if( I$1 <= TMP$966$3 ) goto label$3721;
			label$3720:;
		}
		fb_PrintVoid( 0, 1 );
	}
	goto label$3716;
	label$3717:;
	{
		int64 R$2;
		__builtin_memset( &R$2, 0, 8ll );
		int64 C$2;
		__builtin_memset( &C$2, 0, 8ll );
		int64 J$2;
		__builtin_memset( &J$2, 0, 8ll );
		int64 IDX$2;
		__builtin_memset( &IDX$2, 0, 8ll );
		MXSHAPE_( ARR$1, &R$2, &C$2 );
		{
			I$1 = 0ll;
			int64 TMP$968$3;
			TMP$968$3 = R$2 + -1ll;
			goto label$3725;
			label$3728:;
			{
				{
					J$2 = 0ll;
					int64 TMP$969$5;
					TMP$969$5 = C$2 + -1ll;
					goto label$3729;
					label$3732:;
					{
						IDX$2 = (I$1 * C$2) + J$2;
						if( *(boolean*)((uint8*)ARR$1 + 24ll) == (boolean)0ll ) goto label$3734;
						{
							fb_PrintString( 0, (FBSTRING*)((uint8*)*(FBSTRING**)((uint8*)ARR$1 + 80ll) + (IDX$2 * 24ll)), 0 );
							FBSTRING* vr$52 = fb_StrAllocTempDescZEx( (char*)"\x09", 1ll );
							fb_PrintString( 0, (FBSTRING*)vr$52, 0 );
						}
						goto label$3733;
						label$3734:;
						int64 vr$53 = fb_StrLen( (void*)FMTSTR$1, -1ll );
						if( vr$53 <= 0ll ) goto label$3735;
						{
							FBSTRING TMP$970$7;
							__builtin_memset( &TMP$970$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$970$7, -1ll, (void*)FMTSTR$1, -1ll, 0 );
							FBSTRING* vr$60 = STRFORMAT_( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (IDX$2 << (3ll & 63ll))), &TMP$970$7 );
							fb_PrintString( 0, (FBSTRING*)vr$60, 0 );
							fb_StrDelete( (FBSTRING*)&TMP$970$7 );
							FBSTRING* vr$62 = fb_StrAllocTempDescZEx( (char*)"\x09", 1ll );
							fb_PrintString( 0, (FBSTRING*)vr$62, 0 );
						}
						goto label$3733;
						label$3735:;
						{
							FBSTRING* vr$66 = fb_DoubleToStr( *(double*)((uint8*)*(double**)((uint8*)ARR$1 + 72ll) + (IDX$2 << (3ll & 63ll))) );
							FBSTRING* vr$67 = fb_TRIM( (FBSTRING*)vr$66 );
							fb_PrintString( 0, (FBSTRING*)vr$67, 0 );
							FBSTRING* vr$68 = fb_StrAllocTempDescZEx( (char*)"\x09", 1ll );
							fb_PrintString( 0, (FBSTRING*)vr$68, 0 );
						}
						label$3733:;
					}
					label$3730:;
					J$2 = J$2 + 1ll;
					label$3729:;
					if( J$2 <= TMP$969$5 ) goto label$3732;
					label$3731:;
				}
				fb_PrintVoid( 0, 1 );
			}
			label$3726:;
			I$1 = I$1 + 1ll;
			label$3725:;
			if( I$1 <= TMP$968$3 ) goto label$3728;
			label$3727:;
		}
	}
	label$3716:;
	label$3713:;
}

double MXVANDER_( FBSTRING* XNAME$1, int64 DEGREE$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3736:;
	struct $10ARRAYITEMT* X$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, XNAME$1 );
	X$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( X$1, 1ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3739;
	{
		FBSTRING TMP$972$2;
		__builtin_memset( &TMP$972$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$972$2, -1ll, (void*)"Invalid 1D numeric vector in MXVANDER", 38ll, 0 );
		EVALERROR_( &TMP$972$2 );
		fb_StrDelete( (FBSTRING*)&TMP$972$2 );
		fb$result$1 = 0x0p+0;
		goto label$3737;
		label$3739:;
	}
	if( DEGREE$1 >= 0ll ) goto label$3741;
	{
		FBSTRING TMP$974$2;
		__builtin_memset( &TMP$974$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$974$2, -1ll, (void*)"Invalid polynomial degree in MXVANDER", 38ll, 0 );
		EVALERROR_( &TMP$974$2 );
		fb_StrDelete( (FBSTRING*)&TMP$974$2 );
		fb$result$1 = 0x0p+0;
		goto label$3737;
		label$3741:;
	}
	int64 M$1;
	M$1 = (*(int64*)((uint8*)X$1 + 48ll) - *(int64*)((uint8*)X$1 + 40ll)) + 1ll;
	int64 COLS$1;
	COLS$1 = DEGREE$1 + 1ll;
	struct $8FBARRAY1IdE TMPX$1;
	*(double**)&TMPX$1 = (double*)0ull;
	*(double**)((uint8*)&TMPX$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&TMPX$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&TMPX$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&TMPX$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&TMPX$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&TMPX$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&TMPX$1, 8ull, -1, 0, 1ull, 0ll, M$1 + -1ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$975$2;
		TMP$975$2 = M$1 + -1ll;
		goto label$3742;
		label$3745:;
		{
			*(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMPX$1) = *(double*)((uint8*)*(double**)((uint8*)X$1 + 72ll) + (I$2 << (3ll & 63ll)));
		}
		label$3743:;
		I$2 = I$2 + 1ll;
		label$3742:;
		if( I$2 <= TMP$975$2 ) goto label$3745;
		label$3744:;
	}
	struct $10ARRAYITEMT* DST$1;
	struct $10ARRAYITEMT* vr$27 = MXENSURE2D_( DESTNAME$1, M$1, COLS$1 );
	DST$1 = vr$27;
	if( DST$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3747;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPX$1 );
		goto label$3737;
		label$3747:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$976$2;
		TMP$976$2 = M$1 + -1ll;
		goto label$3748;
		label$3751:;
		{
			double PVAL$3;
			PVAL$3 = 0x1.p+0;
			{
				int64 J$4;
				J$4 = 0ll;
				int64 TMP$977$4;
				TMP$977$4 = DEGREE$1;
				goto label$3752;
				label$3755:;
				{
					*(double*)((uint8*)*(double**)((uint8*)DST$1 + 72ll) + (((I$2 * COLS$1) + J$4) << (3ll & 63ll))) = PVAL$3;
					PVAL$3 = PVAL$3 * *(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMPX$1);
				}
				label$3753:;
				J$4 = J$4 + 1ll;
				label$3752:;
				if( J$4 <= TMP$977$4 ) goto label$3755;
				label$3754:;
			}
		}
		label$3749:;
		I$2 = I$2 + 1ll;
		label$3748:;
		if( I$2 <= TMP$976$2 ) goto label$3751;
		label$3750:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPX$1 );
	goto label$3737;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMPX$1 );
	label$3737:;
	return fb$result$1;
}

double MXCHOLESKY_( FBSTRING* ANAME$1, FBSTRING* LNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3756:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 2ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3759;
	{
		FBSTRING TMP$979$2;
		__builtin_memset( &TMP$979$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$979$2, -1ll, (void*)"Invalid 2D numeric matrix in MXCHOLESKY", 40ll, 0 );
		EVALERROR_( &TMP$979$2 );
		fb_StrDelete( (FBSTRING*)&TMP$979$2 );
		fb$result$1 = 0x0p+0;
		goto label$3757;
		label$3759:;
	}
	int64 R$1;
	__builtin_memset( &R$1, 0, 8ll );
	int64 C$1;
	__builtin_memset( &C$1, 0, 8ll );
	MXSHAPE_( A$1, &R$1, &C$1 );
	if( R$1 == C$1 ) goto label$3761;
	{
		FBSTRING TMP$981$2;
		__builtin_memset( &TMP$981$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$981$2, -1ll, (void*)"Matrix must be square for MXCHOLESKY", 37ll, 0 );
		EVALERROR_( &TMP$981$2 );
		fb_StrDelete( (FBSTRING*)&TMP$981$2 );
		fb$result$1 = 0x0p+0;
		goto label$3757;
		label$3761:;
	}
	double vr$16 = MXSYM_( ANAME$1, 0x1.12E0BE826D695p-30 );
	if( vr$16 != 0x0p+0 ) goto label$3763;
	{
		FBSTRING TMP$983$2;
		__builtin_memset( &TMP$983$2, 0, 24ll );
		fb_StrAssign( (void*)&TMP$983$2, -1ll, (void*)"Matrix must be symmetric for MXCHOLESKY", 40ll, 0 );
		EVALERROR_( &TMP$983$2 );
		fb_StrDelete( (FBSTRING*)&TMP$983$2 );
		fb$result$1 = 0x0p+0;
		goto label$3757;
		label$3763:;
	}
	struct $8FBARRAY1IdE L$1;
	*(double**)&L$1 = (double*)0ull;
	*(double**)((uint8*)&L$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&L$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&L$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&L$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&L$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&L$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&L$1, 8ull, -1, 0, 1ull, 0ll, (R$1 * R$1) + -1ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$984$2;
		TMP$984$2 = R$1 + -1ll;
		goto label$3764;
		label$3767:;
		{
			{
				int64 J$4;
				J$4 = 0ll;
				int64 TMP$985$4;
				TMP$985$4 = I$2;
				goto label$3768;
				label$3771:;
				{
					double SUMVAL$5;
					SUMVAL$5 = 0x0p+0;
					{
						int64 K$6;
						K$6 = 0ll;
						int64 TMP$986$6;
						TMP$986$6 = J$4 + -1ll;
						goto label$3772;
						label$3775:;
						{
							SUMVAL$5 = SUMVAL$5 + (*(double*)((((I$2 * R$1) + K$6) << (3ll & 63ll)) + *(int64*)&L$1) * *(double*)((((J$4 * R$1) + K$6) << (3ll & 63ll)) + *(int64*)&L$1));
						}
						label$3773:;
						K$6 = K$6 + 1ll;
						label$3772:;
						if( K$6 <= TMP$986$6 ) goto label$3775;
						label$3774:;
					}
					if( I$2 != J$4 ) goto label$3777;
					{
						double DIAGVAL$6;
						DIAGVAL$6 = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$2 * R$1) + I$2) << (3ll & 63ll))) - SUMVAL$5;
						if( DIAGVAL$6 > 0x1.19799812DEA11p-40 ) goto label$3779;
						{
							FBSTRING TMP$988$7;
							__builtin_memset( &TMP$988$7, 0, 24ll );
							fb_StrAssign( (void*)&TMP$988$7, -1ll, (void*)"Matrix is not positive definite in MXCHOLESKY", 46ll, 0 );
							EVALERROR_( &TMP$988$7 );
							fb_StrDelete( (FBSTRING*)&TMP$988$7 );
							fb$result$1 = 0x0p+0;
							fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
							goto label$3757;
							label$3779:;
						}
						*(double*)((((I$2 * R$1) + J$4) << (3ll & 63ll)) + *(int64*)&L$1) = __builtin_sqrt( DIAGVAL$6 );
					}
					goto label$3776;
					label$3777:;
					{
						*(double*)((((I$2 * R$1) + J$4) << (3ll & 63ll)) + *(int64*)&L$1) = (*(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (((I$2 * R$1) + J$4) << (3ll & 63ll))) - SUMVAL$5) / *(double*)((((J$4 * R$1) + J$4) << (3ll & 63ll)) + *(int64*)&L$1);
					}
					label$3776:;
				}
				label$3769:;
				J$4 = J$4 + 1ll;
				label$3768:;
				if( J$4 <= TMP$985$4 ) goto label$3771;
				label$3770:;
			}
		}
		label$3765:;
		I$2 = I$2 + 1ll;
		label$3764:;
		if( I$2 <= TMP$984$2 ) goto label$3767;
		label$3766:;
	}
	struct $10ARRAYITEMT* DSTL$1;
	struct $10ARRAYITEMT* vr$71 = MXENSURE2D_( LNAME$1, R$1, R$1 );
	DSTL$1 = vr$71;
	if( DSTL$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3781;
	{
		fb$result$1 = 0x0p+0;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
		goto label$3757;
		label$3781:;
	}
	{
		int64 IDX$2;
		IDX$2 = 0ll;
		int64 TMP$989$2;
		TMP$989$2 = (R$1 * R$1) + -1ll;
		goto label$3782;
		label$3785:;
		{
			*(double*)((uint8*)*(double**)((uint8*)DSTL$1 + 72ll) + (IDX$2 << (3ll & 63ll))) = *(double*)((IDX$2 << (3ll & 63ll)) + *(int64*)&L$1);
		}
		label$3783:;
		IDX$2 = IDX$2 + 1ll;
		label$3782:;
		if( IDX$2 <= TMP$989$2 ) goto label$3785;
		label$3784:;
	}
	fb$result$1 = 0x1.p+0;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
	goto label$3757;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&L$1 );
	label$3757:;
	return fb$result$1;
}

double MXDIST_( FBSTRING* ANAME$1, FBSTRING* BNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3786:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 1ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 1ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3789;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		goto label$3787;
		label$3789:;
	}
	int64 N1$1;
	N1$1 = (*(int64*)((uint8*)A$1 + 48ll) - *(int64*)((uint8*)A$1 + 40ll)) + 1ll;
	int64 N2$1;
	N2$1 = (*(int64*)((uint8*)B$1 + 48ll) - *(int64*)((uint8*)B$1 + 40ll)) + 1ll;
	if( N1$1 == N2$1 ) goto label$3791;
	{
		double vr$16 = MATHNAN_(  );
		fb$result$1 = vr$16;
		goto label$3787;
		label$3791:;
	}
	double SUMSQ$1;
	SUMSQ$1 = 0x0p+0;
	double D$1;
	__builtin_memset( &D$1, 0, 8ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$990$2;
		TMP$990$2 = N1$1 + -1ll;
		goto label$3792;
		label$3795:;
		{
			D$1 = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$2 << (3ll & 63ll))) - *(double*)((uint8*)*(double**)((uint8*)B$1 + 72ll) + (I$2 << (3ll & 63ll)));
			SUMSQ$1 = SUMSQ$1 + (D$1 * D$1);
		}
		label$3793:;
		I$2 = I$2 + 1ll;
		label$3792:;
		if( I$2 <= TMP$990$2 ) goto label$3795;
		label$3794:;
	}
	fb$result$1 = __builtin_sqrt( SUMSQ$1 );
	goto label$3787;
	label$3787:;
	return fb$result$1;
}

double MXANGLE_( FBSTRING* ANAME$1, FBSTRING* BNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3796:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	struct $10ARRAYITEMT* B$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, BNAME$1 );
	B$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( A$1, 1ll );
	boolean vr$4 = MXVALIDNUM_( B$1, 1ll );
	if( (boolean)((boolean)(vr$3 & vr$4) == 0ll) == (boolean)0ll ) goto label$3799;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		goto label$3797;
		label$3799:;
	}
	int64 N1$1;
	N1$1 = (*(int64*)((uint8*)A$1 + 48ll) - *(int64*)((uint8*)A$1 + 40ll)) + 1ll;
	int64 N2$1;
	N2$1 = (*(int64*)((uint8*)B$1 + 48ll) - *(int64*)((uint8*)B$1 + 40ll)) + 1ll;
	if( N1$1 == N2$1 ) goto label$3801;
	{
		double vr$16 = MATHNAN_(  );
		fb$result$1 = vr$16;
		goto label$3797;
		label$3801:;
	}
	double NU$1;
	double vr$17 = MXNORM_( ANAME$1 );
	NU$1 = vr$17;
	double NV$1;
	double vr$18 = MXNORM_( BNAME$1 );
	NV$1 = vr$18;
	if( ((int64)-(NU$1 <= 0x1.203AF9EE75616p-50) | (int64)-(NV$1 <= 0x1.203AF9EE75616p-50)) == 0ll ) goto label$3803;
	{
		double vr$22 = MATHNAN_(  );
		fb$result$1 = vr$22;
		goto label$3797;
		label$3803:;
	}
	double DP$1;
	double vr$23 = MXDOT_( ANAME$1, BNAME$1 );
	DP$1 = vr$23;
	double COSTHETA$1;
	COSTHETA$1 = DP$1 / (NU$1 * NV$1);
	if( COSTHETA$1 <= 0x1.p+0 ) goto label$3805;
	{
		COSTHETA$1 = 0x1.p+0;
		label$3805:;
	}
	if( COSTHETA$1 >= -0x1.p+0 ) goto label$3807;
	{
		COSTHETA$1 = -0x1.p+0;
		label$3807:;
	}
	double vr$26 = MATHACOS_( COSTHETA$1 );
	fb$result$1 = vr$26;
	goto label$3797;
	label$3797:;
	return fb$result$1;
}

boolean MXNORMALIZE_( FBSTRING* ANAME$1, FBSTRING* DESTNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$3808:;
	struct $10ARRAYITEMT* A$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, ANAME$1 );
	A$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( A$1, 1ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3811;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3809;
		label$3811:;
	}
	int64 N$1;
	N$1 = (*(int64*)((uint8*)A$1 + 48ll) - *(int64*)((uint8*)A$1 + 40ll)) + 1ll;
	if( N$1 > 0ll ) goto label$3813;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3809;
		label$3813:;
	}
	double NRM$1;
	double vr$8 = MXNORM_( ANAME$1 );
	NRM$1 = vr$8;
	if( NRM$1 > 0x1.203AF9EE75616p-50 ) goto label$3815;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3809;
		label$3815:;
	}
	struct $10ARRAYITEMT* RESARR$1;
	struct $10ARRAYITEMT* vr$9 = MXENSURE1D_( DESTNAME$1, N$1 );
	RESARR$1 = vr$9;
	if( RESARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3817;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3809;
		label$3817:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$991$2;
		TMP$991$2 = N$1 + -1ll;
		goto label$3818;
		label$3821:;
		{
			*(double*)((uint8*)*(double**)((uint8*)RESARR$1 + 72ll) + (I$2 << (3ll & 63ll))) = *(double*)((uint8*)*(double**)((uint8*)A$1 + 72ll) + (I$2 << (3ll & 63ll))) / NRM$1;
		}
		label$3819:;
		I$2 = I$2 + 1ll;
		label$3818:;
		if( I$2 <= TMP$991$2 ) goto label$3821;
		label$3820:;
	}
	fb$result$1 = (boolean)1ll;
	goto label$3809;
	label$3809:;
	return fb$result$1;
}

double MXPRIMEFACTORS_( double NDBL$1, FBSTRING* DESTNAME$1 )
{
	double fb$result$1;
	__builtin_memset( &fb$result$1, 0, 8ll );
	label$3822:;
	struct $7FBARRAYIdE FARR$1;
	*(double**)&FARR$1 = (double*)0ull;
	*(double**)((uint8*)&FARR$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&FARR$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&FARR$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&FARR$1 + 32ll) = 0ll;
	*(int64*)((uint8*)&FARR$1 + 40ll) = 8ll;
	__builtin_memset( (void*)((uint8*)&FARR$1 + 48ll), 0, 192ll );
	int64 FCNT$1;
	int64 vr$3 = MATHPRIMEFACTORSRAW_( NDBL$1, &FARR$1 );
	FCNT$1 = vr$3;
	if( FCNT$1 > 0ll ) goto label$3825;
	{
		double vr$4 = MATHNAN_(  );
		fb$result$1 = vr$4;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&FARR$1 );
		goto label$3823;
		label$3825:;
	}
	struct $10ARRAYITEMT* RESARR$1;
	struct $10ARRAYITEMT* vr$6 = MXENSURE1D_( DESTNAME$1, FCNT$1 );
	RESARR$1 = vr$6;
	if( RESARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3827;
	{
		double vr$7 = MATHNAN_(  );
		fb$result$1 = vr$7;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&FARR$1 );
		goto label$3823;
		label$3827:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$992$2;
		TMP$992$2 = FCNT$1 + -1ll;
		goto label$3828;
		label$3831:;
		{
			*(double*)((uint8*)*(double**)((uint8*)RESARR$1 + 72ll) + (I$2 << (3ll & 63ll))) = *(double*)((I$2 << (3ll & 63ll)) + *(int64*)&FARR$1);
		}
		label$3829:;
		I$2 = I$2 + 1ll;
		label$3828:;
		if( I$2 <= TMP$992$2 ) goto label$3831;
		label$3830:;
	}
	fb$result$1 = (double)FCNT$1;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&FARR$1 );
	goto label$3823;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&FARR$1 );
	label$3823:;
	return fb$result$1;
}

boolean MXPOLYDER_( FBSTRING* CNAME$1, FBSTRING* DESTNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$3832:;
	struct $10ARRAYITEMT* CARR$1;
	struct $10ARRAYITEMT* vr$1 = ARRAYFIND_( G_ARRAYS$, CNAME$1 );
	CARR$1 = vr$1;
	boolean vr$2 = MXVALIDNUM_( CARR$1, 1ll );
	if( (boolean)(vr$2 == 0ll) == (boolean)0ll ) goto label$3835;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3833;
		label$3835:;
	}
	int64 N$1;
	N$1 = (*(int64*)((uint8*)CARR$1 + 48ll) - *(int64*)((uint8*)CARR$1 + 40ll)) + 1ll;
	if( N$1 > 0ll ) goto label$3837;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3833;
		label$3837:;
	}
	if( N$1 != 1ll ) goto label$3839;
	{
		struct $10ARRAYITEMT* RESARR$2;
		struct $10ARRAYITEMT* vr$8 = MXENSURE1D_( DESTNAME$1, 1ll );
		RESARR$2 = vr$8;
		if( RESARR$2 != (struct $10ARRAYITEMT*)0ull ) goto label$3841;
		{
			fb$result$1 = (boolean)0ll;
			goto label$3833;
			label$3841:;
		}
		*(*(double**)((uint8*)RESARR$2 + 72ll)) = 0x0p+0;
		fb$result$1 = (boolean)1ll;
		goto label$3833;
	}
	label$3839:;
	label$3838:;
	int64 DEG$1;
	DEG$1 = N$1 + -1ll;
	struct $8FBARRAY1IdE TMP$1;
	*(double**)&TMP$1 = (double*)0ull;
	*(double**)((uint8*)&TMP$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&TMP$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&TMP$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&TMP$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&TMP$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&TMP$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&TMP$1, 8ull, -1, 0, 1ull, 0ll, N$1 + -2ll );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$993$2;
		TMP$993$2 = N$1 + -2ll;
		goto label$3842;
		label$3845:;
		{
			*(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMP$1) = *(double*)((uint8*)*(double**)((uint8*)CARR$1 + 72ll) + (I$2 << (3ll & 63ll))) * (double)(DEG$1 - I$2);
		}
		label$3843:;
		I$2 = I$2 + 1ll;
		label$3842:;
		if( I$2 <= TMP$993$2 ) goto label$3845;
		label$3844:;
	}
	struct $10ARRAYITEMT* RESARR$1;
	struct $10ARRAYITEMT* vr$26 = MXENSURE1D_( DESTNAME$1, N$1 + -1ll );
	RESARR$1 = vr$26;
	if( RESARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3847;
	{
		fb$result$1 = (boolean)0ll;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
		goto label$3833;
		label$3847:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$994$2;
		TMP$994$2 = N$1 + -2ll;
		goto label$3848;
		label$3851:;
		{
			*(double*)((uint8*)*(double**)((uint8*)RESARR$1 + 72ll) + (I$2 << (3ll & 63ll))) = *(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMP$1);
		}
		label$3849:;
		I$2 = I$2 + 1ll;
		label$3848:;
		if( I$2 <= TMP$994$2 ) goto label$3851;
		label$3850:;
	}
	fb$result$1 = (boolean)1ll;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	goto label$3833;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	label$3833:;
	return fb$result$1;
}

boolean MXPOLYINT_( FBSTRING* CNAME$1, double KCONST$1, FBSTRING* DESTNAME$1 )
{
	boolean fb$result$1;
	__builtin_memset( &fb$result$1, 0, 1ll );
	label$3852:;
	boolean vr$1 = MATHISINF_( KCONST$1 );
	if( vr$1 == (boolean)0ll ) goto label$3855;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3853;
		label$3855:;
	}
	struct $10ARRAYITEMT* CARR$1;
	struct $10ARRAYITEMT* vr$2 = ARRAYFIND_( G_ARRAYS$, CNAME$1 );
	CARR$1 = vr$2;
	boolean vr$3 = MXVALIDNUM_( CARR$1, 1ll );
	if( (boolean)(vr$3 == 0ll) == (boolean)0ll ) goto label$3857;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3853;
		label$3857:;
	}
	int64 N$1;
	N$1 = (*(int64*)((uint8*)CARR$1 + 48ll) - *(int64*)((uint8*)CARR$1 + 40ll)) + 1ll;
	if( N$1 > 0ll ) goto label$3859;
	{
		fb$result$1 = (boolean)0ll;
		goto label$3853;
		label$3859:;
	}
	struct $8FBARRAY1IdE TMP$1;
	*(double**)&TMP$1 = (double*)0ull;
	*(double**)((uint8*)&TMP$1 + 8ll) = (double*)0ull;
	*(int64*)((uint8*)&TMP$1 + 16ll) = 0ll;
	*(int64*)((uint8*)&TMP$1 + 24ll) = 8ll;
	*(int64*)((uint8*)&TMP$1 + 32ll) = 1ll;
	*(int64*)((uint8*)&TMP$1 + 40ll) = 17ll;
	__builtin_memset( (void*)((uint8*)&TMP$1 + 48ll), 0, 24ll );
	fb_ArrayRedimEx( (struct $7FBARRAYIvE*)&TMP$1, 8ull, -1, 0, 1ull, 0ll, N$1 );
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$995$2;
		TMP$995$2 = N$1 + -1ll;
		goto label$3860;
		label$3863:;
		{
			*(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMP$1) = *(double*)((uint8*)*(double**)((uint8*)CARR$1 + 72ll) + (I$2 << (3ll & 63ll))) / (double)(N$1 - I$2);
		}
		label$3861:;
		I$2 = I$2 + 1ll;
		label$3860:;
		if( I$2 <= TMP$995$2 ) goto label$3863;
		label$3862:;
	}
	*(double*)((N$1 << (3ll & 63ll)) + *(int64*)&TMP$1) = KCONST$1;
	struct $10ARRAYITEMT* RESARR$1;
	struct $10ARRAYITEMT* vr$24 = MXENSURE1D_( DESTNAME$1, N$1 + 1ll );
	RESARR$1 = vr$24;
	if( RESARR$1 != (struct $10ARRAYITEMT*)0ull ) goto label$3865;
	{
		fb$result$1 = (boolean)0ll;
		fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
		goto label$3853;
		label$3865:;
	}
	{
		int64 I$2;
		I$2 = 0ll;
		int64 TMP$996$2;
		TMP$996$2 = N$1;
		goto label$3866;
		label$3869:;
		{
			*(double*)((uint8*)*(double**)((uint8*)RESARR$1 + 72ll) + (I$2 << (3ll & 63ll))) = *(double*)((I$2 << (3ll & 63ll)) + *(int64*)&TMP$1);
		}
		label$3867:;
		I$2 = I$2 + 1ll;
		label$3866:;
		if( I$2 <= TMP$996$2 ) goto label$3869;
		label$3868:;
	}
	fb$result$1 = (boolean)1ll;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	goto label$3853;
	fb_ArrayErase( (struct $7FBARRAYIvE*)&TMP$1 );
	label$3853:;
	return fb$result$1;
}

static const char __attribute__((used, section(".fbctinf"))) __fbctinf[] = "-l\0kernel32\0-l\0winmm\0-l\0advapi32\0-mt";
