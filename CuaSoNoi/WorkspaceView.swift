import SwiftUI
import UIKit

private struct Panel: Identifiable {
    let id = UUID()
    var title: String
    var symbol: String
    var tint: Color
    var message: String
    var minimized = false
    var offset: CGSize = .zero
}

struct WorkspaceView: View {
    @State private var panels: [Panel] = [
        Panel(title: "Cửa sổ nổi", symbol: "macwindow", tint: .purple,
              message: "Kéo thanh tiêu đề để di chuyển. Bạn có thể thu nhỏ hoặc đóng cửa sổ.")
    ]

    private let background = Color(red: 0.055, green: 0.065, blue: 0.12)

    var body: some View {
        VStack(spacing: 14) {
            header
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(.white.opacity(0.045))
                    .overlay(RoundedRectangle(cornerRadius: 24).stroke(.white.opacity(0.1)))
                VStack(spacing: 8) {
                    Image(systemName: "rectangle.on.rectangle")
                        .font(.system(size: 34))
                    Text("KHU VỰC LÀM VIỆC")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(2)
                    Text("Nhấn + để mở cửa sổ mới")
                        .font(.system(size: 12))
                }
                .foregroundStyle(.white.opacity(0.28))

                ForEach(Array(panels.enumerated()), id: \.element.id) { index, panel in
                    if !panel.minimized {
                        panelView(panel, index: index)
                            .offset(panel.offset)
                            .zIndex(Double(index + 1))
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            dock
        }
        .padding(16)
        .background(
            LinearGradient(colors: [background, Color(red: 0.12, green: 0.08, blue: 0.22)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
        )
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack(spacing: 10) {
            Image(systemName: "square.stack.3d.up.fill")
                .font(.system(size: 20, weight: .bold))
                .frame(width: 42, height: 42)
                .background(.purple.gradient, in: RoundedRectangle(cornerRadius: 13))
            VStack(alignment: .leading, spacing: 2) {
                Text("CỬA SỔ NỔI").font(.system(size: 16, weight: .bold))
                Text("Không gian đa cửa sổ")
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.6))
            }
            Spacer()
            Button(action: addPanel) {
                Image(systemName: "plus")
                    .frame(width: 42, height: 42)
                    .background(.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
            }
            .accessibilityLabel("Thêm cửa sổ")
        }
        .foregroundStyle(.white)
    }

    private func panelView(_ panel: Panel, index: Int) -> some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Circle().fill(panel.tint).frame(width: 9, height: 9)
                Text(panel.title).font(.system(size: 13, weight: .semibold)).lineLimit(1)
                Spacer(minLength: 4)
                Button { panels[index].minimized = true } label: {
                    Image(systemName: "minus").frame(width: 28, height: 28)
                }
                Button { panels.removeAll { $0.id == panel.id } } label: {
                    Image(systemName: "xmark").frame(width: 28, height: 28)
                }
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .background(.white.opacity(0.09))
            .contentShape(Rectangle())
            .gesture(
                DragGesture().onChanged { value in
                    panels[index].offset = CGSize(
                        width: value.translation.width,
                        height: value.translation.height
                    )
                }
            )

            VStack(spacing: 12) {
                Image(systemName: panel.symbol)
                    .font(.system(size: 30))
                    .foregroundStyle(panel.tint)
                Text(panel.message)
                    .font(.system(size: 12))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.8))
                Text("CHỈ HIỂN THỊ TRONG ỨNG DỤNG")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1)
                    .foregroundStyle(.white.opacity(0.4))
            }
            .padding(18)
        }
        .frame(width: 260)
        .background(Color(red: 0.12, green: 0.13, blue: 0.21),
                    in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(panel.tint.opacity(0.55)))
        .shadow(color: .black.opacity(0.4), radius: 16, y: 8)
    }

    private var dock: some View {
        HStack {
            dockButton("Safari", symbol: "safari", url: "https://www.apple.com/safari/")
            Spacer()
            dockButton("Ảnh", symbol: "photo", url: "photos-redirect://")
            Spacer()
            Button(action: addPanel) {
                VStack(spacing: 5) {
                    Image(systemName: "plus.square.fill").font(.system(size: 21))
                    Text("Cửa sổ").font(.system(size: 10))
                }
            }
            Spacer()
            dockButton("Cài đặt", symbol: "gearshape", url: UIApplication.openSettingsURLString)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 20)
        .padding(.vertical, 13)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.1)))
    }

    private func dockButton(_ title: String, symbol: String, url: String) -> some View {
        Button {
            guard let destination = URL(string: url) else { return }
            UIApplication.shared.open(destination)
        } label: {
            VStack(spacing: 5) {
                Image(systemName: symbol).font(.system(size: 21))
                Text(title).font(.system(size: 10))
            }
        }
    }

    private func addPanel() {
        let options: [(String, String, Color, String)] = [
            ("Ghi chú", "note.text", .cyan, "Đây là cửa sổ ghi chú mẫu."),
            ("Trình phát", "play.rectangle.fill", .pink, "Khu vực trình phát mẫu."),
            ("Công cụ", "slider.horizontal.3", .orange, "Các công cụ nhanh của bạn."),
            ("Thông tin", "info.circle.fill", .green, "Cửa sổ thông tin đang mở.")
        ]
        let item = options[panels.count % options.count]
        panels.append(Panel(title: item.0, symbol: item.1, tint: item.2, message: item.3))
    }
}
