record body=
	var x, y, z
	var	vx, vy, vz
	var	mass
end

!const pi = 3.141592653589793
const solarMass = 4.0 *pi*pi
const isolarMass = 1.0/solarmass
const daysPerYear = 365.24

var b
var b2::=(
	(body( 0.0, 0.0, 0.0,  0.0, 0.0, 0.0,  solarMass )),
! Jupiter
	(body (
			   4.84143144246472090e+00,
			   -1.16032004402742839e+00,
			  -1.03622044471123109e-01,
			  1.66007664274403694e-03 * daysPerYear,
			   7.69901118419740425e-03 * daysPerYear,
			 -6.90460016972063023e-05 * daysPerYear,
			9.54791938424326609e-04 * solarMass )),
!Saturn
	(body (
			  8.34336671824457987e+00,
			  4.12479856412430479e+00,
			 -4.03523417114321381e-01,
			 -2.76742510726862411e-03 * daysPerYear,
			  4.99852801234917238e-03 * daysPerYear,
			  2.30417297573763929e-05 * daysPerYear,
			 2.85885980666130812e-04 * solarMass )),
!Uranus
	(body (
			   1.28943695621391310e+01,
			  -1.51111514016986312e+01,
			  -2.23307578892655734e-01,
			  2.96460137564761618e-03 * daysPerYear,
			   2.37847173959480950e-03 * daysPerYear,
			  -2.96589568540237556e-05 * daysPerYear,
			 4.36624404335156298e-05 * solarMass )),
!Neptune
	(body (
			  1.53796971148509165e+01,
			 -2.59193146099879641e+01,
			 1.79258772950371181e-01,
			  2.68067772490389322e-03 * daysPerYear,
			  1.62824170038242295e-03 * daysPerYear,
			 -9.51592254519715870e-05 * daysPerYear,
			5.15138902046611451e-05 * solarMass )))


proc offsetMomentum=
px:=py:=pz:=0.0
for i := 2 to b.len do
	bi:=b[i]
!	px -:= bi.vx * bi.mass
!	py -:= bi.vy * bi.mass
!	pz -:= bi.vz * bi.mass
	px := px - bi.vx * bi.mass
	py := py - bi.vy * bi.mass
	pz := pz - bi.vz * bi.mass
od
b1:=b[1]
b1.vx := px *isolarMass
b1.vy := py *isolarMass
b1.vz := pz *isolarMass
end

func distance(i,j)=
	bi:=b[i]
	bj:=b[j]
	sqrt(sqr(bi.x-bj.x) + sqr(bi.y-bj.y) +sqr(bi.z-bj.z))
end

func energy=
result := 0.0
for i,bi in b do
!	result +:= bi.mass * (sqr(bi.vx) + sqr(bi.vy) + sqr(bi.vz))*0.5
	result := result+bi.mass * (sqr(bi.vx) + sqr(bi.vy) + sqr(bi.vz))*0.5
	for j := i+1 to b.len do
		result := result - bi.mass * b[j].mass / distance(i,j)
	od
od
return result
end

proc advance(dt)=
for i := 1 to b.len-1 do
	bi:=b[i]
	for j := i+1 to b.len do
		bj:=b[j]
		dx := bi.x - bj.x
		dy := bi.y - bj.y
		dz := bi.z - bj.z
		ss:=sqr(dx)+sqr(dy)+sqr(dz)
		mag := dt / (sqrt(ss)*(ss))
		bjmm:=bj.mass*mag
		bimm:=bi.mass*mag
		bi.vx -:= dx * bjmm
		bi.vy -:= dy * bjmm
		bi.vz -:= dz * bjmm
		bj.vx +:= dx * bimm
		bj.vy +:= dy * bimm
		bj.vz +:= dz * bimm
	od
od

for i in b.bounds do
	bi:=b[i]
	bi.x +:= dt*bi.vx

	bi.y +:= dt*bi.vy
	bi.z +:= dt*bi.vz
od
end

proc main=
	b::=()
	for i,x in b2 do
		b[i]::=x
	od
!	b::=copy(b2)
	offsetMomentum()
!	println energy():".9"
	println energy()
!	n:=5 million
!	n:=1 million
	n:=200'000
!	n:=1
	for i := 1 to n do advance(0.01) od
!	println energy():".9"
	println energy()
end

