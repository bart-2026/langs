func eval_a(i,j)=
	1.0/((i+j)*(i+j+1)/2+i+1.0)
end

proc eval_a_times_u(n, u,au)=
for i:=1 to n do
	au[i]:=0.0
	for j:=1 to n do
		au[i]:=au[i]+eval_a(i-1,j-1)*u[j]
	od
od
end

proc eval_at_times_u(n, u,au)=
for i:=1 to n do
	au[i]:=0.0
	for j:=1 to n do
		au[i]:=au[i]+eval_a(j-1,i-1)*u[j]
	od
od
end

proc eval_ata_times_u(n, u,atau)=
v:=(0.0,)*(n+1)
eval_a_times_u(n,u,v)
eval_at_times_u(n,v,atau)
end

proc start=
n:=500
u:=(1.0,)*(n+1)
v:=(1.0,)*(n+1)

for i:=1 to 10 do
	eval_ata_times_u(n,u,v)
	eval_ata_times_u(n,v,u)
od

vbv:=vv:=0.0
for i:=1 to n do
	vbv:=vbv+u[i]*v[i]
	vv:=vv+v[i]*v[i]
od

println "Resultx =",sqrt(vbv/vv)
end

