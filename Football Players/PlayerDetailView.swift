//
//  PlayerDetailView.swift
//  Football Players
//
//  Created by Jaxson Werner on 3/11/26.
//

import SwiftUI

struct PlayerDetailView: View {

    let player: Player

    var body: some View {

        VStack(spacing: 20) {

            Image(player.playerImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 150)
            Image(player.teamLogo)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 80)
           

            Text(player.name)
                .font(.title)

            Text("Team: \(player.team)")

            Spacer()
        }
        .padding()
    }
}
