#! /bin/bash

gcc problem2.cpp -lm -o problem2
gcc problem7.cpp -lm -o problem7

for ((i=10; i<=$1; i*=10)); do
    step=$(echo "1.0 / ($i - 1)" | bc -l)
    ((echo $i; seq 0 $step 1) | ./problem2 ) > data$i.true.file
    minus1=$(seq 4 1 $i | awk '{print (-1)}')
    plus2=$(seq 3 1 $i | awk '{print (2)}')
    (({
        echo $i
        echo $minus1
        echo $plus2
        echo $minus1
        echo $(seq 0 $step 1 | awk '{print (-100 * exp(-10 * $1))}')
    }) | ./problem7) > data$i.file
done

python3 -c "
import matplotlib.pyplot as plt
import sys
import numpy as np
n_max = int(sys.argv[1])
n = 10
while n <= n_max:
    with open(f'data{n}.file', 'r') as f_d:
        with open(f'data{n}.true.file', 'r') as f_a:
            data = [float(v) for v in f_d.read().split()]
            xs, vs = np.array(data[::2]), np.array(data[1::2])
            data = [float(v) for v in f_a.read().split()]
            _, us = np.array(data[::2]), np.array(data[1::2])
            plt.plot(xs, np.log10(np.abs(us - vs)), label=f'Absolute error for n={n}')
    n *= 10
plt.title(f'Absolute error')
plt.xlabel('x')
plt.ylabel(r'$\text{log}_{10}(\text{absolute error})$')
plt.legend()
plt.grid()
plt.show()

n = 10
while n <= n_max:
    with open(f'data{n}.file', 'r') as f_d:
        with open(f'data{n}.true.file', 'r') as f_a:
            data = [float(v) for v in f_d.read().split()]
            xs, vs = np.array(data[::2]), np.array(data[1::2])
            data = [float(v) for v in f_a.read().split()]
            _, us = np.array(data[::2]), np.array(data[1::2])
            err = np.log10(np.abs((us - vs) / us))
            plt.plot(xs, err, label=f'Relative error for n={n}')
            print(f'For n={n} the maximum relative error is {np.nanmax(err[:-1])}')
    n *= 10
plt.title(f'Relative error ')
plt.xlabel('x')
plt.ylabel(r'$\text{log}_{10}(\text{relative error})$')
plt.legend()
plt.grid()
plt.show()
" $1

rm -f problem7 problem2 data*.file