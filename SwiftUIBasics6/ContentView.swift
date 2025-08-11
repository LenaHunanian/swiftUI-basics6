//
//  ContentView.swift
//  SwiftUIBasics6
//
//  Created by Lena Hunanian on 06.08.25.
//

import SwiftUI

struct ContentView: View {
    @State private var groceries: [Product] = [
        Product( name: "Bananas", isEnabled: true),
        Product( name: "Apples", isEnabled:false),
        Product( name: "Oranges", isEnabled: true),
        Product( name: "Milk", isEnabled: false),
        Product( name: "Bread", isEnabled: false),
    ]
    
    var body: some View {
        List{
            ForEach($groceries){ $product in
                HStack{
                    Text(product.name)
                        .opacity(product.isEnabled ? 1 : 0.5)
                    
                    Spacer()
                    
                    Toggle("", isOn: $product.isEnabled)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
