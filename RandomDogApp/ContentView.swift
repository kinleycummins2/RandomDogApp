//
//  ContentView.swift
//  RandomDogApp
//
//  Created by CUMMINS, KINLEY on 4/22/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = DogViewModel()
    var body: some View {
        VStack(spacing: 20) {

            Text("Random Dog")
                .font(.largeTitle)
                .bold()

            if let url = URL(string: viewModel.imageUrl), !viewModel.imageUrl.isEmpty {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 300)
            } else {
                ProgressView()
                    .frame(height: 300)
            }

            Text("Status: \(viewModel.status)")
                .foregroundColor(.secondary)

            Button("Get New Dog") {
                viewModel.fetchDogImage()
            }
            .buttonStyle(.borderedProminent)

        }
        .padding()
        .onAppear {
            viewModel.fetchDogImage()
        }
    }
}

#Preview {
    ContentView()
}
