#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <chrono>

double *a, *b, *c, *f;
double *v_ex, *v_im;

inline double *allocate_and_read(int from, int to) {
    double *arr = (double *)calloc(to, sizeof(double));
    for(int i = from; i < to; i++) {
        scanf("%lf", arr + i);
    }
    return arr;
}

double *general_algorithm(double *a, double *b, double *c, double *f, int n) {
    double step2 = 1.0 / (n * n);
    v_im[0] = 0;
    v_ex[0] = 0;
    v_im[1] = 1;
    v_ex[n] = 0;

    for (int i = 2; i < n; i++) {
        v_ex[i] = (- f[i - 1] * step2 - b[i - 1] * v_ex[i - 1]
                   - a[i - 1] * v_ex[i - 2]) / c[i - 1];
        v_im[i] = (- b[i - 1] * v_im[i - 1] - a[i - 1] * v_im[i - 2]) / c[i - 1];
    }

    v_ex[1] = (- f[n - 1] * step2 - a[n - 1] * v_ex[n - 2] - b[n - 1] * v_ex[n - 1])
               / (a[n - 1] * v_im[n - 2] + b[n - 1] * v_im[n - 1]);
    for (int i = 2; i < n; i++) {
        v_ex[i] += v_im[i] * v_ex[1];
    }
    return v_ex;
}

double *special_algorithm(double *f, int n){
    double step2 = 1.0 / (n * n);
    v_ex[0] = 0;
    v_ex[1] = 0;
    v_ex[n] = 0;

    for (int i = 2; i < n; i++) {
        v_ex[i] = f[i - 1] * step2 - v_ex[i - 2] + 2 * v_ex[i - 1];
    }
    double alpha = (f[n - 1] * step2 - v_ex[n - 2] + 2 * v_ex[n - 1]) / (- n);
    for (int i = 2; i < n; i++) {
        v_ex[i] += alpha * i;
    }
    return v_ex;
}

int main() {
    int n;
    double *result;
    std::chrono::_V2::system_clock::time_point t1, t2;
    /*
    Options:
        1   - general algorithm results
        -1  - special algorithm results
        1<  - time general algorithm n-times
        -1> - time special algorithm n-times
        0   - nothing
    */
    int option;
    scanf("%d", &option);


    scanf("%d", &n);
    v_ex = (double *)calloc(n, sizeof(double));
    v_im = (double *)calloc(n, sizeof(double));
    n--; // for code clarity
    a = allocate_and_read(2, n);
    b = allocate_and_read(1, n);
    c = allocate_and_read(1, n - 1);
    f = allocate_and_read(1, n - 1);

    if (option == 1) {
        result = general_algorithm(a, b, c, f, n);

        double step = 1.0 / n;
        for (int i = 0; i < n; i++) {
            printf("%lf %lf\n", step * i, result[i]);
        }
        printf("1 0\n");
    } else if (option == -1) {
        result = special_algorithm(f, n);

        double step = 1.0 / n;
        for (int i = 0; i < n; i++) {
            printf("%lf %lf\n", step * i, result[i]);
        }
        printf("1 0\n");
    } else if (option > 1) {
        for (int i = 0; i < option; i++) {
            t1 = std::chrono::high_resolution_clock::now();
            general_algorithm(a, b, c, f, n);
            t2 = std::chrono::high_resolution_clock::now();
            printf("%e\n", std::chrono::duration<double>(t2 - t1).count());
        }
    } else if (option < -1) {
        for (int i = 0; i < -option; i++) {
            t1 = std::chrono::high_resolution_clock::now();
            special_algorithm(f, n);
            t2 = std::chrono::high_resolution_clock::now();
            printf("%e\n", std::chrono::duration<double>(t2 - t1).count());
        }
    }

    free(a);
    free(b);
    free(c);
    free(f);
    return 0;
}