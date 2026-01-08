//
//  ContentView.swift
//  Calculator-App
//
//  Created by FDC.Kyle-NC-IOS on 09/15/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var calculator = CalculatorViewModel()
    
    var body: some View {
        ZStack {
            // Vibrant gradient background
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.2, green: 0.1, blue: 0.4),
                    Color(red: 0.3, green: 0.2, blue: 0.5),
                    Color(red: 0.4, green: 0.3, blue: 0.6),
                    Color(red: 0.5, green: 0.2, blue: 0.7)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                    .frame(height: 40)
                
                // Glassmorphism display card
                VStack(alignment: .trailing, spacing: 8) {
                    Text(calculator.display)
                        .font(.system(size: 72, weight: .ultraLight, design: .rounded))
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.3)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 32)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .background(
                    RoundedRectangle(cornerRadius: 30)
                        .fill(.ultraThinMaterial)
                        .shadow(color: .black.opacity(0.3), radius: 20, x: 0, y: 10)
                )
                .padding(.horizontal, 20)
                
                Spacer()
                
                // Buttons grid with modern design
                VStack(spacing: 16) {
                    // Row 1: Clear, Erase, %, ÷
                    HStack(spacing: 16) {
                        CalculatorButton(
                            title: calculator.isAllClear ? "AC" : "C",
                            color: .secondary,
                            action: { calculator.clear() }
                        )
                        CalculatorButton(
                            title: "⌫",
                            color: .secondary,
                            action: { calculator.erase() }
                        )
                        CalculatorButton(
                            title: "%",
                            color: .secondary,
                            action: { calculator.percentage() }
                        )
                        CalculatorButton(
                            title: "÷",
                            color: .primary,
                            action: { calculator.setOperation(.divide) }
                        )
                    }
                    
                    // Row 2: 7, 8, 9, ×
                    HStack(spacing: 16) {
                        CalculatorButton(
                            title: "7",
                            color: .number,
                            action: { calculator.inputNumber("7") }
                        )
                        CalculatorButton(
                            title: "8",
                            color: .number,
                            action: { calculator.inputNumber("8") }
                        )
                        CalculatorButton(
                            title: "9",
                            color: .number,
                            action: { calculator.inputNumber("9") }
                        )
                        CalculatorButton(
                            title: "×",
                            color: .primary,
                            action: { calculator.setOperation(.multiply) }
                        )
                    }
                    
                    // Row 3: 4, 5, 6, −
                    HStack(spacing: 16) {
                        CalculatorButton(
                            title: "4",
                            color: .number,
                            action: { calculator.inputNumber("4") }
                        )
                        CalculatorButton(
                            title: "5",
                            color: .number,
                            action: { calculator.inputNumber("5") }
                        )
                        CalculatorButton(
                            title: "6",
                            color: .number,
                            action: { calculator.inputNumber("6") }
                        )
                        CalculatorButton(
                            title: "−",
                            color: .primary,
                            action: { calculator.setOperation(.subtract) }
                        )
                    }
                    
                    // Row 4: 1, 2, 3, +
                    HStack(spacing: 16) {
                        CalculatorButton(
                            title: "1",
                            color: .number,
                            action: { calculator.inputNumber("1") }
                        )
                        CalculatorButton(
                            title: "2",
                            color: .number,
                            action: { calculator.inputNumber("2") }
                        )
                        CalculatorButton(
                            title: "3",
                            color: .number,
                            action: { calculator.inputNumber("3") }
                        )
                        CalculatorButton(
                            title: "+",
                            color: .primary,
                            action: { calculator.setOperation(.add) }
                        )
                    }
                    
                    // Row 5: 0, ., =
                    HStack(spacing: 16) {
                        CalculatorButton(
                            title: "0",
                            color: .number,
                            isWide: true,
                            action: { calculator.inputNumber("0") }
                        )
                        CalculatorButton(
                            title: ".",
                            color: .number,
                            action: { calculator.inputDecimal() }
                        )
                        CalculatorButton(
                            title: "=",
                            color: .primary,
                            action: { calculator.calculate() }
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
    }
}

// Calculator Button Component
struct CalculatorButton: View {
    let title: String
    let color: ButtonColor
    var isWide: Bool = false
    let action: () -> Void
    
    enum ButtonColor {
        case number, secondary, primary
        
        var backgroundGradient: LinearGradient {
            switch self {
            case .number:
                return LinearGradient(
                    gradient: Gradient(colors: [
                        Color.white.opacity(0.25),
                        Color.white.opacity(0.15)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .secondary:
                return LinearGradient(
                    gradient: Gradient(colors: [
                        Color.white.opacity(0.35),
                        Color.white.opacity(0.25)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            case .primary:
                return LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.8, green: 0.4, blue: 1.0),
                        Color(red: 0.6, green: 0.3, blue: 0.9),
                        Color(red: 0.4, green: 0.2, blue: 0.8)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
        }
        
        var foregroundColor: Color {
            switch self {
            case .number, .secondary: return .white
            case .primary: return .white
            }
        }
        
        var shadowColor: Color {
            switch self {
            case .number, .secondary:
                return .white.opacity(0.1)
            case .primary:
                return Color(red: 0.6, green: 0.3, blue: 0.9).opacity(0.5)
            }
        }
    }
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 32, weight: .semibold, design: .rounded))
                .foregroundColor(color.foregroundColor)
                .frame(width: isWide ? 172 : 82, height: 82)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(color.backgroundGradient)
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            .white.opacity(0.3),
                                            .white.opacity(0.1)
                                        ]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1.5
                                )
                        )
                        .shadow(color: color.shadowColor, radius: 15, x: 0, y: 8)
                        .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                )
        }
        .buttonStyle(CalculatorButtonStyle())
    }
}

