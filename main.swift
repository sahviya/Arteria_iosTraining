//lab 07 closures'
let names = ["Mina","Bo","kai","Apple"]
let sorted = names.sorted{left,right in left.count < right.count
}
let result = names.sorted()
let reverseresult = names.sorted(by: >)
print(reverseresult)// will print in reverse lexicograph
print(sorted)// will print in lexicograph
print(result)//will print based on num of characters


//lab 06 protocol
//protocol Summarizable{
//    var summary: String { get}
//    
//}
//struct Book: Summarizable{
//    let title : String
//    var summary: String{"Book: \(title)"}
//}
//let myBook = Book(title: "Swift Basics")
//print(myBook.summary)

//lab 05 enums
//enum Download{
//    case waiting
//    case finished(fileName:String)
//    case failed(message: String)
//}
//let result = Download.finished(fileName:"notes.pdf")
//switch result{
//case .waiting: print("Queued")
//case .finished(let file): print(file)
//case .failed(let message): print(message)
//}
//pg 2 lab 5 enums

////pg 4 lab3
//class BankAccount{
//    let holder: String
//    var balance : Double
//    
//    init(holder:String,balance:Double){
//        self.holder = holder
//        self.balance = balance
//    }
//    func deposit(_ amount:Double){
////        guard amount > 0 else {
////            return
////        }
//        
//        if amount > 0{
//            balance += amount
//        }
//        else{
//            return
//        }
//        balance += amount
//        }
//}
//var mybank = BankAccount(holder : "ziya",balance:73495)
//print(mybank.holder)
//mybank.deposit(40000)
//print(mybank.balance)
//
//
//
////lab03 pg 3
//struct Student{
//    var name : String
//    var marks: Int
//    
//    init(name: String, marks:Int){
//        self.name = name
//        self.marks = marks
//    }
//    
//    func result() -> String{
//        marks >= 40 ?"Pass":"Fail"
//    }
//}
//var res = Student(name:"ziya",marks: 50)
//print(res.result())

//---- Lab 03 pgm 2
//struct Point {var x: Int; var y: Int}
//class Player {var name = "Rin"}
//var p1 = Point(x:1,y:2)
//var p2 = p1
//p2.x = 9
//let a = Player()
//let b = a
//b.name = "kai"
////----Lab03
//struct Progress {
//    var pages = 0
//    var quantity = 10
//}
//var first = Progress()
//var second = first
//second.pages = 10
//second.quantity = 2
//print(first.pages,first.quantity)
//print(second.pages,second.quantity)


//class Session {var pages = 0}
//let a = Session()
//let b = a
//b.pages = 10
//print(a.pages,b.pages)

//------Lab02:
//var rawRating: String? = "ziya"
//if let text = rawRating,let rating = Int(text){
//    print("Rating: \(rating)stars")
//}
//else{
//    print("Rating is missing or invalid")
//}
//let fallback = rawRating ?? "No rating"
//print(fallback)




//-----Lab01 :
//let reader = "Sahviya"
//var pagesRead = 12
//pagesRead += 8
//let dailyGoal = 25
//let goalMet = pagesRead >= dailyGoal
//
//print("Reader:\(reader)")
//print("Pages today: \(pagesRead)")
//print("Goal met: \(goalMet)")
