import SwiftUI

struct MovieCardView: View {
    @StateObject private var viewModel: MovieCardViewModel

    init(movie: Movie) {
        _viewModel = StateObject(wrappedValue: MovieCardViewModel(movie: movie))
    }

    init() {
        _viewModel = StateObject(wrappedValue: MovieCardViewModel(movie: .preview))
    }

    var body: some View {
        AsyncImage(url: viewModel.posterURL) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: 120, height: 180)

            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 120, height: 180)
                    .clipped()
                    .cornerRadius(8)

            case .failure:
                ZStack {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 120, height: 180)
                        .cornerRadius(8)

                    Text(viewModel.title)
                        .font(.caption)
                        .multilineTextAlignment(.center)
                        .padding(6)
                }

            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    MovieCardView()
        .padding()
        .background(Color.black)
}
