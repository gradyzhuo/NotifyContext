public protocol MailClientPort: Sendable {
    func send(_ message: MailMessage) async throws
}
