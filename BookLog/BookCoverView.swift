//
//  BookCoverView.swift
//  BookLog
//

import SwiftUI

struct BookCoverView: View {
    let coverId: Int?

    private var coverURL: URL? {
        guard let coverId else { return nil }
        // Пример URL: https://covers.openlibrary.org/b/id/coverId-M.jpg
        return URL(string: "https://covers.openlibrary.org/b/id/\(coverId)-M.jpg")
    }

    var body: some View {
        ZStack {
            if let url = coverURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        // Плейсхолдер пока загружается
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        // Если картинка не загрузилась
                        placeholder
                    @unknown default:
                        placeholder
                    }
                }
            } else {
                placeholder
            }
        }
        .background(Color.gray.opacity(0.1))
        .clipped()
    }

    private var placeholder: some View {
        ZStack {
            Color.gray.opacity(0.2)
            Image(systemName: "book")
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    HStack {
        BookCoverView(coverId: 8231991) // пример id
        BookCoverView(coverId: nil)
    }
    .frame(width: 120, height: 180)
    .padding()
}


