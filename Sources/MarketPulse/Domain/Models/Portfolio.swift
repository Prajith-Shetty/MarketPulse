import Foundation

struct Portfolio {
    let id: UUID
    var ownerName: String //stored properties
    var availableBalance: Double {
        // willSet and didSet won't execute when availableBalance is first initialized.
        willSet { 
            print("New Balance: \(newValue)")
        }
        didSet { 
            print("Prev Balance: \(oldValue)")
            print("Portfolio balance updated")
        }
    }
    var holdingsValue: Double
    var totalBalance: Double { //read only computed property
        get { 
            return availableBalance + holdingsValue
        }
    }

    init(id: UUID = UUID(), ownerName: String, availableBalance: Double, holdingsValue: Double){
        self.id  = id
        self.ownerName = ownerName
        self.availableBalance = availableBalance
        self.holdingsValue = holdingsValue
    }

    mutating func deposit(amount: Double){
        availableBalance+=amount;
    }

    func getPortfolioSummary()->String {
        return "Owner Name: \(ownerName),\nAvailable Balance: \(availableBalance),\nTotal Balance: \(totalBalance)"
    }
}