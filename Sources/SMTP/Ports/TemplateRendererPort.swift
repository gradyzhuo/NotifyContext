public protocol TemplateRendererPort: Sendable {
    func render(_ template: MailTemplate) async throws -> RenderedMail
}

public struct RenderedMail: Sendable {
    public let subject: String
    public let htmlBody: String
    public let textBody: String?

    public init(subject: String, htmlBody: String, textBody: String? = nil) {
        self.subject = subject
        self.htmlBody = htmlBody
        self.textBody = textBody
    }
}
