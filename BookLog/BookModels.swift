//
//  Bookmodels.swift
//  BookLog
//
//
//
import Foundation


struct BookSearchResult: Decodable, Identifiable {
    let id: String
    let title: String
    let authorName: String?
    let firstPublishYear: Int?
    let coverId: Int?
    
    enum CodingKeys: String, CodingKey {
        case title
        case authorName = "author_name"
        case firstPublishYear = "first_publish_year"
        case coverId = "cover_i"
        case key
    }
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.title = try container.decodeIfPresent(String.self, forKey: .title) ?? "Без названия"
        let authorsArray = try container.decodeIfPresent([String].self, forKey: .authorName)
        self.authorName = authorsArray?.first
        self.firstPublishYear = try container.decodeIfPresent(Int.self, forKey: .firstPublishYear)
        self.coverId = try container.decodeIfPresent(Int.self, forKey: .coverId)
        let key = try container.decodeIfPresent(String.self, forKey: .key) ?? UUID().uuidString
        self.id = key
        
    }
}

struct BookSearchResponse: Decodable {
    let docs: [BookSearchResult]
}
