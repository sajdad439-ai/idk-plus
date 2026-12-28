import SwiftUI
import UIKit

struct DeveloperView: View {
    @EnvironmentObject var l10n: L10n
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                AsyncImage(url: URL(string: Config.devBadge)) { img in
                    img.resizable().scaledToFill()
                } placeholder: { Circle().fill(Theme.card3) }
                .frame(width: 110, height: 110)
                .clipShape(Circle())
                .overlay(Circle().stroke(Theme.accent.opacity(0.6), lineWidth: 2))
                .padding(.top, 24)

                Text(Config.developerName).font(.title.bold()).foregroundColor(.white)
                Text(l10n.t("dev.official")).font(.subheadline).foregroundColor(.gray).multilineTextAlignment(.center).padding(.horizontal, 24)

                Button {
                    UIApplication.shared.open(Config.developerTelegramURL)
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: "paperplane.fill")
                        Text(Config.developerTelegram)
                            .font(.system(size: 15, weight: .semibold, design: .monospaced))
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 14)
                    .background(Theme.accent).foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.horizontal, 16)

                VStack(alignment: .leading, spacing: 10) {
                    Label(l10n.t("dev.rights"), systemImage: "lock.shield.fill")
                        .font(.footnote).foregroundColor(.gray).fixedSize(horizontal: false, vertical: true)
                    Divider().background(Theme.border)
                    Label(l10n.t("dev.thanks"), systemImage: "heart.fill")
                        .font(.footnote).foregroundColor(.gray)
                }
                .padding(16).frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.card).cornerRadius(16)
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Theme.border, lineWidth: 1))
                .padding(.horizontal, 16)
            }
            .padding(.bottom, 40)
        }
        .background(Theme.bg)
        .navigationTitle(l10n.t("dev.title"))
    }
}