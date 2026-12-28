import SwiftUI

struct AboutView: View {
    @EnvironmentObject var l10n: L10n
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                AsyncImage(url: URL(string: Config.devBadge)) { img in
                    img.resizable().scaledToFill()
                } placeholder: { Circle().fill(Theme.card3) }
                .frame(width: 96, height: 96)
                .clipShape(Circle())
                .overlay(Circle().stroke(Theme.border2, lineWidth: 1))
                .padding(.top, 24)

                Text("idk plus").font(.title.bold()).foregroundColor(.white)
                Text(l10n.t("about.subtitle")).font(.subheadline).foregroundColor(.gray).multilineTextAlignment(.center).padding(.horizontal, 24)

                VStack(spacing: 10) {
                    row(l10n.t("about.developer"), Config.developerName)
                    row(l10n.t("about.telegram"), Config.developerTelegram)
                    row(l10n.t("settings.version"), Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                }
                .padding(16).background(Theme.card).cornerRadius(16)
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.border, lineWidth: 1))
                .padding(.horizontal, 16)

                Text(l10n.t("about.rights")).font(.caption).foregroundColor(.gray).padding(.top, 8)
            }
            .padding(.bottom, 40)
        }
        .background(Theme.bg)
        .navigationTitle(l10n.t("about.title"))
    }

    func row(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label).foregroundColor(.gray).font(.caption)
            Spacer()
            Text(value).foregroundColor(.white).font(.system(size: 13, weight: .semibold))
        }
    }
}