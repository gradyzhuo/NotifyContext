import Foundation

public enum MailTemplate: Sendable {
    case welcome(recipientName: String)
    case invoiceReady(invoiceNumber: String, amount: Decimal)
    case passwordReset(resetLink: String, expiresInMinutes: Int)
}
