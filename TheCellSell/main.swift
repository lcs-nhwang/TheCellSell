//
//  main.swift
//  TheCellSell
//
//  Created by Nicholas Hwang on 4/10/2025.
//
import Foundation
 
import Foundation
 
// 1. Input
 
// Get number of daytime minutes
var dayTimeMinutes = 0
var eveningMinutes = 0
var weekendMinutes = 0

while true {
    
    // Prompt
    print("Number of daytime minutes?")
    
    // Collect input
    guard let givenInput = readLine() else {
        // Repeat prompt, no input given
        continue
    }
    
    // Convert to integer
    guard let givenInteger = Int(givenInput) else {
        // Repeat prompt, not an integer
        continue
    }
    
    // Now we have an integer, break input loop
    dayTimeMinutes = givenInteger

    print("Number of evening minutes?")
    
    // Collect input
    guard let givenInput = readLine() else {
        // Repeat prompt, no input given
        continue
    }
    
    // Convert to integer
    guard let givenInteger = Int(givenInput) else {
        // Repeat prompt, not an integer
        continue
    }
    
    // Now we have an integer, break input loop
    eveningMinutes = givenInteger
    
    print("Number of weekend minutes?")
    
    // Collect input
    guard let givenInput = readLine() else {
        // Repeat prompt, no input given
        continue
    }
    
    // Convert to integer
    guard let givenInteger = Int(givenInput) else {
        // Repeat prompt, not an integer
        continue
    }
    
    // Now we have an integer, break input loop
    weekendMinutes = givenInteger
    break
}
 
// 2. Process
 
// Calculate costs for plan A
var a = 0.0
 
// Add daytime  cost
a += (Double((dayTimeMinutes - 100)) * 25 ) / 100
if a < 0{
    a = 0
}
// Add evening cost
a += (Double(eveningMinutes) * 15) / 100

// Add weekend cost
a += (Double(weekendMinutes) * 20) / 100

// Calculate costs for plan B
var b = 0.0
 
// Add daytime  cost
b += (Double((dayTimeMinutes - 250)) * 45) / 100
if b < 0{
    b = 0
}
// Add evening cost
b += (Double(eveningMinutes) * 35) / 100

// Add weekend cost
b += (Double(weekendMinutes) * 25) / 100



// 3. Output
print("Plan A costs \(a)")
print("Plan B costs \(b)")

if a < b{
    print("Plan A is cheapest.")
}else if a > b{
    print("Plan B is cheapest.")
}else {
    print("Plans A and B are the same price.")
}
 


