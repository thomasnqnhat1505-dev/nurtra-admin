//
//  EmailAuthView.swift
//  Nurtra V2
//
//  Created by Giang Michael Dao on 10/28/25.
//

import SwiftUI

struct EmailAuthView: View {
    @EnvironmentObject var authManager: AuthenticationManager
    @Environment(\.dismiss) var dismiss
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var name = ""
    @State private var isLoading = false
    @State private var isSignUpMode = false
    @State private var showForgotPassword = false
    
    var isPasswordValid: Bool {
        password.count >= 6
    }
    
    var doPasswordsMatch: Bool {
        password == confirmPassword
    }
    
    var isFormValid: Bool {
        if isSignUpMode {
            return !name.isEmpty && !email.isEmpty && isPasswordValid && doPasswordsMatch
        } else {
            return !email.isEmpty && !password.isEmpty
        }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        Image(systemName: isSignUpMode ? "person.badge.plus" : "person.circle")
                            .font(.system(size: 60))
                            .foregroundColor(.blue)
                        Text(isSignUpMode ? "Create Account" : "Sign In")
                            .font(.title)
                            .fontWeight(.bold)
                        Text(isSignUpMode ? "Sign up with your email" : "Sign in with your email")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 40)
                    .padding(.bottom, 20)
                    
                    // Mode Toggle
                    Picker("Mode", selection: $isSignUpMode) {
                        Text("Sign In").tag(false)
                        Text("Sign Up").tag(true)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    
                    // Form Fields
                    VStack(spacing: 16) {
                        if isSignUpMode {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Name")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                TextField("Enter your name", text: $name)
                                    .textFieldStyle(.plain)
                                    .textContentType(.name)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(8)
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Email")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            TextField("Enter your email", text: $email)
                                .textFieldStyle(.plain)
                                .textContentType(.emailAddress)
                                .autocapitalization(.none)
                                .keyboardType(.emailAddress)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Password")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            SecureField(
                                isSignUpMode ? "Create a password (min 6 characters)" : "Enter your password",
                                text: $password
                            )
                            .textFieldStyle(.plain)
                            .textContentType(isSignUpMode ? .newPassword : .password)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                            
                            if isSignUpMode && !password.isEmpty && !isPasswordValid {
                                Text("Password must be at least 6 characters")
                                    .font(.caption)
                                    .foregroundColor(.red)
                            }
                        }
                        
                        if isSignUpMode {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Confirm Password")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                SecureField("Confirm your password", text: $confirmPassword)
                                    .textFieldStyle(.plain)
                                    .textContentType(.newPassword)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .cornerRadius(8)
                                
                                if !confirmPassword.isEmpty && !doPasswordsMatch {
                                    Text("Passwords do not match")
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }
                        }
                        
                        if !isSignUpMode {
                            HStack {
                                Spacer()
                                Button("Forgot Password?") {
                                    showForgotPassword = true
                                }
                                .font(.subheadline)
                                .foregroundColor(.blue)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    // Error Message
                    if let errorMessage = authManager.errorMessage {
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding(.horizontal)
                    }
                    
                    // Action Button
                    Button(action: {
                        Task {
                            isLoading = true
                            do {
                                if isSignUpMode {
                                    try await authManager.signUp(email: email, password: password, name: name)
                                } else {
                                    try await authManager.signIn(email: email, password: password)
                                }
                                dismiss()
                            } catch {
                                print("Authentication error: \(error)")
                            }
                            isLoading = false
                        }
                    }) {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                        } else {
                            Text(isSignUpMode ? "Sign Up" : "Sign In")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                        }
                    }
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    .disabled(!isFormValid || isLoading)
                    .opacity((!isFormValid || isLoading) ? 0.6 : 1.0)
                    .padding(.horizontal)
                    
                    if isSignUpMode {
                        // Terms and Privacy
                        Text("By signing up, you agree to our Terms of Service and Privacy Policy")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                }
                .padding(.bottom, 40)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showForgotPassword) {
                ForgotPasswordView()
            }
        }
    }
}

#Preview {
    EmailAuthView()
        .environmentObject(AuthenticationManager())
}

