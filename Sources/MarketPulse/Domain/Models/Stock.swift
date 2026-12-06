import Foundation

struct Stock: Identifiable, Hashable {
    let id: UUID
    let symbol: String
    let name: String
    var price: Double
    var percentageChange: Double

    init(id: UUID = UUID(), symbol: String, name: String, price: Double, percentageChange: Double){
        self.id = id
        self.symbol = symbol
        self.name = name
        self.price = price
        self.percentageChange = percentageChange
    }

    init(symbol: String, name: String){
        // Initializer delegation - self.init()
        self.init(symbol: symbol, name: name, price: 0, percentageChange: 0)
    }

    // Failable Initializers - init?
    init?(symbol: String, name: String, price: Double){
        let trimmedSymbol: String = Self.trimmedString(symbol)
        let trimmedName: String  = Self.trimmedString(name)
        guard !trimmedSymbol.isEmpty && !trimmedName.isEmpty && price>=0 else {
            return nil
        }
        self.init(symbol: trimmedSymbol, name: trimmedName, price: price, percentageChange: 0)
    }

    static func trimmedString(_ string: String)->String{
        return string.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}