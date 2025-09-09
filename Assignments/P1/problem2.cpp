#include <stdio.h>
#include <math.h>

inline double u(double x) {
    const double A = 1.0 - exp(-10.0);
    return 1 - A * x - exp(-10.0 * x);
}

int main() {
    int n;
    scanf("%d", &n); // Who cares about checking for correctness? Let the segmentation faults flow
    for (int i = 0; i < n; i++) {
        double x;
        scanf("%lf", &x);
        printf("%.17e %.17e\n", x, u(x));
    }
    return 0;
}