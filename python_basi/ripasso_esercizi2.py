################################################################################################################
#Fattoriale ricorsivo
def fattoriale_ricorsivo(n):
    if n==0:
        return 1
    else:
       return n * fattoriale_ricorsivo(n-1)

def fattoriale_iterativo(n):
    ris = 1
    for e in range(1, n+1):
        ris *= e
    return ris
            
print(fattoriale_iterativo(5))
################################################################################################################
#Riversa una lsita 
my_list = [1, 2, 3, 4, 5, 6]
my_list2 = ['apple', 'banana', 'apple', 'orange', 'banana', 'apple', 'kiwi']
rev_my_list = my_list[::-1]
print(rev_my_list)
my_list2.reverse()  #mofica direttamente la lista 
print(my_list2)
print("Max:", max(my_list)) 
