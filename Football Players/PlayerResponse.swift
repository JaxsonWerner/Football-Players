//
//  PlayerResponse.swift
//  Football Players
//
//  Created by Jaxson Werner on 3/16/26.
//

import Foundation

struct PlayerResponse: Decodable {
    let data: [APIPlayer]
}

struct APIPlayer: Decodable {

    let id: Int
    let first_name: String
    let last_name: String
    let position: String?
    let team: APITeam?
}

struct APITeam: Decodable {
    let full_name: String
}
