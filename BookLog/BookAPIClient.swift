//
//  BookAPIClient.swift
//  BookLog
//

import Foundation

final class BookAPIClient {
    static let shared = BookAPIClient()

    private init() {}

func searchBooks(query: String) async throws -> [BookSearchResult] {
    let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else {return [] }
    
    var components = URLComponents(string: "https://openlibrary.org/search.json")!
    components.queryItems = [
        URLQueryItem(name: "q", value: trimmed),
        URLQueryItem(name: "limit", value: "20")
    ]
    guard let url = components.url else {
        throw URLError(.badURL)
    }
    let (data, response) = try await URLSession.shared.data(from: url)
    if let httpResponse = response as? HTTPURLResponse, !(200...299).contains(httpResponse.statusCode) {
        throw URLError(.badServerResponse)
    }
    let decoder = JSONDecoder()
    let searchResponse = try decoder.decode(BookSearchResponse.self, from: data)
    return searchResponse.docs
    }
}

