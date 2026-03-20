import SwiftSMTP

public struct SMTPConfiguration: Sendable {
    public let hostname: String
    public let authEmail: String
    public let password: String
    public let port: Int32
    public let domainName: String
    public let timeout: UInt

    public init(
        hostname: String,
        authEmail: String,
        password: String,
        port: Int32 = 587,
        domainName: String,
        timeout: UInt = 10
    ) {
        self.hostname = hostname
        self.authEmail = authEmail
        self.password = password
        self.port = port
        self.domainName = domainName
        self.timeout = timeout
    }
}

public struct SMTPMailClient: MailClientPort {
    // SwiftSMTP 尚未宣告 Sendable，但其內部屬性皆為 let，跨 concurrency 邊界使用安全
    private nonisolated(unsafe) let underlyingSMTP: SMTP

    public init(configuration: SMTPConfiguration) {
        underlyingSMTP = SMTP(
            hostname: configuration.hostname,
            email: configuration.authEmail,
            password: configuration.password,
            port: configuration.port,
            tlsMode: .requireSTARTTLS,
            authMethods: [.login, .plain],
            domainName: configuration.domainName,
            timeout: configuration.timeout
        )
    }

    public func send(_ message: MailMessage) async throws {
        let from = Mail.User(name: message.from.name ?? "", email: message.from.address)
        let to = message.to.map { Mail.User(name: $0.name ?? "", email: $0.address) }

        var attachments: [Attachment] = []
        if !message.htmlBody.isEmpty {
            attachments.append(Attachment(htmlContent: message.htmlBody))
        }

        let mail = Mail(
            from: from,
            to: to,
            subject: message.subject,
            text: message.textBody ?? "",
            attachments: attachments
        )

        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
            underlyingSMTP.send(mail) { error in
                if let error = error {
                    continuation.resume(throwing: error)
                } else {
                    continuation.resume()
                }
            }
        }
    }
}
