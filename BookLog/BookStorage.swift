//
//  BookStorage.swift
//  BookLog

import Foundation
import SwiftUI

enum ReadingStatus: String, CaseIterable, Codable {
    case reading = "reading"
    case completed = "completed"
    case wishlist = "wishlist"
    
    static var allCases: [ReadingStatus] = [.reading, .completed, .wishlist]
    
    var displayName: String {
        switch self {
        case .reading: return "📖 Читаю сейчас"
        case .completed: return "✅ Прочитал"
        case .wishlist: return "📚 Хочу прочитать"
        }
    }
    
    var systemImage: String {
        switch self {
        case .reading: return "book"
        case .completed: return "checkmark.circle"
        case .wishlist: return "bookmark"
        }
    }
}

struct Book: Codable, Identifiable {
    let id: UUID
    let title: String
    let authorName: String?
    let coverId: Int?
    let searchId: String
    let status: ReadingStatus

    init(
        id: UUID = UUID(),
        title: String,
        authorName: String?,
        coverId: Int?,
        searchId: String,
        status: ReadingStatus
    ) {
        self.id = id
        self.title = title
        self.authorName = authorName
        self.coverId = coverId
        self.searchId = searchId
        self.status = status
    }
}

@MainActor
class BookStorage: ObservableObject {
    @Published var booksByStatus: [ReadingStatus: [Book]] = [:]
    
    
    init() {
        loadBooks()
    }
    
    func addOrUpdateBook(_ book: BookSearchResult, status: ReadingStatus) {
        let newBook = Book(
            title: book.title,
            authorName: book.authorName,
            coverId: book.coverId,
            searchId: book.id,
            status: status
        )

        // Сначала удаляем книгу из всех разделов, чтобы не было дублей.
        for key in ReadingStatus.allCases {
            booksByStatus[key]?.removeAll { $0.searchId == book.id }
        }

        booksByStatus[status, default: []].append(newBook)
        
        saveBooks()
    }

    func removeBook(_ book: Book) {
        for key in ReadingStatus.allCases {
            booksByStatus[key]?.removeAll { $0.id == book.id }
        }
        saveBooks()
    }

    func moveBook(_ book: Book, to newStatus: ReadingStatus) {
        guard book.status != newStatus else { return }

        removeBook(book)

        let movedBook = Book(
            id: book.id,
            title: book.title,
            authorName: book.authorName,
            coverId: book.coverId,
            searchId: book.searchId,
            status: newStatus
        )
        booksByStatus[newStatus, default: []].append(movedBook)
        saveBooks()
    }

    
    func books(for status: ReadingStatus) -> [Book] {
        return booksByStatus[status] ?? []
    }
    
    private func saveBooks() {
        if let data = try? JSONEncoder().encode(booksByStatus) {
            UserDefaults.standard.set(data, forKey: "savedBooks")
        }
    }
    
    private func loadBooks() {
        if let data = UserDefaults.standard.data(forKey: "savedBooks"),
           let decoded = try? JSONDecoder().decode([ReadingStatus: [Book]].self, from: data) {
            booksByStatus = decoded
        }
    }
}
