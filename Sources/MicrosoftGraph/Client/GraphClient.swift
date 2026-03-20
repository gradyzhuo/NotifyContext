import Foundation

public struct GraphClient: Sendable {
    private static let baseURL = "https://graph.microsoft.com/v1.0"

    private let tokenProvider: GraphTokenProvider

    public init(credential: GraphCredential) {
        self.tokenProvider = GraphTokenProvider(credential: credential)
    }

    func post(path: String, body: some Encodable & Sendable) async throws {
        let token = try await tokenProvider.accessToken()

        var request = URLRequest(url: URL(string: "\(Self.baseURL)\(path)")!)
        request.httpMethod = "POST"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            let http = response as? HTTPURLResponse
            let body = String(data: data, encoding: .utf8) ?? ""
            throw GraphError.requestFailed(statusCode: http?.statusCode ?? 0, body: body)
        }
    }
}
