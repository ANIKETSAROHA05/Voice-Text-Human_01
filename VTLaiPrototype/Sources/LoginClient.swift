import Foundation

final class LoginClient {
    let baseURL: URL
    init(baseURL: URL) { self.baseURL = baseURL }

    func login(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void) {
        var req = URLRequest(url: baseURL.appendingPathComponent("login"))
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.httpBody = try? JSONSerialization.data(withJSONObject: ["email": email, "password": password])
        URLSession.shared.dataTask(with: req) { data, _, err in
            if let err = err { completion(.failure(err)); return }
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let token = json["token"] as? String else {
                completion(.failure(NSError(domain: "login", code: -1)))
                return
            }
            completion(.success(token))
        }.resume()
    }
}
