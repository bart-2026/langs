def BottomUpTree(depth):
  if depth > 0:
    return [BottomUpTree(depth-1), BottomUpTree(depth-1)]
  else:
    return [0]
  #end
#end

def ItemCheck(tree):
  if len(tree)==2:
    return 1 + ItemCheck(tree[0]) + ItemCheck(tree[1])
  else:
    return 1
  #end
#end

N = 15
mindepth = 4
maxdepth = mindepth + 2
if maxdepth < N: maxdepth = N

stretchdepth = maxdepth + 1
stretchtree = BottomUpTree(stretchdepth)

print("stretch tree of depth", stretchdepth, "check:", ItemCheck(stretchtree))


longlivedtree = BottomUpTree(maxdepth)

for depth in range(mindepth, maxdepth+1, 2):
  iterations = 2 ** (maxdepth - depth + mindepth)
  check = 0
  for i in range(1,iterations+1):
    check += ItemCheck(BottomUpTree(depth))
  #end

  print(iterations,"trees of depth", depth, "check:",check)

#end

print("long lived tree of depth",maxdepth,"check:",ItemCheck(longlivedtree))
