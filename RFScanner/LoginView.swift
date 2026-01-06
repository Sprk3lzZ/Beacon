//
//  LoginView.swift
//  RFScanner
//
//  Created by Yanis Zeghiche on 05/12/2025.
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLoggedIn = false
    @State private var isLoading = false
    @State private var showPassword = false

    let accentCyan = Color(red: 0.0, green: 0.85, blue: 0.9)

    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                Color(red: 0.04, green: 0.05, blue: 0.10)
                .ignoresSafeArea()

                // Glow effect
                Circle()
                    .fill(accentCyan.opacity(0.2))
                    .frame(width: 300, height: 300)
                    .blur(radius: 100)
                    .offset(y: -200)
                
                // Content
                VStack(spacing: 24) {
                    Spacer()

                    // Logo
                    ZStack {
                        Circle()
                            .fill(Color(red: 0.06, green: 0.08, blue: 0.14))
                            .frame(width: 90, height: 90)
                            .overlay(
                                Circle()
                                    .stroke(accentCyan.opacity(0.6), lineWidth: 2)
                            )
                            .shadow(color: accentCyan.opacity(0.3), radius: 20)
                        
                        Image(systemName: "location.north.fill")
                            .font(.system(size: 36))
                            .foregroundColor(accentCyan)
                    }
                    
                    // Title
                    VStack(spacing: 6) {
                        HStack(spacing: 0) {
                            Text("Beacon")
                        .foregroundColor(.white)
                            Text("SF")
                                .foregroundColor(accentCyan)
                        }
                        .font(.system(size: 32, weight: .bold, design: .rounded))

                        Text("Stay safe, stay connected")
                            .font(.system(size: 14, design: .rounded))
                            .foregroundColor(.white.opacity(0.5))
                    }
                    
                    Spacer()
                        .frame(height: 20)
                    
                    // Form
                    VStack(alignment: .leading, spacing: 18) {
                        // Email
                    VStack(alignment: .leading, spacing: 8) {
                            Text("EMAIL")
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))

                        HStack {
                            Image(systemName: "envelope.fill")
                                    .foregroundColor(accentCyan.opacity(0.6))
                                TextField("", text: $email, prompt: Text("Enter your email").foregroundColor(.white.opacity(0.5)))
                                .foregroundColor(.white)
                                    .autocorrectionDisabled()
                                .textInputAutocapitalization(.never)
                        }
                        .padding()
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(12)
                        .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(email.isEmpty ? Color.white.opacity(0.1) : accentCyan.opacity(0.4), lineWidth: 1)
                        )
                    }

                        // Password
                    VStack(alignment: .leading, spacing: 8) {
                            Text("PASSWORD")
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .foregroundColor(.white.opacity(0.5))

                        HStack {
                            Image(systemName: "lock.fill")
                                    .foregroundColor(accentCyan.opacity(0.6))
                                
                                if showPassword {
                                    TextField("", text: $password, prompt: Text("Enter your password").foregroundColor(.white.opacity(0.5)))
                                        .foregroundColor(.white)
                                        .autocorrectionDisabled()
                                        .textInputAutocapitalization(.never)
                                } else {
                                    SecureField("", text: $password, prompt: Text("Enter your password").foregroundColor(.white.opacity(0.5)))
                                .foregroundColor(.white)
                                        .autocorrectionDisabled()
                                .textInputAutocapitalization(.never)
                                }
                                
                                Button(action: { showPassword.toggle() }) {
                                    Image(systemName: showPassword ? "eye.slash" : "eye")
                                        .foregroundColor(.white.opacity(0.4))
                                }
                        }
                        .padding()
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(12)
                        .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(password.isEmpty ? Color.white.opacity(0.1) : accentCyan.opacity(0.4), lineWidth: 1)
                        )
                    }
                        
                        // Forgot
                        HStack {
                            Spacer()
                            Button("Forgot password?") {}
                                .font(.system(size: 13, weight: .medium, design: .rounded))
                                .foregroundColor(accentCyan)
                        }
                    }
                    
                    // Sign In Button
                    Button(action: {
                        guard !email.isEmpty && !password.isEmpty else { return }
                        isLoading = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                            isLoading = false
                            isLoggedIn = true
                        }
                    }) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(
                                LinearGradient(
                                        colors: [accentCyan, accentCyan.opacity(0.7)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                                .frame(height: 50)
                                .shadow(color: accentCyan.opacity(0.4), radius: 10, y: 5)
                            
                            if isLoading {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                HStack {
                                    Text("Sign In")
                                        .font(.system(size: 16, weight: .bold, design: .rounded))
                                    Image(systemName: "arrow.right")
                    }
                                .foregroundColor(.white)
                            }
                        }
                    }
                    .opacity(email.isEmpty || password.isEmpty ? 0.5 : 1)
                    .disabled(email.isEmpty || password.isEmpty || isLoading)
                    
                    // Divider
                    HStack {
                        Rectangle().fill(Color.white.opacity(0.1)).frame(height: 1)
                        Text("or").foregroundColor(.white.opacity(0.4)).font(.system(size: 12))
                        Rectangle().fill(Color.white.opacity(0.1)).frame(height: 1)
                    }
                    .padding(.vertical, 8)
                    
                    // Social Buttons
                    HStack(spacing: 12) {
                        SocialButton(icon: "apple.logo", text: "Apple")
                        SocialButton(icon: "g.circle.fill", text: "Google")
                    }

                    Spacer()
                    
                    // Sign Up
                    HStack(spacing: 4) {
                        Text("Don't have an account?")
                            .foregroundColor(.white.opacity(0.5))
                        Button("Sign Up") {}
                            .foregroundColor(accentCyan)
                            .fontWeight(.bold)
                    }
                    .font(.system(size: 13, design: .rounded))
                    .padding(.bottom, 20)
                }
                .padding(.horizontal, 32)
            }
            .navigationDestination(isPresented: $isLoggedIn) {
                DashboardView()
            }
        }
    }
}

struct SocialButton: View {
    let icon: String
    let text: String
    
    var body: some View {
        Button(action: {}) {
            HStack {
                Image(systemName: icon)
                Text(text)
                    .fontWeight(.semibold)
            }
            .font(.system(size: 14, design: .rounded))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.white.opacity(0.08))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}

#Preview {
    LoginView()
}
