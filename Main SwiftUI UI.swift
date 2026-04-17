//
//  Main SwiftUI UI.swift
//  GradAssignment
//
//  Created by Zy Burris on 4/15/26.
//

import Foundation
import SwiftUI

struct ContentView: View {
    @StateObject private var classifier = ImageClassifier()
    @State private var selectedImage: UIImage?
    @State private var showPicker = false
    @State private var showAlert = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .purple], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                if let image = selectedImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 250)
                        .cornerRadius(20)
                        .shadow(radius: 10)
                }

                Text("Result: \(classifier.result)")
                    .font(.title2)
                    .foregroundColor(.white)

                Text("Confidence: \(classifier.confidence)")
                    .foregroundColor(.white)

                Button("Select Image") {
                    showPicker = true
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)

                Button("Classify Image") {
                    if let image = selectedImage {
                        classifier.classify(image: image)
                        showAlert = true
                    }
                }
                .padding()
                .background(Color.green)
                .cornerRadius(12)
            }
        }
        .sheet(isPresented: $showPicker) {
            ImagePicker(selectedImage: $selectedImage)
        }
        .alert("Notice", isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("AI predictions may be biased or inaccurate.")
        }
    }
}
