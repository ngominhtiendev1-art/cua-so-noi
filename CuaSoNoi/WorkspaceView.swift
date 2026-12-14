import SwiftUI
import UIKit

private struct FloatingPanel: Identifiable {
    let id = UUID()
    var title: String
    var symbol: String
    var tint: Color
    var message: String
    var minimized = false
    var position: CGSize = .zero
}

struct WorkspaceView: View {
    @State private var panels: [FloatingPanel] = [
        FloatingPanel(title: "Cửa sổ nổi", symbol: "macwindow", tint: .purple,
                      message: "Kéo thanh tiêu đề để di chuyển cửa sổ. Bạn có thể thu nhỏ hoặc đóng cửa sổ.")
    ]
    @State private var nextOffset: CGFloat = 0

    private let background = Color(red: 0.055, green: 0.065, blue: 0.12)

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                LinearGradient(colors: [background, Color(red: 0.12, green: 0.08, blue: 0.22)],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    header
                    Spacer(minLength: 12)
                    workspace(in: proxy.size)
                    Spacer(minLength: 12)
                    dock
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 12)
            }
        }
        .statusBarHidden(false)
    }

    private var header: some View {
        HStack(spacing: 10) {
            Image(systemName: "square.stack.3d.up.fill")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 42, height: 42)
                .background(.purple.gradient, in: RoundedRectangle(cornerRadius: 13))
            VStack(alignment: .leading, spacing: 2) {
                Text("CỬA SỔ NỔI").font(.system(size: 16, weight: .bold))
                Text("Không gian đa cửa sổ").font(.system(size: 11)).foregroundStyle(.white.opacity(0.58))
            }
            Spacer()
            Button(action: addPanel) {
                Image(systemName: "plus")
                    .font(.system(size: 16, weight: .bold))
                    .frame(width: 40, height: 40)
                    .background(.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
            }
            .accessibilityLabel("Thêm cửa sổ")
        }
        .foregroundStyle(.white)
    }

    private func workspace(in size: CGSize) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 26)
                .fill(.white.opacity(0.045))
                .overlay(RoundedRectangle(cornerRadius: 26).stroke(.white.opacity(0.09), lineWidth: 1))

            VStack(spacing: 10) {
                Image(systemName: "rectangle.on.rectangle")
                    .font(.system(size: 34))
                    .foregroundStyle(.white.opacity(0.25))
                Text("KHU VỰC LÀM VIỆC")
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .tracking(2)
                    .foregroundStyle(.white.opacity(0.3))
                Text("Nhấn + để mở cửa sổ mới")
                    .font(.system(size: 12))
                    .foregroundStyle(.white.opacity(0.35))
            }

            ForEach(panels.indices, id: \.self) { index in
                if !panels[index].minimized {
                    panel(at: index)
                        .offset(panels[index].position)
                        .zIndex(Double(index + 1))
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 26))
    }

    private func panel(at index: Int) -> some View {
        let item = panels[index]
        return VStack(spacing: 0) {
            HStack(spacing: 8) {
                Circle().fill(item.tint).frame(width: 9, height: 9)
                Text(item.title).font(.system(size: 13, weight: .semibold))
                    .lineLimit(1)
                Spacer(minLength: 4)
                Button { panels[index].minimized = true } label: {
                    Image(systemName: "minus").frame(width: 25, height: 25)
                }
                Button { panels.remove(at: index) } label: {
                    Image(systemName: "xmark").frame(width: 25, height: 25)
                }
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 9)
            .background(.white.opacity(0.08))
            .contentShape(Rectangle())
            .gesture(DragGesture().onChanged { value in
                panels[index].position = CGSize(width: value.translation.width, height: value.translation.height)
            })

            VStack(spacing: 12) {
                Image(systemName: item.symbol)
                    .font(.system(size: 30, weight: .medium))
                    .foregroundStyle(item.tint)
                Text(item.message)
                    .font(.system(size: 12))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.78))
                Text("ĐANG CHẠY TRONG ỨNG DỤNG")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1)
                    .foregroundStyle(.white.opacity(0.35))
            }
            .padding(18)
            .frame(maxWidth: .infinity)
        }
        .frame(width: 260)
        .background(Color(red: 0.12, green: 0.13, blue: 0.21), in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(item.tint.opacity(0.5), lineWidth: 1))
        .shadow(color: .black.opacity(0.4), radius: 18, y: 10)
    }

    private var dock: some View {
        HStack(spacing: 0) {
            dockButton("Safari", symbol: "safari", url: "https://www.apple.com/safari/")
            Spacer()
            dockButton("Ảnh", symbol: "photo", url: "photos-redirect://")
            Spacer()
            Button(action: addPanel) {
                VStack(spacing: 5) {
                    Image(systemName: "plus.square.fill").font(.system(size: 21))
                    Text("Cửa sổ").font(.system(size: 10, weight: .medium))
                }
            }
            Spacer()
            dockButton("Cài đặt", symbol: "gearshape", url: UIApplication.openSettingsURLString)
        }
        .foregroundStyle(.white.opacity(0.9))
        .padding(.horizontal, 22)
        .padding(.vertical, 13)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.1), lineWidth: 1))
    }

    private func dockButton(_ title: String, symbol: String, url: String) -> some View {
        Button {
            guard let target = URL(string: url) else { return }
            UIApplication.shared.open(target)
        } label: {
            VStack(spacing: 5) {
                Image(systemName: symbol).font(.system(size: 21))
                Text(title).font(.system(size: 10, weight: .medium))
            }
        }
    }

    private func addPanel() {
        let number = panels.count + 1
        let choices: [(String, String, Color, String)] = [
            ("Ghi chú", "note.text", .cyan, "Đây là cửa sổ ghi chú mẫu."),
            ("Trình phát", "play.rectangle.fill", .pink, "Khu vực trình phát mẫu."),
            ("Công cụ", "slider.horizontal.3", .orange, "Các công cụ nhanh của bạn."),
            ("Thông tin", "info.circle.fill", .green, "Cửa sổ thông tin đang mở.")
        ]
        let choice = choices[(number - 1) % choices.count]
        panels.append(FloatingPanel(title: choice.0, symbol: choice.1, tint: choice.2, message: choice.3,
                                    position: CGSize(width: 0, height: CGFloat((number % 3) * 28))))
    }
}
