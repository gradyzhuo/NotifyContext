public struct MustacheTemplateRenderer: TemplateRendererPort {
    public init() {}

    public func render(_ template: MailTemplate) async throws -> RenderedMail {
        switch template {
        case .welcome(let name):
            return RenderedMail(
                subject: "歡迎加入",
                htmlBody: "<h1>歡迎，\(name)！</h1>",
                textBody: "歡迎，\(name)！"
            )
        case .invoiceReady(let number, let amount):
            return RenderedMail(
                subject: "發票通知 #\(number)",
                htmlBody: "<p>您的發票 <strong>#\(number)</strong> 金額為 \(amount) 已開立。</p>",
                textBody: "您的發票 #\(number) 金額為 \(amount) 已開立。"
            )
        case .passwordReset(let link, let minutes):
            return RenderedMail(
                subject: "重設密碼",
                htmlBody: "<p>請在 \(minutes) 分鐘內點擊 <a href=\"\(link)\">此連結</a> 重設密碼。</p>",
                textBody: "請在 \(minutes) 分鐘內前往以下連結重設密碼：\(link)"
            )
        }
    }
}
