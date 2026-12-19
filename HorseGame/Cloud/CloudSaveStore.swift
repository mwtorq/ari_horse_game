import Foundation

/// Thin GameSave sync client for accounts-api `/v1/profiles` (B7).
/// Local-first: write on-device cache before/after these calls.
final class CloudSaveStore: @unchecked Sendable {
    private let baseURL: URL
    private let session: URLSession

    init(baseURL: URL? = nil, session: URLSession = .shared) {
        if let baseURL {
            self.baseURL = baseURL
        } else if let raw = Bundle.main.object(forInfoDictionaryKey: "AccountsAPIBaseURL") as? String,
                  let url = URL(string: raw), !raw.isEmpty {
            self.baseURL = url
        } else {
            self.baseURL = URL(string: "http://127.0.0.1:8787")!
        }
        self.session = session
    }

    struct ProfileMeta: Decodable {
        let id: String
        let name: String
        let horse_name: String
        let farm_name: String
        let level: Int
        let day: Int
        let play_seconds: Int
    }

    struct ProfileBundle: Decodable {
        let id: String
        let name: String
        let horse_name: String
        let farm_name: String
        let level: Int
        let day: Int
        let play_seconds: Int
        let revision: Int
    }

    func listProfiles(bearer: String) async throws -> [ProfileMeta] {
        struct Box: Decodable { let profiles: [ProfileMeta] }
        let box: Box = try await request("/v1/profiles", method: "GET", bearer: bearer)
        return box.profiles
    }

    func getProfile(id: String, bearer: String) async throws -> (ProfileBundle, [String: Any]?) {
        let data = try await raw("/v1/profiles/\(id)", method: "GET", bearer: bearer)
        let bundle = try JSONDecoder().decode(ProfileBundle.self, from: data)
        let obj = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
        return (bundle, obj?["payload"] as? [String: Any])
    }

    func createProfile(
        name: String,
        horseName: String,
        farmName: String,
        bearer: String
    ) async throws -> ProfileBundle {
        try await request(
            "/v1/profiles",
            method: "POST",
            bearer: bearer,
            json: [
                "name": name,
                "horse_name": horseName,
                "farm_name": farmName,
            ]
        )
    }

    func putProfile(
        id: String,
        baseRevision: Int,
        payload: [String: Any],
        meta: [String: Any] = [:],
        bearer: String
    ) async throws -> ProfileBundle {
        var body: [String: Any] = meta
        body["base_revision"] = baseRevision
        body["payload"] = payload
        return try await request("/v1/profiles/\(id)", method: "PUT", bearer: bearer, json: body)
    }

    private func request<T: Decodable>(
        _ path: String,
        method: String,
        bearer: String,
        json: [String: Any]? = nil
    ) async throws -> T {
        let data = try await raw(path, method: method, bearer: bearer, json: json)
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw CloudAuthError.decoding
        }
    }

    private func raw(
        _ path: String,
        method: String,
        bearer: String,
        json: [String: Any]? = nil
    ) async throws -> Data {
        guard let url = URL(string: path, relativeTo: baseURL) else { throw CloudAuthError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = method
        req.setValue("Bearer \(bearer)", forHTTPHeaderField: "Authorization")
        if let json {
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = try JSONSerialization.data(withJSONObject: json)
        }
        let (data, response) = try await session.data(for: req)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        guard (200 ..< 300).contains(status) else {
            if let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let err = obj["error"] as? String {
                throw CloudAuthError.server(err)
            }
            throw CloudAuthError.http(status)
        }
        return data
    }
}
