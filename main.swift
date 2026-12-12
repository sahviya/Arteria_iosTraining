//
//  main.swift
//  day002
//
//  Created by Sahviya on 12/12/26.
//

import Foundation




//closure
//let add: (Int,Int) -> Int = { a , b in
//return a+b
//}
//print(add(4,6))
//
////modify add to accept an array of numbers.. it shd return there sum
//let add1: ([Int]) -> Int = { numbers in var sum = 0
//    for num in numbers{
//        sum += num
//    }
//    return sum
//}
//print(add1([4,6,10,20]))
//
//let even :(Int) -> Bool = {num in
//    guard num%2==0 else{
//        return false
//    }
//    return true
//}
//print(even(4))


////4.2 closures with collection methods
//let numbers = [1,2,3,4,5,6]
//let doubled = numbers.map{ number in number * 2}
//let evens = numbers.filter{$0.isMultiple(of: 2)}
//let total = numbers.reduce(0) { partial, value in partial+value
//}
//print(doubled)
//print(evens)
//print(total)
//

//4.3 trailing and escaping closures
func calculate(_ a:Int, _ b : Int,
               using operation: (Int, Int) -> Int) -> Int{
    operation(a,b)
}
let product = calculate(6, 7){$0 * $1}
print(product)

var savedCompletion: (() -> Void)?
func register(completion: @escaping() -> Void){
    savedCompletion = completion
}
register {
    print("This runs later")
}
savedCompletion?()

//4.4 Capturing self and avoiding cycles
class ScreenController{
    var onFishish: (() -> Void)?
    
    func configure(){
        onFishish = { [weak self] in
            self?.finish()
        }
    }
    func finish(){
        print("Finished")
    }
}
                        
