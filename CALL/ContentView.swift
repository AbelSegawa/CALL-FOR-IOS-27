import SwiftUI

struct ContentView: View {
    // Launch Splash & Greeting States
    @State private var isLaunching = true
    @State private var launchProgress: CGFloat = 0.0
    @State private var showCreatorText = false
    @State private var liquidScale: CGFloat = 0.5
    @State private var appLoaded = false
    
    // Calculator States
    @State private var display = "0"
    @State private var previousNumber: Double = 0
    @State private var operation: String? = nil
    @State private var typingNewNumber = true
    
    // Liquid Glass Animated Background Positions
    @State private var animateBlob1 = false
    @State private var animateBlob2 = false
    @State private var animateBlob3 = false

    let buttons: [[String]] = [
        ["C", "±", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "-"],
        ["1", "2", "3", "+"],
        ["0", ".", "="]
    ]

    var body: some View {
        ZStack {
            // MARK: - LIQUID GLASS BACKGROUND
            Color(red: 0.04, green: 0.05, blue: 0.09)
                .ignoresSafeArea()
            
            // Floating Liquid Glass Blobs
            ZStack {
                // Liquid Blob 1 (Amber / Gold Caustic)
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color.orange.opacity(0.45), Color.purple.opacity(0.1), .clear],
                            center: .center, startRadius: 20, endRadius: 280
                        )
                    )
                    .frame(width: 400, height: 400)
                    .blur(radius: 50)
                    .offset(x: animateBlob1 ? -80 : 60, y: animateBlob1 ? -150 : -220)
                    .scaleEffect(animateBlob1 ? 1.15 : 0.9)
                
