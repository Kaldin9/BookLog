//
//  MyBooksView.swift
//  BookLog

import SwiftUI

struct MyBooksView: View {
    @ObservedObject var storage: BookStorage
    @State private var bookPendingDeletion: Book?
    
    var body: some View {
        NavigationStack {
            TabView {
                ForEach(ReadingStatus.allCases, id: \.self) { status in
                    statusSection(for: status)
                        .tabItem {
                            Image(systemName: status.systemImage)
                            Text(status.displayName)
                        }
                }
            }
            .navigationTitle("Мои книги")
        }
    }
    
    @ViewBuilder
    private func statusSection(for status: ReadingStatus) -> some View {
        let books = storage.books(for: status)
        
        if books.isEmpty {
            VStack(spacing: 16) {
                Image(systemName: status.systemImage)
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                Text("Здесь пока пусто")
                    .foregroundColor(.secondary)
                Text("Добавьте книги из поиска")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            VStack(spacing: 8) {
                Text("Подсказка: смахните книгу влево для переноса, вправо для удаления")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.horizontal)

                List(books) { book in
                    HStack(spacing: 12) {
                        BookCoverView(coverId: book.coverId)
                            .frame(width: 60, height: 90)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(color: .black.opacity(0.1), radius: 10)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(book.title)
                                .font(.headline)
                                .lineLimit(2)
                            if let author = book.authorName {
                                Text(author)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        Button(role: .destructive) {
                            bookPendingDeletion = book
                        } label: {
                            Label("Удалить", systemImage: "trash")
                        }
                    }
                    .swipeActions(edge: .leading, allowsFullSwipe: false) {
                        ForEach(ReadingStatus.allCases.filter { $0 != status }, id: \.self) { targetStatus in
                            Button {
                                storage.moveBook(book, to: targetStatus)
                            } label: {
                                Label(targetStatus.displayName, systemImage: targetStatus.systemImage)
                            }
                            .tint(color(for: targetStatus))
                        }
                    }
                }
                .confirmationDialog(
                    "Удалить книгу?",
                    isPresented: isDeleteDialogPresented,
                    titleVisibility: .visible
                ) {
                    Button("Удалить", role: .destructive) {
                        if let bookPendingDeletion {
                            storage.removeBook(bookPendingDeletion)
                            self.bookPendingDeletion = nil
                        }
                    }
                    Button("Отмена", role: .cancel) {
                        bookPendingDeletion = nil
                    }
                } message: {
                    if let bookPendingDeletion {
                        Text("Книга \"\(bookPendingDeletion.title)\" будет удалена из вашей библиотеки.")
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
    }

    private var isDeleteDialogPresented: Binding<Bool> {
        Binding(
            get: { bookPendingDeletion != nil },
            set: { isPresented in
                if !isPresented {
                    bookPendingDeletion = nil
                }
            }
        )
    }

    private func color(for status: ReadingStatus) -> Color {
        switch status {
        case .reading:
            return .blue
        case .completed:
            return .green
        case .wishlist:
            return .orange
        }
    }
}
