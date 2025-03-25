//
//  User.swift
//  GHFollowers
//
//  Created by Ricardo David Taipe Hidalgo on 17/3/25.
//

import Foundation

struct User : Codable{
    let login: String
    let avatarUrl: String
    var name: String?
    var location: String?
    var bio: String?
    let publicRepos: Int
    let publicGists: Int
    let htmlUrl: String
    let following: Int
    let followers: Int
    let createdAt: String
}
