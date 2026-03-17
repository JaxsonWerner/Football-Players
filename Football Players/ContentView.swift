//
//  ContentView.swift
//  Football Players
//
//  Created by Jaxson Werner on 3/11/26.
//

import SwiftUI

struct ContentView: View {

    @State private var players: [Player] = []

    var body: some View {

        NavigationView {

            List(players) { player in
                NavigationLink(destination: PlayerDetailView(player: player)) {

                    Text(player.name)

                }
            }
            .navigationTitle("NFL Players")

        }
        .onAppear {
            PlayerService().fetchPlayers { players in
                self.players = players
            }
        }
    }
}
#Preview {
    ContentView()
}
