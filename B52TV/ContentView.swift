import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 16) {
                Image(systemName: "tv")
                    .font(.system(size: 64))
                    .foregroundColor(.red)
                Text("B52 TV")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
            }
        }
    }
}
