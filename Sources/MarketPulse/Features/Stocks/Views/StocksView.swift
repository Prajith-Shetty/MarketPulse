#if canImport(SwiftUI)
import SwiftUI

struct StocksView: View {
    @State private var viewModel = StocksViewModel()
    var body: some View {
        NavigationStack {
            List(viewModel.stocks){ stock in
                NavigationLink(value: stock) {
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
            }
            .navigationTitle("Stocks")
            .navigationDestination(for: Stock.self){ stock in
                StockDetailsView(stock: stock)
            }   
        }
    }
}

#endif