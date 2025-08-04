import SwiftUI
import Foundation

struct ElCortezEntryScreen: View {
    @StateObject private var loader: ElCortezWebLoader

    init(loader: ElCortezWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            ElCortezWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                ElCortezProgressIndicator(value: percent)
            case .failure(let err):
                ElCortezErrorIndicator(err: err) // err теперь String
            case .noConnection:
                ElCortezOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct ElCortezProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            ElCortezLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct ElCortezErrorIndicator: View {
    let err: String // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct ElCortezOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
