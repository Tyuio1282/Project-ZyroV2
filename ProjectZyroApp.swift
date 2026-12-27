import SwiftUI
import UniformTypeIdentifiers

@main
struct ProjectZyroApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var showingImporter = false
    @State private var selectedName = "No build selected"
    @State private var selectedSize = ""
    @State private var message = "Import a compatible file to view its details."

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.07, green: 0.17, blue: 0.32),
                                    Color(red: 0.025, green: 0.05, blue: 0.11)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            VStack(alignment: .leading, spacing: 22) {
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(LinearGradient(colors: [.cyan, .blue],
                                                 startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 42, height: 42)
                        Text("Z").font(.system(size: 23, weight: .black)).foregroundStyle(.black)
                    }
                    Text("PROJECT ZYRO")
                        .font(.system(size: 16, weight: .heavy, design: .rounded))
                        .tracking(1.5)
                    Spacer()
                    Text("IPHONE EDITION")
                        .font(.system(size: 9, weight: .bold))
                        .padding(8).background(.white.opacity(0.08), in: Capsule())
                }
                Spacer().frame(height: 8)
                Text("YOUR FORTNITE HUB")
                    .font(.system(size: 11, weight: .bold)).tracking(2).foregroundStyle(.cyan)
                Text("One game.\\nOne place.")
                    .font(.system(size: 35, weight: .black, design: .rounded))
                Text("A clean home for your Fortnite build files.")
                    .foregroundStyle(.white.opacity(0.65))
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("GAME LIBRARY").font(.system(size: 11, weight: .bold)).tracking(1.4)
                            .foregroundStyle(.white.opacity(0.65))
                        Spacer()
                        Text("ONE SLOT").font(.system(size: 10, weight: .bold))
                            .foregroundStyle(.cyan).padding(7)
                            .background(.cyan.opacity(0.12), in: Capsule())
                    }
                    HStack(spacing: 14) {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white.opacity(0.08))
                            .frame(width: 60, height: 60)
                            .overlay(Text("F").font(.system(size: 30, weight: .black)).foregroundStyle(.cyan))
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Fortnite").font(.system(size: 19, weight: .bold))
                            Text("Selected game").font(.system(size: 12)).foregroundStyle(.white.opacity(0.6))
                        }
                    }
                    VStack(alignment: .leading, spacing: 7) {
                        Text(selectedName).font(.system(size: 13, weight: .semibold))
                            .lineLimit(2)
                        Text(selectedSize.isEmpty ? message : selectedSize)
                            .font(.system(size: 11)).foregroundStyle(.white.opacity(0.6))
                        Button { showingImporter = true } label: {
                            Label("Import build file", systemImage: "plus")
                                .font(.system(size: 14, weight: .bold))
                                .frame(maxWidth: .infinity).padding(13)
                                .background(Color(red: 0.10, green: 0.22, blue: 0.36), in: RoundedRectangle(cornerRadius: 12))
                        }.padding(.top, 5)
                    }
                    .padding(14)
                    .background(Color.black.opacity(0.18), in: RoundedRectangle(cornerRadius: 15))
                    Button {
                        message = "Zyro cannot install or launch an imported IPA. iOS requires a separately installed, compatible, properly signed app."
                    } label: {
                        Text("Launch Fortnite")
                            .font(.system(size: 15, weight: .heavy))
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity).padding(15)
                            .background(LinearGradient(colors: [.cyan, .blue], startPoint: .leading, endPoint: .trailing),
                                        in: RoundedRectangle(cornerRadius: 13))
                    }
                    Text(message).font(.system(size: 11)).foregroundStyle(.cyan)
                }
                .padding(18)
                .background(Color.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 22))
                Spacer()
                Text("PROJECT ZYRO · FORTNITE ONLY")
                    .font(.system(size: 10, weight: .bold)).tracking(1)
                    .foregroundStyle(.white.opacity(0.35)).frame(maxWidth: .infinity)
            }
            .padding(22)
            .foregroundStyle(.white)
        }
        .fileImporter(isPresented: $showingImporter,
                      allowedContentTypes: [.item],
                      allowsMultipleSelection: false) { result in
            switch result {
            case .success(let urls):
                guard let url = urls.first else { return }
                selectedName = url.lastPathComponent
                if let values = try? url.resourceValues(forKeys: [.fileSizeKey]),
                   let size = values.fileSize {
                    selectedSize = String(format: "%.2f MB · Selected", Double(size) / 1_048_576)
                } else {
                    selectedSize = "File selected"
                }
                message = "File details loaded. It has not been installed."
            case .failure:
                message = "File selection was cancelled or unavailable."
            }
        }
    }
}
