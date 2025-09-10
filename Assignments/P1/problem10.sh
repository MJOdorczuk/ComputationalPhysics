#! /bin/bash

gcc problem10.cpp -lm -lstdc++ -o problem10

for ((i=10; i<=$1; i*=10)); do
    echo 'Execution times for the general algorithm with n =' $i
    minus1=$(seq 4 1 $i | awk '{print (-1)}')
    plus2=$(seq 3 1 $i | awk '{print (2)}')
    (({
        echo $2
        echo $i
        echo $minus1
        echo $plus2
        echo $minus1
        echo $(seq 0 $step 1 | awk '{print (-100 * exp(-10 * $1))}')
    }) | ./problem10) > general$i.times
    echo 'Execution times for the special algorithm with n =' $i
    (({
        echo $((- $2))
        echo $i
        echo $minus1
        echo $plus2
        echo $minus1
        echo $(seq 0 $step 1 | awk '{print (-100 * exp(-10 * $1))}')
    }) | ./problem10) > special$i.times
done

python3 -c "
import matplotlib.pyplot as plt
import os
import numpy as np
general_files = [file for file in os.listdir() if file[:7] == 'general']
special_files = [file for file in os.listdir() if file[:7] == 'special']

general_times = []
general_ns = []
general_mins = []
general_min_ns = []
special_times = []
special_ns = []
special_mins = []
special_min_ns = []

for file in general_files:
    n = int(file[7:].split('.')[0])
    with open(file, 'r') as f:
        times = [float(line) for line in f.readlines()]
        general_times += times
        general_ns += [n] * len(times)
        general_mins.append(min(times))
        general_min_ns.append(n)

general_min_ns = np.array(general_min_ns)
general_mins = np.array(general_mins)[general_min_ns.argsort()]
general_min_ns = np.sort(general_min_ns)

for file in special_files:
    n = int(file[7:].split('.')[0])
    with open(file, 'r') as f:
        times = [float(line) for line in f.readlines()]
        special_times += times
        special_ns += [n] * len(times)
        special_mins.append(min(times))
        special_min_ns.append(n)

special_min_ns = np.array(special_min_ns)
special_mins = np.array(special_mins)[special_min_ns.argsort()]
special_min_ns = np.sort(special_min_ns)

plt.title('General vs special algorithm execution time comparison')
plt.scatter(general_ns, general_times, marker='x', label='general algorithm time measurements')
plt.scatter(special_ns, special_times, marker='o', label='special algorithm time measurements')
plt.plot(general_min_ns, general_mins, label='general algorithm minimal time')
plt.plot(special_min_ns, special_mins, label='special algorithm minimal time')
plt.grid()
plt.xscale('log')
plt.yscale('log')
plt.xlabel(r'$ n_{\text{steps}}$')
plt.ylabel(r'$ s $')
plt.legend()
plt.show()

print('General algorithm minimum time measurements:')
print(general_mins)
print('Special algorithm minimum time measurements:')
print(special_mins)
print('Speedup:')
print(general_mins / special_mins)
"

rm -f problem10 *.times