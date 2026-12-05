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


#record bd=
#	var f
#	var k
#	var x1,x2,x3,x4,x5
#end
#
#func B(d)=
#	--d.k
#	return A(d.k, d, d.x1, d.x2, d.x3, d.x4)
#end
#
#func A(k, x1, x2, x3, x4, x5)=
#	if k<=0 then
#		return callbd(x4)+callbd(x5)
#!		return callbd(x4)+x5.f()
#	else
#!		return callbd(bd(B,k,x1,x2,x3,x4,x5))
#		return B(bd(B,k,x1,x2,x3,x4,x5))
#	fi
#end
#
#func callbd(xx)=
#	f:=xx.f
#	f(xx)
#!	xx.f()
#end
#
#fun zero(d) = 0
#fun one(d) = 1
#fun negone(d) = -1
#
#to 500 do
#	for i:=0 to 13 do
#		x:=A(i,
#		bd(one, 0, 0,0,0,0,0),
#		bd(negone, 0, 0,0,0,0,0),
#		bd(negone, 0, 0,0,0,0,0),
#		bd(one, 0, 0,0,0,0,0),
#		bd(zero, 0, 0,0,0,0,0))
#	od
#od
#
#cpl x
