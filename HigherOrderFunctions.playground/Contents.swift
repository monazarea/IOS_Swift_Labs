import UIKit

var arr = [1, 2, 3, 4, 5]

print ( arr.filter{$0 % 2 != 0}.map{Double($0)})

let names = [["ali", "ahmed", "mohamed"], ["yasmeen", "mona"]]
print( names.flatMap{$0}.map{$0.capitalized})

let values = [10, 20, 30]
print(values.map{String($0 * 10)})

let stringNums = ["10", "20", "30"]
print(stringNums.compactMap{Int($0)}.reduce(1,*))
