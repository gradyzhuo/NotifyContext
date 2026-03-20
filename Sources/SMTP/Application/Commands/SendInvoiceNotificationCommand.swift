import Foundation

public struct SendInvoiceNotificationCommand: Sendable {
    public let recipientName: String
    public let recipientAddress: String
    public let invoiceNumber: String
    public let amount: Decimal

    public init(
        recipientName: String,
        recipientAddress: String,
        invoiceNumber: String,
        amount: Decimal
    ) {
        self.recipientName = recipientName
        self.recipientAddress = recipientAddress
        self.invoiceNumber = invoiceNumber
        self.amount = amount
    }
}
