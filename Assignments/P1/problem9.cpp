#include <stdio.h>
#include <stdlib.h>
#include <math.h>

double *v; // Could go up to quite a large size

int main() {
    int n;
    double x, f;
    scanf("%d", &n);
    n--; // for code clarity
    v = (double *)calloc(n, sizeof(double));
    double step2 = 1.0 / (n * n);
    v[0] = v[1] = 0;
    for (int i = 2; i < n; i++) {
        scanf("%lf", &f);
        v[i] = f * step2 - v[i - 2] + 2 * v[i - 1];
    }
    scanf("%lf", &f);
    double alpha = (f * step2 - v[n - 2] + 2 * v[n - 1]) / (- n);
    printf("0 0\n");
    for (int i = 1; i < n; i++) {
        printf("%.17e %.17e\n", (double)i / n, v[i] + alpha * i);
    }
    printf("1 0\n");
    return 0;
}