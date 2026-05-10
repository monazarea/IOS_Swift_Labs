func factorialRecursive(_ n: Int) -> Int {
    if n == 0 {
        return 1
    }
    return n * factorialRecursive(n - 1)
}
//-------------------------------------------
func powerRecursive(_ base:Int, _ power:Int)->Int{
    
    if(power == 0) {return 1}
    return base * powerRecursive(base, power-1)
}

func powerloop(_ base: Int, _ power: Int)->Int{
    var result = 1
    for _ in 1...power{
        result *= base
    }
    return result
}
//-------------------------------------------

func sortArray(numbers: [Int]) -> [Int] {
    var arrayToSort = numbers
    
    let n = arrayToSort.count
    for i in 0..<n {
        for j in 0..<(n - 1 - i) {
            if arrayToSort[j] > arrayToSort[j + 1] {
                let temp = arrayToSort[j]
                arrayToSort[j] = arrayToSort[j + 1]
                arrayToSort[j + 1] = temp
            }
        }
    }
    return arrayToSort
}
//-------------------------------------------


let myNumbers = [10, -1, 3, 7, 2]
print(sortArray(numbers: myNumbers))
print(factorialRecursive(5))
print(powerRecursive(2, 5))
print(powerloop(2, 3))

