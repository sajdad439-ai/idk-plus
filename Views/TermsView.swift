import SwiftUI

struct TermsView: View {
    @EnvironmentObject var l10n: L10n

    var body: some View {
        ScrollView {
            Text(l10n.language == "ar" ? Self.termsAr : Self.termsEn)
                .font(.system(size: 14))
                .foregroundColor(Theme.text2)
                .lineSpacing(6)
                .padding(16)
        }
        .background(Theme.bg)
        .navigationTitle(l10n.t("terms.title"))
    }

    static let termsAr = """
    شروط الاستخدام — idk plus
    آخر تحديث: 2026

    1. قبول الشروط
    باستخدامك تطبيق idk plus فإنك توافق على هذه الشروط بالكامل. إذا لم توافق على أي بند، يجب عليك التوقف عن استخدام التطبيق فوراً.

    2. حقوق المطور
    تطبيق idk plus ومشروعه بالكامل (الاسم، الشعار، التصميم، الكود، والهوية) مملوك حصرياً للمطور الرسمي والوحيد "dev idk". لا يجوز نسخ أو إعادة نشر أو تعديل أو تفكيك أي جزء من التطبيق دون إذن كتابي مسبق. للتواصل: @x_arw على تيليجرام.

    3. طبيعة الخدمة
    idk plus هو متجر ومُوقّع تطبيقات محلي. التطبيق يجلب قوائم التطبيقات من مصادر خارجية عامة، ولا يستضيف أي ملفات IPA على خوادمنا. جميع التطبيقات والعلامات التجارية مملوكة لأصحابها الأصليين.

    4. الاشتراك والضمان
    - الاشتراك مرتبط بجهازك عبر رقم UDID.
    - مدة الضمان هي المدة الموضحة عند الاشتراك.
    - في حال توقفت الشهادة أو توقف التطبيق عن العمل، يجب عليك مراسلة المطور على @x_arw للتأكد من سريان الضمان واستبدال الشهادة إن كان الضمان لا يزال سارياً.
    - بعد انتهاء مدة الضمان أو انتهاء صلاحية الشهادة، لا يتحمل المطور أي مسؤولية عن توقف التطبيق أو الشهادة، ولا نضمن استمرار التوقيع.
    - لا يتم استرجاع المبالغ بعد بدء التفعيل إلا وفق ما يراه المطور.

    5. الشهادات (P12) والتوقيع المحلي
    - أنت وحدك المسؤول عن الشهادات التي تستوردها إلى التطبيق.
    - يجب أن تكون الشهادة مملوكة لك أو مصرحاً لك باستخدامها.
    - التوقيع يتم محلياً على جهازك، ولا نرفع شهادتك إلى أي خادم.
    - المطور غير مسؤول عن أي استخدام غير قانوني للشهادات، ولا عن حظر حساب Apple ID أو أي عواقب أخرى.
    - احتفظ بنسخة احتياطية من شهادتك؛ التطبيق غير مسؤول عن فقدان البيانات.

    6. المصادر الخارجية
    - قوائم التطبيقات تأتي من مصادر عامة تابعة لأطراف ثالثة.
    - عند استخدامك أي مصدر فإنك توافق على شروطه.
    - المطور غير مسؤول عن محتوى أو صحة أو قانونية أي مصدر أو تطبيق.
    - قد تتغير أو تُحذف المصادر في أي وقت دون إشعار.

    7. الاستخدام الشخصي
    - التطبيق مخصص للاستخدام الشخصي غير التجاري فقط.
    - يُمنع إعادة بيع التطبيق أو الاشتراك أو مشاركته مع الغير.
    - يُمنع استخدام التطبيق في أي نشاط يخالف قوانين بلدك أو شروط Apple.

    8. إخلاء المسؤولية
    - التطبيق يُقدَّم "كما هو" دون أي ضمانات صريحة أو ضمنية.
    - المطور غير مسؤول عن أي ضرر مباشر أو غير مباشر ناتج عن استخدام التطبيق.
    - المطور غير مسؤول عن أي فقدان بيانات أو تعطل الجهاز.
    - أنت المسؤول الوحيد عن أي تطبيق تثبته باستخدام هذا المتجر.

    9. الخصوصية والبيانات
    - نجمع فقط UDID جهازك للتحقق من الاشتراك.
    - لا نجمع أي بيانات شخصية أخرى.
    - لا نبيع أو نشارك بياناتك مع أي طرف ثالث.
    - الشهادات تُخزَّن محلياً على جهازك فقط.

    10. التعديلات والتحديثات
    - يحق للمطور تعديل هذه الشروط في أي وقت.
    - استمرارك في استخدام التطبيق بعد التعديلات يعني موافقتك عليها.
    - قد نوقف الخدمة أو نغير الميزات دون إشعار مسبق.

    11. إنهاء الخدمة
    - يحق للمطور إلغاء الاشتراك أو حظر أي جهاز يخالف هذه الشروط دون إشعار.
    - في حال الإلغاء لا يحق للمستخدم المطالبة بأي تعويض.

    12. القانون المطبق
    - تخضع هذه الشروط للقوانين المحلية في بلد المطور.
    - أي نزاع يُحل ودياً عبر التواصل مع المطور أولاً.

    13. التواصل
    - المطور الرسمي والوحيد: dev idk
    - تيليجرام: @x_arw

    باستخدامك التطبيق أنت تقر بأنك قرأت هذه الشروط وفهمتها ووافقت عليها.
    """

