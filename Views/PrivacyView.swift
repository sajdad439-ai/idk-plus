import SwiftUI

struct PrivacyView: View {
    @EnvironmentObject var l10n: L10n
    var body: some View {
        ScrollView {
            Text(l10n.language == "ar" ? Self.privacyAr : Self.privacyEn)
                .font(.system(size: 14))
                .foregroundColor(Theme.text2)
                .lineSpacing(6)
                .padding(16)
        }
        .background(Theme.bg)
        .navigationTitle(l10n.t("privacy.title"))
    }

    static let privacyAr = """
    سياسة الخصوصية — idk plus

    1. البيانات التي نجمعها
    - UDID الجهاز فقط للتحقق من الاشتراك.
    - لا نجمع الاسم، البريد، أو أي بيانات شخصية.

    2. كيف نستخدم البيانات
    - UDID يُستخدم لربط الاشتراك بالجهاز.
    - لا يُشارك مع أي طرف ثالث.

    3. التخزين
    - بيانات الاشتراك تُخزن على خوادم Cloudflare الخاصة بنا.
    - الشهادات تُخزن محلياً على جهازك فقط ولا تُرسل لأي خادم.

    4. حقوقك
    - يمكنك طلب حذف بياناتك بمراسلة المطور على @x_arw.

    5. التواصل
    - @x_arw
    """

    static let privacyEn = """
    Privacy Policy — idk plus

    1. Data We Collect
    - Device UDID only, to verify subscription.
    - We do not collect name, email, or any personal data.

    2. How We Use Data
    - UDID is used to bind the subscription to the device.
    - It is never shared with third parties.

    3. Storage
    - Subscription data is stored on our Cloudflare servers.
    - Certificates are stored locally on your device only and never sent to any server.

    4. Your Rights
    - You may request deletion of your data by contacting the developer at @x_arw.

    5. Contact
    - @x_arw
    """
}