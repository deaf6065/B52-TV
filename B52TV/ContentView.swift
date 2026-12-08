import SwiftUI

struct Channel: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let icon: String
}

struct ContentView: View {
    private let channels = [
        Channel(name: "B52 News", category: "أخبار", icon: "newspaper"),
        Channel(name: "B52 Sports", category: "رياضة", icon: "sportscourt"),
        Channel(name: "B52 Movies", category: "أفلام", icon: "film"),
        Channel(name: "B52 Kids", category: "أطفال", icon: "face.smiling"),
        Channel(name: "B52 Music", category: "موسيقى", icon: "music.note"),
        Channel(name: "B52 Docs", category: "وثائقي", icon: "globe")
    ]

    private let red = Color(red: 0.9, green: 0.1, blue: 0.15)

    var body: some View {
        ZStack {
            Color(red: 0.05, green: 0.05, blue: 0.07).ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    featured
                    Text("القنوات")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                        ForEach(channels) { channel in
                            card(channel)
                        }
                    }
                }
                .padding()
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            Image(systemName: "tv.fill")
                .font(.title)
                .foregroundColor(red)
            Text("B52 TV")
                .font(.title.bold())
                .foregroundColor(.white)
            Spacer()
            Image(systemName: "magnifyingglass")
                .font(.title3)
                .foregroundColor(.gray)
        }
    }

    private var featured: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 20)
                .fill(LinearGradient(colors: [red, Color(red: 0.4, green: 0.02, blue: 0.08)],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(height: 180)
            VStack(alignment: .leading, spacing: 6) {
                Text("مباشر الآن")
                    .font(.caption.bold())
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.black.opacity(0.4))
                    .clipShape(Capsule())
                Text("B52 TV")
                    .font(.largeTitle.bold())
                Image(systemName: "play.circle.fill")
                    .font(.largeTitle)
            }
            .foregroundColor(.white)
            .padding()
        }
    }

    private func card(_ channel: Channel) -> some View {
        VStack(spacing: 10) {
            Image(systemName: channel.icon)
                .font(.system(size: 30))
                .foregroundColor(red)
            Text(channel.name)
                .font(.subheadline.bold())
                .foregroundColor(.white)
            Text(channel.category)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color.white.opacity(0.07))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
