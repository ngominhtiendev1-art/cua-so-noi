import SwiftUI

struct ExitLagDashboard: View {
    @State private var selectedGame = "Last Island of Survival"
    @State private var selectedRegion = "Asia"
    @State private var webLatency: Int?
    @State private var isChecking = false
    @State private var connectionMessage = "VPN chưa được cấu hình"

    private let games = ["Last Island of Survival", "PUBG Mobile", "Free Fire MAX"]
    private let regions = ["Asia", "Singapore", "Japan", "North America"]

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.035, green: 0.025, blue: 0.10), Color(red: 0.10, green: 0.035, blue: 0.20), .black], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    statusCard
                    gamePicker
                    regionPicker
                    latencyCard
                    connectButton
                    footer
                }
                .padding(20)
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("EXIT").foregroundStyle(.white) + Text(" LAG").foregroundStyle(Color(red: 0.70, green: 0.35, blue: 1.0))
                Text("GAMING NETWORK").font(.system(size: 10, weight: .bold, design: .rounded)).tracking(3).foregroundStyle(.white.opacity(0.5))
            }
            .font(.system(size: 30, weight: .black, design: .rounded))
            Spacer()
            Image(systemName: "shield.lefthalf.filled").font(.system(size: 25, weight: .bold)).foregroundStyle(.purple)
                .padding(13).background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 16))
        }
        .padding(.top, 14)
    }

    private var statusCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Circle().fill(Color.orange).frame(width: 9, height: 9)
                Text("NETWORK STATUS").font(.system(size: 11, weight: .bold)).tracking(1.5).foregroundStyle(.white.opacity(0.65))
                Spacer()
                Text("NOT CONNECTED").font(.system(size: 9, weight: .heavy)).foregroundStyle(.orange)
                    .padding(.horizontal, 9).padding(.vertical, 6).background(.orange.opacity(0.13), in: Capsule())
            }
            Text(connectionMessage).font(.system(size: 21, weight: .bold))
            Text("Ứng dụng hiện chưa có máy chủ VPN trung chuyển.").font(.system(size: 13)).foregroundStyle(.white.opacity(0.55))
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.065), in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(.white.opacity(0.09), lineWidth: 1))
    }

    private var gamePicker: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("CHỌN GAME", icon: "gamecontroller.fill")
            Menu {
                ForEach(games, id: \.self) { game in
                    Button(game) { selectedGame = game }
                }
            } label: {
                pickerRow(title: selectedGame, subtitle: "Game đang chọn", icon: "gamecontroller.fill")
            }
        }
    }

    private var regionPicker: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionTitle("KHU VỰC MÁY CHỦ", icon: "globe.asia.australia.fill")
            Menu {
                ForEach(regions, id: \.self) { region in
                    Button(region) { selectedRegion = region }
                }
            } label: {
                pickerRow(title: selectedRegion, subtitle: "Khu vực dự kiến", icon: "location.fill")
            }
        }
    }

    private var latencyCard: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                Text("ĐỘ TRỄ WEB THAM CHIẾU").font(.system(size: 10, weight: .bold)).tracking(1).foregroundStyle(.white.opacity(0.55))
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text(webLatency.map(String.init) ?? "—").font(.system(size: 38, weight: .black, design: .rounded)).monospacedDigit()
                    Text("ms").font(.system(size: 14, weight: .bold)).foregroundStyle(.white.opacity(0.6))
                }
                Text("Đo tới Cloudflare, không phải ping game").font(.system(size: 10)).foregroundStyle(.white.opacity(0.45))
            }
            Spacer()
            Button(action: { Task { await checkLatency() } }) {
                Image(systemName: isChecking ? "hourglass" : "arrow.clockwise")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(Color.purple.opacity(0.65), in: Circle())
            }
            .disabled(isChecking)
            .accessibilityLabel("Kiểm tra độ trễ web")
        }
        .padding(18)
        .background(.white.opacity(0.065), in: RoundedRectangle(cornerRadius: 20))
    }

    private var connectButton: some View {
        Button {
            connectionMessage = "Chưa có VPN server"
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "bolt.fill")
                Text("KẾT NỐI TỐI ƯU GAME")
            }
            .font(.system(size: 14, weight: .black, design: .rounded))
            .tracking(1)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(LinearGradient(colors: [.purple, Color(red: 0.42, green: 0.18, blue: 0.85)], startPoint: .leading, endPoint: .trailing), in: RoundedRectangle(cornerRadius: 17))
        }
    }

    private var footer: some View {
        Text("BẢN GIAO DIỆN THỬ NGHIỆM • Chưa định tuyến lưu lượng game. Muốn có VPN thật cần máy chủ, cấu hình Network Extension và quyền ký ứng dụng của Apple.")
            .font(.system(size: 10)).foregroundStyle(.white.opacity(0.4)).multilineTextAlignment(.center)
            .frame(maxWidth: .infinity).padding(.top, 2)
    }

    private func sectionTitle(_ title: String, icon: String) -> some View {
        Label(title, systemImage: icon)
            .font(.system(size: 11, weight: .bold)).tracking(1.2)
            .foregroundStyle(.white.opacity(0.7))
    }

    private func pickerRow(title: String, subtitle: String, icon: String) -> some View {
        HStack(spacing: 13) {
            Image(systemName: icon).font(.system(size: 17, weight: .bold)).foregroundStyle(.purple)
                .frame(width: 42, height: 42).background(.purple.opacity(0.16), in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.system(size: 15, weight: .bold)).foregroundStyle(.white)
                Text(subtitle).font(.system(size: 10)).foregroundStyle(.white.opacity(0.45))
            }
            Spacer()
            Image(systemName: "chevron.down").font(.system(size: 12, weight: .bold)).foregroundStyle(.white.opacity(0.5))
        }
        .padding(13)
        .background(.white.opacity(0.065), in: RoundedRectangle(cornerRadius: 17))
    }

    @MainActor
    private func checkLatency() async {
        isChecking = true
        defer { isChecking = false }
        guard let url = URL(string: "https://www.cloudflare.com/cdn-cgi/trace") else { return }
        var request = URLRequest(url: url)
        request.timeoutInterval = 8
        request.cachePolicy = .reloadIgnoringLocalCacheData
        let start = Date()
        do {
            let (_, response) = try await URLSession.shared.data(for: request)
            if let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) {
                webLatency = Int(Date().timeIntervalSince(start) * 1000)
            }
        } catch {
            webLatency = nil
        }
    }
}
