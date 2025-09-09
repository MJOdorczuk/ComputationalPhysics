#include <stdio.h>
#include <stdlib.h>
#include <math.h>

double *v_ex, *v_im; // Could go up to quite a large size
double *a, *b, *c;

inline double *allocate_and_read(int from, int to) {
    double *arr = (double *)calloc(to, sizeof(double));
    for(int i = from; i < to; i++) {
        scanf("%lf", arr + i);
    }
    return arr;
}

int main() {
    int n;
    double x, f;
    scanf("%d", &n);
    n--; // for code clarity
    v_ex = (double *)calloc(n, sizeof(double));
    v_im = (double *)calloc(n, sizeof(double));
    a = allocate_and_read(2, n);
    b = allocate_and_read(1, n);
    c = allocate_and_read(1, n - 1);
    double step2 = 1.0 / (n * n);
    v_im[1] = 1;
    for (int i = 2; i < n; i++) {
        scanf("%lf", &f);
        v_ex[i] = (- f * step2 - b[i - 1] * v_ex[i - 1]
                   - a[i - 1] * v_ex[i - 2]) / c[i - 1];
        v_im[i] = (- b[i - 1] * v_im[i - 1] - a[i - 1] * v_im[i - 2]) / c[i - 1];
    }
    scanf("%lf", &f);
    double v1 = (-f * step2 - a[n - 1] * v_ex[n - 2] - b[n - 1] * v_ex[n - 1]) /
        (a[n - 1] * v_im[n - 2] + b[n - 1] * v_im[n - 1]);
    printf("0 0\n");
    for (int i = 1; i < n; i++) {
        printf("%.17e %.17e\n", (double)i / n, v_ex[i] + v_im[i] * v1);
    }
    printf("1 0\n");
    free(v_ex);
    free(v_im);
    free(a);
    free(b);
    free(c);
    return 0;
}