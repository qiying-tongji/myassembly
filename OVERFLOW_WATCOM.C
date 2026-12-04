/* Open Watcom C/C++ 2.0, 16-bit DOS, 8086. */
#include <stdio.h>
#include <dos.h>

volatile unsigned char overflow_seen = 0;
void (__interrupt __far *old_int4)(void);

void __interrupt __far int4_handler(void)
{
    overflow_seen = 1;
}

void test_no_overflow(void);
#pragma aux test_no_overflow = \
    "mov al,01h" \
    "add al,01h" \
    "into" \
    __modify [__ax];

void test_overflow(void);
#pragma aux test_overflow = \
    "mov al,7fh" \
    "add al,01h" \
    "into" \
    __modify [__ax];

int main(void)
{
    old_int4 = _dos_getvect(4);
    _dos_setvect(4, int4_handler);

    printf("INT 4 / INTO overflow interrupt demonstration\n");
    printf("---------------------------------------------\n");

    overflow_seen = 0;
    test_no_overflow();
    if (overflow_seen == 0)
        printf("Test A: 01H + 01H, OF=0; INT 4 not called.\n");
    else
        printf("Test A: unexpected INT 4 call.\n");

    overflow_seen = 0;
    test_overflow();
    if (overflow_seen != 0)
        printf("Test B: 7FH + 01H, OF=1; INT 4 called.\n");
    else
        printf("Test B: ERROR; INT 4 handler was not called.\n");

    _dos_setvect(4, old_int4);
    printf("Original INT 4 vector restored.\n");
    return 0;
}
