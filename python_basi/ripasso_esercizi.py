################################################################################################################
#Scrivi una funzione che prende una lista di numeri e restituisce la somma dei soli numeri pari.
def lista_pari(lista):
    sum = 0
    for e in lista:
        if e%2==0:
            sum += e
    return sum

#sum num pari = 2+4+6 = 12
my_list = [1, 2, 3, 4, 5, 6]
print(lista_pari(my_list))

################################################################################################################
#Dato un dizionario {"a": 10, "b": 3, "c": 7}, restituisci le chiavi ordinate per valore dal più grande al più piccolo.
my_dict = {"a": 10, "b": 3, "c": 7}
sorted_keys = sorted(my_dict, key=my_dict.get, reverse=True) #reverse = True perchè vogliamo dal più grande al più piccolo
print(sorted_keys)
################################################################################################################
#Scrivi una funzione che controlla se una stringa è palindroma senza usare [::-1]
#FUNZIONA SENZA SPAZI: itopinonavevanonipoti OK     i topi non avevano nipoti NO
#stringa = input("Inserisci la tua stringa per verificare se palindroma: ")
#l = len(stringa)
#palindroma = True
#for c in range(l):
#    if stringa[c] != stringa[l-1-c]:
#        palindroma = False
#        break
#if palindroma:
#    print("La stringa è palindroma")
#else:
#    print("La stringa non è palindroma")
################################################################################################################
#Hai una lista di parole, devi restituire un dizionario: chiave = parola, valore = numero di occorrenze.
words = ['apple', 'banana', 'apple', 'orange', 'banana', 'apple', 'kiwi']
dict_count = {}
for w in words:
    if w in dict_count:
        dict_count[w] += 1
    else: 
        dict_count[w] = 1
print(dict_count)
    






