//
//  PlaceViewModel.swift
//  Places
//
//  Created by Monserrath Valenzuela on 18/08/25.
//

import Foundation

@Observable

@MainActor
class PlaceViewModel {
    
    var arrPlaces = [Place]()
    var isLoading = false
    var errorMessage = ""
    
    init(){
        
        Task {
            try await loadAPI()
        }
        /// TENGO QUE PASAR ESTO A UN JSON
        /*var place = Place(name: "Throne of Glass",
         title: "Chichen Itza",
         description: "After serving a year of hard labor in the salt mines of Endovier for her crimes, Celaena Sardothien, an infamous teenage assassin, is offered a chance at freedom. The Crown Prince of Adarlan, Dorian Havilliard, recruits her to compete in a deadly tournament to become the King’s Champion—essentially his personal assassin.\n\nIf Celaena can defeat twenty-three competitors—thieves, soldiers, and killers—she will win her freedom after four years of service. While training under the watchful eye of Captain Chaol Westfall, she begins to uncover not just the dangers of her rivals, but also dark forces stirring in the glass castle.\n\nAs mysterious deaths start picking off contestants one by one, Celaena realizes something ancient and terrifying is at work. To survive, she must rely on her wit, strength, and a past she keeps carefully guarded. Along the way, unexpected bonds form, and Celaena is forced to confront questions of loyalty, destiny, and the true cost of freedom.",
         autor: "Sarah J. Maas",
         imageName: ["TOG"],
         score: 4.2,
         nopinions: "330")
         arrPlaces.append(place)
         
         
         place = Place(name: "Red Queen",
         title: "Taj Mahal",
         description: """
         In a world divided by blood, common Reds are forced to serve the elite Silvers, who possess god-like abilities and rule with cruelty. Mare Barrow, a Red girl struggling to survive, discovers she has a power of her own—something that should be impossible. To conceal the truth, the royal court disguises her as a lost Silver princess, throwing her into a dangerous world of lies, betrayal, and political games.
         
         As rebellion rises among the Reds, Mare must navigate between loyalty, love, and a cause that could change everything.
         """,
         
         autor: "Victoria Aveyard",
         imageName: ["RQ"],
         score: 4.29,
         nopinions: "450")
         arrPlaces.append(place)
         
         place = Place(name: "The Cruel Prince",
         title: "Roman Colosseum",
         description: """
         Jude Duarte was seven years old when her parents were murdered and she was stolen away to live in the treacherous High Court of Faerie. Ten years later, she longs to belong among the fey, despite being mortal in a world where humans are despised. To earn her place, Jude must defy the cruel Prince Cardan, the youngest and most wicked son of the High King.
         
         But as the court becomes caught in schemes of betrayal and bloodshed, Jude discovers her own talent for deception and power—a skill that might be the key to survival, or to her downfall.
         """,
         autor: "Holly Black",
         imageName: ["TCP"],
         score: 4.43,
         nopinions: "126")
         arrPlaces.append(place)
         }*/
        
        func load<T: Decodable>(_ filename : String) -> T {
            let data: Data
            
            guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
            else {
                fatalError("Coldn't find \(filename) in main bundle.")
            }
            
            do {
                data = try Data(contentsOf: file)
            } catch {
                fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
            }
            
            do {
                let decoder = JSONDecoder()
                return try decoder.decode(T.self, from: data)
            } catch {
                fatalError("Couldn't parse \(filename) as \(T.self ):\n\(error)")
            }
        }
        
        func loadAPI() async throws {
            //1. URL
            guard let url = URL(string: "http://10.14.255.55:3000/places")
            else {
                print("Invalid URL")
                return
            }
            //2.URLRequest
            let urlRequest = URLRequest(url: url)
            
            //3. URL Call
            let (data, response) = try await URLSession.shared.data(for: urlRequest)
            guard (response as? HTTPURLResponse)?.statusCode == 200 else{
                print("error")
                return
            }
            //4. Decode
            let results = try JSONDecoder().decode([Place].self, from: data)
            print(results)
            
            //5. Update Place Array
            self.arrPlaces = results
        }
        
        
    }
}
