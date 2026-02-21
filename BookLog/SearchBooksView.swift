//
//  SearchBooksView.swift
//  BookLog

import SwiftUI

struct SearchBooksView: View {
    @State private var searchText: String = ""
    @State private var isLoading: Bool = false
    @State private var errorMessage: String?
    @State private var results: [BookSearchResult] = []
    
    var body: some View {
        NavigationStack {
            VStack {
                // Поле поиска
                TextField("Название книги или автора", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
                // Кнопка поиска
                Button("🔍 Искать") {
                    Task { await performSearch() }
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
                
                // Индикатор загрузки
                if isLoading {
                    ProgressView("Ищем книги...")
                        .padding()
                }
                
                // Ошибка
                if let errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding()
                }
                
                // Список результатов
                List(results) { book in
                    NavigationLink {
                        BookDetailView(book: book)
                    } label: {
                        HStack(spacing: 12) {
                            BookCoverView(coverId: book.coverId)
                                .frame(width: 60, height: 90)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(book.title)
                                    .font(.headline)
                                    .lineLimit(2)
                                if let author = book.authorName {
                                    Text(author)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                if let year = book.firstPublishYear {
                                    Text("📅 \(year)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("Поиск книг")
        }
    }
    
    private func performSearch() async {
        guard !searchText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        isLoading = true
        errorMessage = nil
        results = []
        
        do {
            results = try await BookAPIClient.shared.searchBooks(query: searchText)
        } catch {
            errorMessage = "Не удалось найти книги: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
