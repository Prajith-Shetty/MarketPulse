import Foundation
import Observation

@Observable
class StocksViewModel {
    var stocks: [Stock]  = [Stock(symbol: "AAPL", name: "Apple", price: 168, percentageChange: 2),
    Stock(symbol: "MSFT", name: "Microsoft", price: 152, percentageChange: -2),
    Stock(symbol: "TSLA", name: "Tesla", price: 178, percentageChange: 3.7)]
}