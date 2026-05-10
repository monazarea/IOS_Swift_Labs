//class A {
//    var age = 24
//    func fromClass(){
//        print("Class Method")
//    }
//    // subscript
//    private var ages = [ 2, 3, 4, 5, 6, 7]
//    private var names = [ "Mona", "Esraa", "Hend", "Yomna", "Fatema", "Alaa"]
//    
//    subscript (index : Int )->(String, Int){
//        set(newValue){
//            names[index] = newValue.0
//            ages[index] = newValue.1
//        }
//        get{
//            return (names[index],ages[index])
//        }
//    }
//}
//struct B {
//    var count : Int = 9
//    func fromStruct(){
//        print("Struct Method")
//    }
//}
//
//
//var a = A()
//var a2 = a
//
//a[0] = ("Mohamed", 27)
//print(a[0])
//print(a[2])
//
//a.age = 23
//print(a.age)
//print(a2.age)
//
//
////var b = B()
//var b = B(count: 0)
//var b2 = b
//b.count = 7
//print(b.count)
//print(b2.count)

class Parent{
    var num1 = 0
    // read write
    var num2 : Int{
        get{return 200}
        set{print("read write")}
    }
    // read only
    var num3 :Int{
        get{return 300}
    }
    func hello(){
        print("Hello From Parent")
    }
    init(){
        print("parent init")
    }
    
}

class Child : Parent{
    override var num1: Int{
        get{return 10}
        set{}
    }
    
    override var num3: Int{
        get{return 100}
        set{}
    }
    
    override func hello() {
        print("Hello From Child")
    }
    
    override init() {
        super.init()
        print("Child init")
    }
}

var childObj = Child()
print(childObj.num1)
print(childObj.num3)
print(childObj.num2)
childObj.hello()

