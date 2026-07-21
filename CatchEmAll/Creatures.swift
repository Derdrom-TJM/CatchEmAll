//
//  Creatures.swift
//  CatchEmAll
//
//  Created by Todd McFarlin on 7/20/26.
//

import Foundation

@Observable
class Creatures{
    private struct Returned:Codable{
        var count: Int
        var next: String
        var results: [Result]
    }
    struct Result: Codable, Hashable{
        var name: String
        var url: String
    }
    
    var urlString = "https://pokeapi.co/api/v2/pokemon"
    var count = 0
    var creaturesArray: [Result] = []
    
    func getData() async{
        print("🕸️ We are accessing the url \(urlString)")
        
        //Create URL
        guard let url = URL(string: urlString) else{
            print("ERROR: Could not create a URL from \(urlString)")
            return
        }
        
        do{
            let (data, _) = try await URLSession.shared.data(from: url)
            //Decode JSON data here
            
            guard let returned = try? JSONDecoder().decode(Returned.self, from: data) else{
                print("ERROR: JSON could not decode JSON Data")
                return

            }
            print("JSON returned! count: \(returned.count), next: \(returned.next)")
            
            self.count = returned.count
            self.urlString = returned.next
            self.creaturesArray = returned.results
            
        }catch {
            print("ERROR: Could not get data from \(urlString)")

        }
        
    }
    
}