// Button Style for press animation with haptic feedback
struct CalculatorButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .brightness(configuration.isPressed ? -0.1 : 0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

// Calculator View Model
class CalculatorViewModel: ObservableObject {
    @Published var display: String = "0"
    @Published var isAllClear: Bool = true
    
    private var currentNumber: Double = 0
    private var previousNumber: Double = 0
    private var operation: Operation?
    private var isEnteringNumber: Bool = false
    private var hasDecimal: Bool = false
    
    enum Operation {
        case add, subtract, multiply, divide
    }
    
    func inputNumber(_ number: String) {
        if isAllClear {
            display = number
            isAllClear = false
            isEnteringNumber = true
        } else if isEnteringNumber {
            if display == "0" {
                display = number
            } else {
                display += number
            }
        } else {
            display = number
            isEnteringNumber = true
        }
        currentNumber = Double(display) ?? 0
    }
    
    func inputDecimal() {
        if isAllClear {
            display = "0."
            isAllClear = false
            isEnteringNumber = true
            hasDecimal = true
        } else if isEnteringNumber {
            if !display.contains(".") {
                display += "."
                hasDecimal = true
            }
        } else {
            display = "0."
            isEnteringNumber = true
            hasDecimal = true
        }
    }
    
    func setOperation(_ op: Operation) {
        if let previousOp = operation, isEnteringNumber {
            calculate()
        } else {
            previousNumber = currentNumber
        }
        
        operation = op
        isEnteringNumber = false
        hasDecimal = false
    }
    
    func calculate() {
        guard let op = operation else { return }
        
        let result: Double
        
        switch op {
        case .add:
            result = previousNumber + currentNumber
        case .subtract:
            result = previousNumber - currentNumber
        case .multiply:
            result = previousNumber * currentNumber
        case .divide:
            result = currentNumber != 0 ? previousNumber / currentNumber : 0
        }
        
        display = formatResult(result)
        currentNumber = result
        previousNumber = 0
        operation = nil
        isEnteringNumber = false
        hasDecimal = false
        isAllClear = true
    }
    
    func clear() {
        display = "0"
        currentNumber = 0
        previousNumber = 0
        operation = nil
        isEnteringNumber = false
        hasDecimal = false
        isAllClear = true
    }
    
    func erase() {
        guard isEnteringNumber, display.count > 1 else {
            // If only one digit or not entering a number, clear to zero
            display = "0"
            currentNumber = 0
            isEnteringNumber = false
            isAllClear = true
            return
        }
        
        // Remove the last character
        display.removeLast()
        
        // If display becomes empty or just "-", set to "0"
        if display.isEmpty || display == "-" {
            display = "0"
            currentNumber = 0
            isAllClear = true
            isEnteringNumber = false
        } else {
            // Update current number from display
            currentNumber = Double(display) ?? 0
            // Check if decimal point was removed
            hasDecimal = display.contains(".")
        }
    }
    
    func percentage() {
        if let value = Double(display) {
            let newValue = value / 100
            display = formatResult(newValue)
            currentNumber = newValue
            isEnteringNumber = false
        }
    }
    
    private func formatResult(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(format: "%.0f", value)
        } else {
            // Limit decimal places to avoid overflow
            let formatter = NumberFormatter()
            formatter.maximumFractionDigits = 9
            formatter.minimumFractionDigits = 0
            return formatter.string(from: NSNumber(value: value)) ?? "0"
        }
    }
}

#Preview {
    ContentView()
}
