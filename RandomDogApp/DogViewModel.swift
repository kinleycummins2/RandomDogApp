//
//  DogViewModel.swift
//  RandomDogApp
//
//  Created by CUMMINS, KINLEY on 4/22/26.
//
import SwiftUI
import Combine
import Foundation
class DogViewModel: ObservableObject {
    @Published var imageUrl: String = ""
    @Published var status: String = ""

    func fetchDogImage() {
        guard let url = URL(string: "https://dog.ceo/api/breeds/image/random") else {
            print("Invalid URL")
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Request failed: \(error.localizedDescription)")
                return
            }

            guard let data = data else {
                print("No data returned")
                return
            }

            do {
                let dog = try JSONDecoder().decode(DogModel.self, from: data)

                DispatchQueue.main.async {
                    self.imageUrl = dog.message
                    self.status = dog.status
                }
            } catch {
                print("Decoding failed: \(error)")
            }
        }.resume()
    }
}
