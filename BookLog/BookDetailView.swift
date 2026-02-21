//
//  BookDetailView.swift
//  BookLog


import SwiftUI

struct BookDetailView: View {
    let book: BookSearchResult
    @EnvironmentObject private var storage: BookStorage
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                BookCoverView(coverId: book.coverId)
                    .frame(height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(book.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    if let author = book.authorName {
                        Text ("Автор: \(author)")
                            .font(.headline)
                    }
                    
                    if let year = book.firstPublishYear {
                        Text("Год: \(year)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal)
                
                // Кнопки статусов — РАБОЧИЕ
                VStack(spacing: 12) {
                    Button {
                        storage.addOrUpdateBook(book, status: .reading)
                        dismiss()
                    } label: {
                        HStack {
                            Image(systemName: "book")
                            Text("📖 Читаю сейчас")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    
                    Button {
                        storage.addOrUpdateBook(book, status: .completed)
                        dismiss()
                    } label: {
                        HStack {
                            Image(systemName: "checkmark.circle")
                            Text("✅ Прочитал")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green.opacity(0.1))
                        .foregroundColor(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    
                    Button {
                        storage.addOrUpdateBook(book, status: .wishlist)
                        dismiss()
                    } label: {
                        HStack {
                            Image(systemName: "bookmark")
                            Text("📚 Хочу прочитать")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange.opacity(0.1))
                        .foregroundColor(.orange)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding(.horizontal)

                    
                }
                .padding()
            }
                .navigationTitle("Добавить строку")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    
