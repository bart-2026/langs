function a(k,x1,x2,x3,x4,x5)
  local function b()
    k = k - 1
    return a(k,b,x1,x2,x3,x4)
  end
   if k <= 0 then return x4() + x5() else return b() end
end
 
function K(n)
  return function()
    return n
  end
end
 
for n=1,500 do
	for i=1,13 do
		x=a(i, K(1), K(-1), K(-1), K(1), K(0))
	end
end
print(x)
