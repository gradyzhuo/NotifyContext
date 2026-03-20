public struct SendWelcomeMailCommand: Sendable {
    public let recipientName: String
    public let recipientAddress: String

    public init(recipientName: String, recipientAddress: String) {
        self.recipientName = recipientName
        self.recipientAddress = recipientAddress
    }
}
