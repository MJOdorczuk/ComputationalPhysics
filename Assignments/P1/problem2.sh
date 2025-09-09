#! /bin/bash

rm -f problem2
gcc problem2.cpp -lm -o problem2
step=$(echo "1.0 / ($1 - 1)" | bc -l)
u_values=$( (echo "$1"; seq 0 $step 1) | ./problem2 )

python3 -c "
import matplotlib.pyplot as plt
import sys
data = [float(v) for v in sys.argv[1:]]
xs, ys = data[::2], data[1::2]
plt.plot(xs, ys)
plt.title(f'Plot of u(x) at the interval [0, 1] with {len(xs)} points')
plt.xlabel('x')
plt.ylabel('u(x)')
plt.show()
" $u_values

rm -f problem2