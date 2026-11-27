import Foundation

enum CloudAuthError: Error {
    case invalidURL
    case http(Int)
    case decoding
    case server(String)
    case keychain(OSStatus)
    case mfaRequired(mfaToken: String)
}

/// Thin URLSession client for accounts-api auth hooks (B7).
/// Configure base URL via Info.plist `AccountsAPIBaseURL` or init default.
final class CloudAuthClient: @unchecked Sendable {
    var baseURL: URL

    init(baseURL: URL? = nil) {
        if let baseURL {
            self.baseURL = baseURL
        } else if let raw = Bundle.main.object(forInfoDictionaryKey: "AccountsAPIBaseURL") as? String,
                  let url = URL(string: raw), !raw.isEmpty {
            self.baseURL = url
        } else {
            self.baseURL = URL(string: "http://127.0.0.1:8787")!
        }
    }

    struct RegisterResponse: Decodable {
        let account_id: String
        let email: String
        let email_verified: Bool
        let verification: Verification?
    }

    struct Verification: Decodable {
        let mode: String?
        let delivered: Bool?
        let dev_verify_token: String?
        let error: String?
    }

    struct SessionResponse: Decodable {
        let account_id: String
        let token: String
        let expiresAt: String

        enum CodingKeys: String, CodingKey {
            case account_id, token
            case expiresAt = "expiresAt"
            case expires_at
        }

        init(from decoder: Decoder) throws {
            let c = try decoder.container(keyedBy: CodingKeys.self)
            account_id = try c.decode(String.self, forKey: .account_id)
            token = try c.decode(String.self, forKey: .token)
            if let v = try c.decodeIfPresent(String.self, forKey: .expiresAt) {
                expiresAt = v
            } else {
                expiresAt = try c.decode(String.self, forKey: .expires_at)
            }
        }
    }

    struct LoginResponse: Decodable {
        let mfa_required: Bool?
        let mfa_token: String?
        let account_id: String?
        let token: String?
        let expires_at: String?
        let expiresAt: String?

        var expiry: String? { expiresAt ?? expires_at }
    }

    struct MfaSetupResponse: Decodable {
        let secret: String
        let otpauth_url: String
        let expires_at: String?
    }

    struct MfaEnableResponse: Decodable {
        let mfa_enabled: Bool
        let recovery_codes: [String]?
    }

    func register(email: String, password: String, displayName: String = "") async throws -> RegisterResponse {
        try await post("/v1/auth/register", body: [
            "email": email,
            "password": password,
            "display_name": displayName,
        ])
    }

    struct OkResponse: Decodable {
        let ok: Bool?
    }

    func verifyEmail(token: String) async throws {
        let _: OkResponse = try await post("/v1/auth/verify-email", body: ["token": token])
    }

    /// Returns a Keychain session, or throws `mfaRequired` when TOTP is needed.
    func login(email: String, password: String) async throws -> KeychainSessionStore.Session {
        let raw: LoginResponse = try await post("/v1/auth/login", body: [
            "email": email,
            "password": password,
        ])
        if raw.mfa_required == true, let mfa = raw.mfa_token {
            throw CloudAuthError.mfaRequired(mfaToken: mfa)
        }
        guard let accountId = raw.account_id, let token = raw.token, let exp = raw.expiry else {
            throw CloudAuthError.server("missing_session")
        }
        let session = KeychainSessionStore.Session(accountId: accountId, token: token, expiresAt: exp)
        try KeychainSessionStore.save(session)
        return session
    }

    func verifyMfa(mfaToken: String, code: String) async throws -> KeychainSessionStore.Session {
        let raw: SessionResponse = try await post("/v1/auth/mfa/verify", body: [
            "mfa_token": mfaToken,
            "code": code,
        ])
        let session = KeychainSessionStore.Session(
            accountId: raw.account_id,
            token: raw.token,
            expiresAt: raw.expiresAt
        )
        try KeychainSessionStore.save(session)
        return session
    }

    func setupMfa(password: String, bearer: String) async throws -> MfaSetupResponse {
        try await post("/v1/auth/mfa/setup", body: ["password": password], bearer: bearer)
    }

    func enableMfa(password: String, code: String, bearer: String) async throws -> MfaEnableResponse {
        try await post("/v1/auth/mfa/enable", body: [
            "password": password,
            "code": code,
        ], bearer: bearer)
    }

    func logout(bearer: String? = nil) async {
        if let bearer {
            _ = try? await post("/v1/auth/logout", body: [:], bearer: bearer) as OkResponse
        }
        KeychainSessionStore.clear()
    }

    func signInWithApple(identityToken: String, displayName: String = "") async throws -> KeychainSessionStore.Session {
        let raw: SessionResponse = try await post("/v1/auth/apple", body: [
            "identity_token": identityToken,
            "display_name": displayName,
        ])
        let session = KeychainSessionStore.Session(
            accountId: raw.account_id,
            token: raw.token,
            expiresAt: raw.expiresAt
        )
        try KeychainSessionStore.save(session)
        return session
    }

    func forgotPassword(email: String) async throws {
        let _: OkResponse = try await post("/v1/auth/password/forgot", body: ["email": email])
    }

    func resetPassword(token: String, password: String) async throws {
        let _: OkResponse = try await post("/v1/auth/password/reset", body: [
            "token": token,
            "password": password,
        ])
    }

    func changePassword(current: String, newPassword: String, bearer: String) async throws {
        let _: OkResponse = try await post("/v1/auth/password/change", body: [
            "current_password": current,
            "new_password": newPassword,
        ], bearer: bearer)
    }

    struct RecoveryCodesResponse: Decodable {
        let recovery_codes: [String]
        let note: String?
    }

    func regenerateRecoveryCodes(password: String, code: String, bearer: String) async throws -> RecoveryCodesResponse {
        try await post("/v1/auth/mfa/recovery/regenerate", body: [
            "password": password,
            "code": code,
        ], bearer: bearer)
    }

    private func post<T: Decodable>(
        _ path: String,
        body: [String: String],
        bearer: String? = nil
    ) async throws -> T {
        guard let url = URL(string: path, relativeTo: baseURL) else { throw CloudAuthError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if let bearer {
            req.setValue("Bearer \(bearer)", forHTTPHeaderField: "Authorization")
        }
        req.httpBody = try JSONSerialization.data(withJSONObject: body)
        let (data, response) = try await URLSession.shared.data(for: req)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        guard (200 ..< 300).contains(status) else {
            if let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let err = obj["error"] as? String {
                throw CloudAuthError.server(err)
            }
            throw CloudAuthError.http(status)
        }
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw CloudAuthError.decoding
        }
    }
}