                // Liquid Blob 2 (Electric Cyan / Glass Blue)
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color.cyan.opacity(0.4), Color.blue.opacity(0.05), .clear],
                            center: .center, startRadius: 10, endRadius: 260
                        )
                    )
                    .frame(width: 380, height: 380)
                    .blur(radius: 45)
                    .offset(x: animateBlob2 ? 100 : -60, y: animateBlob2 ? 80 : 160)
                    .scaleEffect(animateBlob2 ? 0.85 : 1.1)
                
                // Liquid Blob 3 (Magenta Liquid Glass Core)
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color.pink.opacity(0.3), Color.clear],
                            center: .center, startRadius: 10, endRadius: 200
                        )
                    )
                    .frame(width: 320, height: 320)
                    .blur(radius: 40)
                    .offset(x: animateBlob3 ? -40 : 120, y: animateBlob3 ? 200 : -40)
            }
            .blendMode(.screen)
            .opacity(0.85)
            .onAppear {
                withAnimation(Animation.easeInOut(duration: 7.0).repeatForever(autoreverses: true)) {
                    animateBlob1.toggle()
                }
                withAnimation(Animation.easeInOut(duration: 8.5).repeatForever(autoreverses: true)) {
                    animateBlob2.toggle()
                }
                withAnimation(Animation.easeInOut(duration: 9.0).repeatForever(autoreverses: true)) {
                    animateBlob3.toggle()
                }
            }

            // MARK: - MAIN INTERFACE
            VStack(spacing: 14) {
                // Header Bar
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("CALL FOR IOS 27")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .tracking(3)
                            .foregroundColor(.white.opacity(0.65))
                        
                        Text("Abel Ssegawa Edition")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .foregroundColor(.cyan.opacity(0.8))
                    }
                    Spacer()
                    Image(systemName: "drop.fill")
                        .foregroundColor(.cyan.opacity(0.9))
                        .font(.system(size: 15))
                        .shadow(color: .cyan, radius: 8)
                }
                .padding(.horizontal, 24)
                .padding(.top, 10)
                
                Spacer()
                
                // Glass Calculator Display
                HStack {
                    Spacer()
                    Text(display)
                        .font(.system(size: 74, weight: .thin, design: .rounded))
                        .foregroundColor(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.35)
                        .padding(.horizontal, 28)
                        .shadow(color: .white.opacity(0.15), radius: 10)
                }
                
                // Liquid Glass Buttons Grid
                VStack(spacing: 12) {
                    ForEach(buttons, id: \.self) { row in
                        HStack(spacing: 12) {
                            ForEach(row, id: \.self) { button in
                                Button(action: {
                                    triggerHaptic()
                                    buttonTapped(button)
                                }) {
                                    ZStack {
                                        // Glass Base Layer
                                        RoundedRectangle(cornerRadius: buttonWidth() / 2)
                                            .fill(glassFill(button))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: buttonWidth() / 2)
                                                    .strokeBorder(
                                                        LinearGradient(
                                                            colors: [
                                                                .white.opacity(0.35),
                                                                .white.opacity(0.08),
                                                                .clear,
                                                                .white.opacity(0.12)
                                                            ],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        ),
                                                        lineWidth: 1.2
                                                    )
                                            )
                                            .shadow(color: .black.opacity(0.25), radius: 8, x: 0, y: 6)
                                        
                                        // High Gloss Specular Reflection
                                        RoundedRectangle(cornerRadius: buttonWidth() / 2)
                                            .fill(
                                                LinearGradient(
                                                    colors: [.white.opacity(0.12), .clear],
                                                    startPoint: .top,
                                                    endPoint: .center
                                                )
                                            )
                                        
                                        // Button Text
                                        Text(button)
                                            .font(.system(size: 32, weight: .medium, design: .rounded))
                                            .foregroundColor(textColor(button))
                                            .shadow(color: textShadowColor(button), radius: 6)
                                    }
                                    .frame(
                                        width: button == "0" ? buttonWidth() * 2 + 12 : buttonWidth(),
                                        height: buttonWidth()
                                    )
                                }
                            }
                        }
                    }
                }
                .padding(.bottom, 22)
            }
            .blur(radius: isLaunching ? 15 : 0)
            .scaleEffect(isLaunching ? 0.94 : 1.0)
            .opacity(appLoaded ? 1.0 : 0.0)

            // MARK: - COOL "MADE BY ABEL SSEGAWA" LAUNCH SEQUENCE
            if isLaunching {
                ZStack {
                    // Frosted Liquid Glass Overlay
                    Rectangle()
                        .fill(.ultraThinMaterial)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 24) {
                        Spacer()
                        
                        // Liquid Ring / Brand Logo
                        ZStack {
                            Circle()
                                .stroke(
                                    LinearGradient(
                                        colors: [.cyan, .purple, .orange, .cyan],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 4
                                )
                                .frame(width: 100, height: 100)
                                .scaleEffect(liquidScale)
                                .rotationEffect(.degrees(animateBlob1 ? 360 : 0))
                                .blur(radius: 1)
                            
                            Image(systemName: "drop.bubble.fill")
                                .font(.system(size: 42))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.white, .cyan.opacity(0.9)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .shadow(color: .cyan.opacity(0.6), radius: 12)
                        }
                        
                        VStack(spacing: 8) {
                            Text("CALL")
                                .font(.system(size: 38, weight: .black, design: .rounded))
                                .tracking(6)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.white, .white.opacity(0.8)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                            
                            Text("FOR IOS 27")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .tracking(4)
                                .foregroundColor(.cyan)
                        }
                        
                        Spacer()
                        
                        // Creator Tag Glass Panel
                        if showCreatorText {
                            VStack(spacing: 6) {
                                Text("MADE BY")
                                    .font(.system(size: 11, weight: .bold, design: .rounded))
                                    .tracking(4)
                                    .foregroundColor(.white.opacity(0.5))
                                
                                Text("ABEL SSEGAWA")
                                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                                    .tracking(2)
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [.white, .orange, .cyan],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .shadow(color: .orange.opacity(0.3), radius: 8)
                            }
                            .padding(.horizontal, 24)
                            .padding(.vertical, 14)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(.white.opacity(0.06))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(.white.opacity(0.18), lineWidth: 1)
                                    )
                            )
                            .transition(.asymmetric(
                                insertion: .scale(scale: 0.85).combined(with: .opacity),
                                removal: .opacity
                            ))
                        }
                        
                        // Liquid Progress Bar
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(.white.opacity(0.1))
                                .frame(width: 180, height: 6)
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        colors: [.cyan, .orange],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: 180 * launchProgress, height: 6)
                                .shadow(color: .cyan.opacity(0.5), radius: 4)
                        }
                        .padding(.top, 10)
                        .padding(.bottom, 40)
                    }
                }
                .onAppear {
                    triggerHapticNotification()
                    
                    withAnimation(.spring(response: 1.2, dampingFraction: 0.6)) {
                        liquidScale = 1.0
                    }
                    
                    withAnimation(.easeIn(duration: 0.5).delay(0.4)) {
                        showCreatorText = true
                    }
                    
                    withAnimation(.linear(duration: 2.2)) {
                        launchProgress = 1.0
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) {
                        withAnimation(.spring(response: 0.7, dampingFraction: 0.8)) {
                            isLaunching = false
                            appLoaded = true
                        }
                    }
                }
            }
        }
    }

    // Dynamic Button Sizing
    func buttonWidth() -> CGFloat {
        let screenWidth = UIScreen.main.bounds.width > 0 ? UIScreen.main.bounds.width : 390
        return (screenWidth - (5 * 12)) / 4
    }

    // Liquid Glass Colors
    func glassFill(_ button: String) -> LinearGradient {
        if ["÷", "×", "-", "+", "="].contains(button) {
            return LinearGradient(
                colors: [Color.orange.opacity(0.55), Color.pink.opacity(0.35)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
        } else if ["C", "±", "%"].contains(button) {
            return LinearGradient(
                colors: [Color.cyan.opacity(0.45), Color.teal.opacity(0.25)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
        } else {
            return LinearGradient(
                colors: [Color.white.opacity(0.14), Color.white.opacity(0.04)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
        }
    }

    func textColor(_ button: String) -> Color {
        if ["÷", "×", "-", "+", "="].contains(button) {
            return .white
        } else if ["C", "±", "%"].contains(button) {
            return Color(red: 0.7, green: 0.95, blue: 1.0)
        }
        return .white.opacity(0.95)
    }

    func textShadowColor(_ button: String) -> Color {
        if ["÷", "×", "-", "+", "="].contains(button) {
            return Color.orange.opacity(0.4)
        } else if ["C", "±", "%"].contains(button) {
            return Color.cyan.opacity(0.4)
        }
        return .clear
    }

    // Calculator Logic
    func buttonTapped(_ button: String) {
        switch button {
        case "C":
            display = "0"
            previousNumber = 0
            operation = nil
            typingNewNumber = true
        case "±":
            if let value = Double(display) {
                display = formatResult(value * -1)
            }
        case "%":
            if let value = Double(display) {
                display = formatResult(value / 100)
            }
        case "÷", "×", "-", "+":
            previousNumber = Double(display) ?? 0
            operation = button
            typingNewNumber = true
        case "=":
            if let op = operation {
                let currentNumber = Double(display) ?? 0
                var result: Double = 0
                switch op {
                case "+": result = previousNumber + currentNumber
                case "-": result = previousNumber - currentNumber
                case "×": result = previousNumber * currentNumber
                case "÷": result = currentNumber == 0 ? 0 : previousNumber / currentNumber
                default: break
                }
                display = formatResult(result)
                operation = nil
                typingNewNumber = true
            }
        case ".":
            if typingNewNumber {
                display = "0."
                typingNewNumber = false
            } else if !display.contains(".") {
                display += "."
            }
        default:
            if typingNewNumber || display == "0" {
                display = button
                typingNewNumber = false
            } else {
                display += button
            }
        }
    }

    func formatResult(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(format: "%.0f", value)
        }
        return String(value)
    }

    func triggerHaptic() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.prepare()
        generator.impactOccurred()
    }

    func triggerHapticNotification() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.success)
    }
}