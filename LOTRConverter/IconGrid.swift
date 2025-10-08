//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Ravindra Gaikwad on 11/09/25.
//

import SwiftUI

struct IconGrid: View {
    @Binding var selectedCurrency: Currency
    
    var body: some View {
        LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {
            ForEach(Currency.allCases) { currentCurrency in
                if currentCurrency == selectedCurrency {
                    CurrencyIcon(currencyImage: currentCurrency.image, currencyName: currentCurrency.name)
                        .shadow(color: .black, radius: 10)
                        .overlay {
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(lineWidth: 3)
                                .opacity(0.5)
                        }
                } else {
                    CurrencyIcon(currencyImage: currentCurrency.image, currencyName: currentCurrency.name)
                        .onTapGesture {
                            self.selectedCurrency = currentCurrency
                            print("IconGrid Currency: \(self.selectedCurrency)")
                        }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var selectedCurrency: Currency = .silverPiece
    IconGrid(selectedCurrency: $selectedCurrency)
}
