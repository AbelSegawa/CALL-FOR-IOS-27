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
                                .rotationEffect