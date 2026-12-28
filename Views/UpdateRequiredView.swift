import SwiftUI
import UIKit

struct UpdateRequiredView: View {
    let message: String
    @EnvironmentObject var l10n: L10n

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.arrow.circlepath")
                .font(.system(size: 60)).foregroundColor(Theme.accent).padding(.top, 40)
            Text(l10n.t("update.required.title")).font(.title2.bold()).foregroundColor(.white)
            Text(message.isEmpty ? l10n.t("update.required.desc") : message)
                .font(.subheadline).foregroundColor(.gray)
                .multilineTextAlignment(.center).padding(.horizontal, 30)
            Button {
                UIApplication.shared.open(Config.developerTelegramURL)
            } label: {
                Label(l10n.t("update.contact"), systemImage: "paperplane.fill")
                    .frame(maxWidth: .infinity).padding(.vertical, 14)
                    .background(Theme.accent).foregroundColor(.white)
                    .cornerRadius(12).font(.system(size: 15, weight: .semibold))
                    .padding(.horizontal, 24)
            }
            Spacer()
        }
    }
}