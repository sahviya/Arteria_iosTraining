
//
//  main.swift
//  day002
//
//  Created by Sahviya on 12/12/26.
//

import Foundation

//----- Lab 01 :

// let reader = "Sahviya"
// var pagesRead = 12
// pagesRead += 8

// let dailyGoal = 25
// let goalMet = pagesRead >= dailyGoal

// print("Reader: \(reader)")
// print("Pages today: \(pagesRead)")
// print("Goal met: \(goalMet)")


//------ Lab 02: Optionals

// var rawRating: String? = "ziya"

// if let text = rawRating, let rating = Int(text) {
//     print("Rating: \(rating) stars")
// }
// else {
//     print("Rating is missing or invalid")
// }

// let fallback = rawRating ?? "No rating"
// print(fallback)


//------ Lab 03: Structures and Classes

// struct Student {
//     var name: String
//     var marks: Int

//     init(name: String, marks: Int) {
//         self.name = name
//         self.marks = marks
//     }

//     func result() -> String {
//         marks >= 40 ? "Pass" : "Fail"
//     }
// }

// var res = Student(name: "ziya", marks: 50)
// print(res.result())


//------ Lab 04: Classes and Methods

// class BankAccount {
//     let holder: String
//     var balance: Double

//     init(holder: String, balance: Double) {
//         self.holder = holder
//         self.balance = balance
//     }

//     func deposit(_ amount: Double) {
//         if amount > 0 {
//             balance += amount
//         }
//     }
// }


//------ Lab 05: Enums

// enum Download {
//     case waiting
//     case finished(fileName: String)
//     case failed(message: String)
// }


//------ Lab 06: Protocols

// protocol Summarizable {
//     var summary: String { get }
// }


//------ Lab 07: Closures

// let names = ["Mina", "Bo", "kai", "Apple"]

// let sorted = names.sorted { left, right in
//     left.count < right.count
// }

// let result = names.sorted()
// let reverseresult = names.sorted(by: >)

// print(reverseresult)
// print(sorted)
// print(result)


//------ Lab 08: Error Handling

// enum InputError: Error {
//     case negative
// }


//------ Lab 09: Closures

// Closure

// let add: (Int, Int) -> Int = { a, b in
//     return a + b
// }

// Modify add to accept an array of numbers and return their sum

// let add1: ([Int]) -> Int = { numbers in
//     var sum = 0
//     for num in numbers {
//         sum += num
//     }
//     return sum
// }

// let even: (Int) -> Bool = { num in
//     guard num % 2 == 0 else {
//         return false
//     }
//     return true
// }


// 4.2 Closures with Collection Methods

// let numbers = [1, 2, 3, 4, 5, 6]

// let doubled = numbers.map { number in number * 2 }
// let evens = numbers.filter { $0.isMultiple(of: 2) }

// let total = numbers.reduce(0) { partial, value in
//     partial + value
// }


// 4.3 Trailing and Escaping Closures

func calculate(_ a: Int, _ b: Int,
               using operation: (Int, Int) -> Int) -> Int {
    operation(a, b)
}

let product = calculate(6, 7) { $0 * $1 }
print(product)

var savedCompletion: (() -> Void)?

func register(completion: @escaping () -> Void) {
    savedCompletion = completion
}

register {
    print("This runs later")
}

savedCompletion?()


// 4.4 Capturing Self and Avoiding Cycles

class ScreenController {
    var onFinish: (() -> Void)?

    func configure() {
        onFinish = { [weak self] in
            self?.finish()
        }
    }

    func finish() {
        print("Finished")
    }
}
