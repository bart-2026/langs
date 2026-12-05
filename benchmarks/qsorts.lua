local function main(size)
	data={}
	for i=1,size do
	 	data[i]=tostring((size-i+1) ~ 654321)
	end

	isort(data, 1, size)

	for i=1,size do
		if i<10 or i>(size-10) then
	 	 	print(i, data[i])
		end
	end

end

function isort(a, ll, rr)
	i=ll
	j=rr

	pivot=a[(ll+rr)//2]

	while true do
		while pivot>a[i] and i<rr do i=i+1 end
		while pivot<a[j] and j>ll do j=j-1 end

		if i<=j then
			t=a[i]; a[i]=a[j]; a[j]=t
			i=i+1
			j=j-1
		end
		if i>j then
			break
		end
	end

	if ll<j then isort(a, ll, j) end
	if i<rr then isort(a, i, rr) end
end

main(1000000)
