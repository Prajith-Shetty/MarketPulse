#if canImport(SwiftUI)
import SwiftUI

struct StocksView: View {
    let stocks = [Stock(symbol: "AAPL", name: "Apple", price: 168, percentageChange: 2),
    Stock(symbol: "MSFT", name: "Microsoft", price: 152, percentageChange: -2),
    Stock(symbol: "TSLA", name: "Tesla", price: 178, percentageChange: 3.7)]
    var body: some View {
        NavigationStack {
            List(stocks){ stock in
                VStack {
                    HStack{
                        Text(stock.name)
                        Spacer()
                        Text("\(stock.price)")
                    }
                    HStack {
                        Text(stock.symbol)
                        Spacer()
                        Text("\(stock.percentageChange)%")
                    }
                }
            }
            .navigationTitle("Stocks")
        }
    }
}

#endif