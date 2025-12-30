//
//  ContentView.swift
//  SwiftUItest
//
//  Created by 領家裕介 on 2025/12/14.
//

import SwiftUI

@Observable
@MainActor
class ReposStore {
    private(set) var repos = [Repo]()
    
    func loadRepos() async {
        try! await Task.sleep(nanoseconds: 1_000_000_000)
        
        repos = [.mock1, .mock2, .mock3, .mock4, .mock5]
    }
}

struct RepoListView: View {
    @State private var store = ReposStore()
    
    var body: some View {
        NavigationStack {
            Group {
                if store.repos.isEmpty {
                    ProgressView("loading...")
                } else {
                    List(store.repos) { repo in
                        NavigationLink(value: repo) {
                            RepoRow(repo: repo)
                        }
                    }
                    .navigationTitle("Repositories")
                    .navigationDestination(for: Repo.self) { repo in
                        RepoDetailView(repo: repo)
                    }
                }
            }
            .task {
                await store.loadRepos()
            }
        }
    }
}

#Preview {
    RepoListView()
}
