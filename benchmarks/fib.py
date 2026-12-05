
def fib(n):
    if n<3:
        return 1
    else:
        return fib(n-1) + fib(n-2)
    #end
#end

for n in range(1, 36):
    print(n, fib(n))
#end
