//
//  PlayerService.swift.swift
//  Football Players
//
//  Created by Jaxson Werner on 3/11/26.
//
import Foundation

class PlayerService {

    func fetchPlayers(completion: @escaping ([Player]) -> Void) {

        let url = URL(string: "https://api.balldontlie.io/nfl/v1/players")!

        var request = URLRequest(url: url)

        // Add your API key
        request.setValue("dd1a6cfb-49d5-4ff7-bcae-d73c88d2e56f", forHTTPHeaderField: "Authorization")

        URLSession.shared.dataTask(with: request) { data, response, error in

            guard let data = data else {
                print("No data returned")
                return
            }

            do {

                let decoded = try JSONDecoder().decode(PlayerResponse.self, from: data)

                let players = decoded.data.map {
                    Player(
                        id: String($0.id),
                        name: "\($0.first_name) \($0.last_name)",
                        team: $0.team?.full_name ?? "Unknown",
                        position: $0.position ?? "N/A",
                        allProTeam: "N/A",
                        stats2026: "Stats unavailable",
                        playerImage: "",
                        teamLogo: ""
                    )
                }

                DispatchQueue.main.async {
                    completion(players)
                }

            } catch {
                print("Decoding error:", error)
            }

        }.resume()
    }
}
