//
//  Groceries.swift
//  SwiftUIBasics6
//
//  Created by Lena Hunanian on 06.08.25.
//
import SwiftUI

struct Product: Identifiable {
    let id: UUID = UUID()
    let name: String
    var isEnabled : Bool
}

