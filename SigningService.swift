import Foundation

final class SigningService {
    static let shared = SigningService()

    enum SignError: Error, LocalizedError {
        case missingFiles, zsignNotAvailable, failed(String)
        var errorDescription: String? {
            switch self {
            case .missingFiles: return L10n.shared.t("cert.provision_missing")
            case .zsignNotAvailable: return L10n.shared.t("cert.zsign_missing")
            case .failed(let m): return m
            }
        }
    }

    func sign(ipa: URL, certificate: Certificate) async throws -> URL {
        guard let prov = certificate.provisionData else { throw SignError.missingFiles }

        let tmp = FileManager.default.temporaryDirectory
        let p12URL = tmp.appendingPathComponent("cert-\(certificate.id.uuidString).p12")
        let provURL = tmp.appendingPathComponent("prov-\(certificate.id.uuidString).mobileprovision")
        let outURL = tmp.appendingPathComponent("signed-\(UUID().uuidString).ipa")
        try? certificate.p12Data.write(to: p12URL)
        try? prov.write(to: provURL)

        #if canImport(Zsign)
        // ⚠️ عدّل هذا حسب API إطار Zsign الذي تضيفه للمشروع
        return try await withCheckedThrowingContinuation { cont in
            DispatchQueue.global(qos: .userInitiated).async {
                // مثال (عدّل الأسماء حسب Zsign عندك):
                // let signer = ZsignSigner()
                // signer.input = ipa.path
                // signer.output = outURL.path
                // signer.p12 = p12URL.path
                // signer.provision = provURL.path
                // signer.password = certificate.password
                // if signer.sign() { cont.resume(returning: outURL) }
                // else { cont.resume(throwing: SignError.failed("zsign failed")) }
                cont.resume(throwing: SignError.zsignNotAvailable)
            }
        }
        #else
        throw SignError.zsignNotAvailable
        #endif
    }
}