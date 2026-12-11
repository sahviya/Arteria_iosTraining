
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

// pg 3 - Student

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


// pg 2 - Structure and Class

// struct Point {
//     var x: Int
//     var y: Int
// }

// class Player {
//     var name = "Rin"
// }

// var p1 = Point(x: 1, y: 2)
// var p2 = p1

// p2.x = 9

// let a = Player()
// let b = a

// b.name = "kai"


// Structure - Value Type

// struct Progress {
//     var pages = 0
//     var quantity = 10
// }

// var first = Progress()
// var second = first

// second.pages = 10
// second.quantity = 2

// print(first.pages, first.quantity)
// print(second.pages, second.quantity)


// Class - Reference Type

// class Session {
//     var pages = 0
// }

// let session1 = Session()
// let session2 = session1

// session2.pages = 10

// print(session1.pages, session2.pages)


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
//         else {
//             return
//         }
//     }
// }

// var mybank = BankAccount(holder: "Sahviya", balance: 73495)

// print(mybank.holder)
// mybank.deposit(40000)
// print(mybank.balance)


// //------ Lab 05: Enums

// enum Download {
//     case waiting
//     case finished(fileName: String)
//     case failed(message: String)
// }

// let result = Download.finished(fileName: "notes.pdf")

// switch result {
// case .waiting:
//     print("Queued")

// case .finished(let file):
//     print(file)

// case .failed(let message):
//     print(message)
// }


//------ Lab 06: Protocols

// protocol Summarizable {
//     var summary: String { get }
// }

// struct Book: Summarizable {
//     let title: String

//     var summary: String {
//         "Book: \(title)"
//     }
// }

// let myBook = Book(title: "Swift Basics")
// print(myBook.summary)


// //------ Lab 07: Closures

// let names = ["Mina", "Bo", "kai", "Apple"]

// let sorted = names.sorted { left, right in
//     left.count < right.count
// }

// let result = names.sorted()
// let reverseresult = names.sorted(by: >)

print(reverseresult) // reverse alphabetical order
print(sorted)        // sorted by character count
print(result)        // alphabetical order


//------ Lab 08: Error Handling

// enum InputError: Error {
//     case negative
// }

// func squareRootInput(_ value: Int) throws -> Int {
//     guard value >= 0 else {
//         throw InputError.negative
//     }

//     return value
// }

// do {
//     let result = try squareRootInput(-3)
//     print(result)
// }
// catch InputError.negative {
//     print("Enter zero or a positive number")
// }
// catch {
//     print("Unexpected error: \(error)")
// }