    static let termsEn = """
    Terms of Use — idk plus
    Last updated: 2026

    1. Acceptance
    By using idk plus you agree to these terms in full. If you disagree with any clause, you must stop using the app immediately.

    2. Developer Rights
    idk plus and its entire project (name, logo, design, code, and identity) are exclusively owned by the official and sole developer "dev idk". No part may be copied, redistributed, modified, or reverse-engineered without prior written permission. Contact: @x_arw on Telegram.

    3. Service Nature
    idk plus is a local app store and signer. It fetches app lists from public third-party sources and does not host any IPA files on our servers. All apps and trademarks belong to their respective owners.

    4. Subscription & Warranty
    - Subscription is tied to your device via UDID.
    - Warranty duration is as stated at subscription time.
    - If the certificate stops working or the app fails, you must contact the developer at @x_arw to verify warranty status and request a replacement if still valid.
    - After warranty expires or the certificate expires, the developer is not responsible for the app or certificate stopping, and we do not guarantee continued signing.
    - No refunds after activation except at the developer's discretion.

    5. Certificates (P12) & Local Signing
    - You are solely responsible for certificates you import.
    - You must own or be authorized to use the certificate.
    - Signing happens locally on your device; your certificate is never uploaded.
    - The developer is not responsible for illegal certificate use, Apple ID bans, or any other consequences.
    - Keep a backup of your certificate; the app is not responsible for data loss.

    6. External Sources
    - App lists come from public third-party sources.
    - Using any source means you accept its terms.
    - The developer is not responsible for content, accuracy, or legality of any source or app.
    - Sources may change or be removed at any time without notice.

    7. Personal Use
    - The app is for personal, non-commercial use only.
    - Reselling the app or subscription, or sharing with others, is prohibited.
    - Using the app in any activity that violates your local laws or Apple's terms is prohibited.

    8. Disclaimer
    - The app is provided "as is" without any express or implied warranty.
    - The developer is not liable for any direct or indirect damage from using the app.
    - The developer is not responsible for data loss or device malfunction.
    - You are solely responsible for any app you install using this store.

    9. Privacy & Data
    - We only collect your device UDID to verify subscription.
    - We do not collect any other personal data.
    - We do not sell or share your data with third parties.
    - Certificates are stored locally on your device only.

    10. Changes & Updates
    - The developer may modify these terms at any time.
    - Continued use after changes means you accept them.
    - We may suspend the service or change features without prior notice.

    11. Termination
    - The developer may cancel a subscription or block any device that violates these terms without notice.
    - On termination, the user is not entitled to any compensation.

    12. Governing Law
    - These terms are governed by the local laws of the developer's country.
    - Any dispute should first be resolved amicably by contacting the developer.

    13. Contact
    - Official and sole developer: dev idk
    - Telegram: @x_arw

    By using the app you confirm that you have read, understood, and agreed to these terms.
    """
}