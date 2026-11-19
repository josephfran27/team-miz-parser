x = 10
y = 5
flag = True

if x > y:
    result = x - y

if x == 10 and y != 3:
    x += 1
elif x <= 0 or not flag:
    x -= 1
else: 
    x = 0

if (x >= 5 and y < 10) or x % 2 == 0:
    z = x * 2
    if z > 20:
        z /=2
    else: 
        z *= 3
elif not (x < y):
    z = 1
else:
    z -= 1

if flag: count = 1