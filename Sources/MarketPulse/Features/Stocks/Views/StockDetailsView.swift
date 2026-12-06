#if canImport(SwiftUI)
import SwiftUI

struct StockDetailsView: View {
    var stock: Stock
    var body: some View {
        VStack {
            Text(stock.name)
            Text(stock.symbol)
            Text(stock.price, format: .currency(code: "USD"))
            Text("\(stock.percentageChange>0 ? "+":"")\(String(format:"%.2f",stock.percentageChange))%")
            .foregroundStyle(
                stock.percentageChange>0 ? .green : 
                (stock.percentageChange<0 ? .red: .secondary)
            )
        }
        .navigationTitle("Stock Details")
    }
}

#endif