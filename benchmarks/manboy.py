import sys
sys.setrecursionlimit(10_000)

def a(in_k, x1, x2, x3, x4, x5):
    k = [in_k]
    def b():
        k[0] -= 1
        return a(k[0], b, x1, x2, x3, x4)
    return x4() + x5() if k[0] <= 0 else b()

x = lambda i: lambda: i

for n in range(0,500):
	for i in range(0, 14):
		m=a(i, x(1), x(-1), x(-1), x(1), x(0))

print(m)

