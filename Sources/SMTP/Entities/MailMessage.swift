public struct MailMessage: Sendable {
    public let from: MailRecipient
    public let to: [MailRecipient]
    public let subject: String
    public let htmlBody: String
    public let textBody: String?

    public init(
        from: MailRecipient,
        to: [MailRecipient],
        subject: String,
        htmlBody: String,
        textBody: String? = nil
    ) {
        self.from = from
        self.to = to
        self.subject = subject
        self.htmlBody = htmlBody
        self.textBody = textBody
    }
}
