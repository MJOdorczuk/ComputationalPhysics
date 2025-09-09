#! /bin/bash

gcc problem2.cpp -lm -o problem2
gcc problem7.cpp -lm -o problem7

((echo 21; seq 0 0.05 1) | ./problem2 ) > data.true.file
for ((i=10; i<=$1; i*=10)); do
    step=$(echo "1.0 / ($i - 1)" | bc -l)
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
n_max = int(sys.argv[1])
n = 10
while n <= n_max:
    with open(f'data{n}.file', 'r') as f:
        data = [float(v) for v in f.read().split()]
        xs, ys = data[::2], data[1::2]
        plt.plot(xs, ys, label=f'Discrete solution for n={n}')
        n *= 10
with open('data.true.file', 'r') as f:
    data = [float(v) for v in f.read().split()]
    xs, ys = data[::2], data[1::2]
    plt.scatter(xs, ys, marker='x', label=f'Analytical solution')
plt.title(f'Plot of u(x) at the interval [0, 1]')
plt.xlabel('x')
plt.ylabel('u(x)')
plt.legend()
plt.grid()
plt.show()
" $1

rm -f problem7 problem2 data*.file