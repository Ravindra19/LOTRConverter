//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Ravindra Gaikwad on 12/09/25.
//

import TipKit

struct CurrencyTip: Tip {
    var title = Text("Change Currency")
    
    var message: Text? = Text("You can tap the left or right currency icon to bring up the select currency screen.")
    
    var image: Image? = Image(systemName: "hand.tap.fill")
}
