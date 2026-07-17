// c_func2.c
#include <stdio.h>
#include <stdint.h>

// String is passed by reference (pointer), numeric types passed by value
void my_c_function(char *str, uint8_t u8, uint32_t u32, int64_t i64, float f, double d) {
    printf("Received in C:\n");
    printf("  String   : %s\n", str);
    printf("  uint8_t  : %u\n", u8);
    printf("  uint32_t : %u\n", u32);
    printf("  int64_t  : %lld\n", (long long)i64);
    printf("  float    : %f\n", f);
    printf("  double   : %lf\n", d);
}
