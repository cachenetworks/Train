# Independent reference: Python's built-in stable sort rather than merge-sort implementation.
state=12345
records=[]
for i in range(250000):
    state=state*48271%2147483647; stamp=state%4096
    state=state*48271%2147483647; customer=state%97
    state=state*48271%2147483647; amount=state%100000
    records.append((stamp,customer,amount,i))
records.sort(key=lambda r:r[:2])
checksum=0
for t,c,a,i in records:
    checksum=(checksum*131+t*7+c*11+a*13+i)%1000000007
print(len(records), checksum, 0)
