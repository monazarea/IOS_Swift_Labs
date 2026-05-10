class Person {
    var baseSalary: Double
    
    init(baseSalary: Double) {
        self.baseSalary = baseSalary
    }
    
    func getSalary() -> Double {
        return baseSalary
    }
}

class Employee: Person {
    
    
    
    override func getSalary() -> Double {
        return baseSalary +  100
    }
}

class Manager: Person {
    
    
    
    override func getSalary() -> Double {
        return baseSalary + 200
    }
}
