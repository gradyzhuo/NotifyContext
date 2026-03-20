public struct SendInvoiceNotificationUseCase: Sendable {
    private let mailClient: any MailClientPort
    private let templateRenderer: any TemplateRendererPort
    private let fromAddress: MailRecipient

    public init(
        mailClient: any MailClientPort,
        templateRenderer: any TemplateRendererPort,
        fromAddress: MailRecipient
    ) {
        self.mailClient = mailClient
        self.templateRenderer = templateRenderer
        self.fromAddress = fromAddress
    }

    public func execute(_ command: SendInvoiceNotificationCommand) async throws {
        let rendered = try await templateRenderer.render(
            .invoiceReady(invoiceNumber: command.invoiceNumber, amount: command.amount)
        )
        let message = MailMessage(
            from: fromAddress,
            to: [MailRecipient(name: command.recipientName, address: command.recipientAddress)],
            subject: rendered.subject,
            htmlBody: rendered.htmlBody,
            textBody: rendered.textBody
        )
        try await mailClient.send(message)
    }
}
