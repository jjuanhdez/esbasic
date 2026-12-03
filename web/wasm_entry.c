#include <stdio.h>

void fb_Init( int argc, char **argv, int lang );
void fb_End( int errlevel );
void MAIN( void );

int main( int argc, char **argv ) {
    fb_Init( argc, argv, 0 );
    MAIN();
    fflush( stdout );
    fflush( stderr );
    fb_End( 0 );
    return 0;
}
