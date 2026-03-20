import Testing
@testable import SMTP

// MARK: - Test Doubles

actor CapturingMailClient: MailClientPort {
    private(set) var capturedMessage: MailMessage?

    nonisolated func send(_ message: MailMessage) async throws {
        await store(message)
    }

    private func store(_ message: MailMessage) {
        capturedMessage = message
    }
}

struct StubTemplateRenderer: TemplateRendererPort {
    func render(_ template: MailTemplate) async throws -> RenderedMail {
        switch template {
        case .welcome(let name):
            return RenderedMail(
                subject: "歡迎加入",
                htmlBody: "<h1>歡迎，\(name)！</h1>",
                textBody: "歡迎，\(name)！"
            )
        default:
            return RenderedMail(subject: "stub", htmlBody: "<p>stub</p>")
        }
    }
}

// MARK: - Tests

@Suite struct SendWelcomeMailUseCaseTests {
    let from = MailRecipient(name: "Mendesky", address: "no-reply@mendesky.com")

    @Test func sendsMailWithRenderedContent() async throws {
        let mailClient = CapturingMailClient()
        let useCase = SendWelcomeMailUseCase(
            mailClient: mailClient,
            templateRenderer: StubTemplateRenderer(),
            fromAddress: from
        )

        try await useCase.execute(
            SendWelcomeMailCommand(recipientName: "Alice", recipientAddress: "alice@example.com")
        )

        let message = try #require(await mailClient.capturedMessage)
        #expect(message.from.address == "no-reply@mendesky.com")
        #expect(message.to.first?.address == "alice@example.com")
        #expect(message.subject == "歡迎加入")
        #expect(message.htmlBody.contains("Alice"))
    }
}
