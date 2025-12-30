//
//  Repo.swift
//  SwiftUItest
//
//  Created by 領家裕介 on 2025/12/14.
//

import Foundation

struct Repo: Identifiable, Hashable {
    var id: Int
    var name: String
    var owner: User
    var description: String?
    var stargazersCount: Int
}
