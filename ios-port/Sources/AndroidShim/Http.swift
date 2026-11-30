import Foundation

public enum HttpError: Error { case transport(Error); case status(Int); case empty }

public enum Http {
    public static let session: URLSession = {
        let c = URLSessionConfiguration.default
        c.timeoutIntervalForRequest = 20
        c.waitsForConnectivity = true
        return URLSession(configuration: c)
    }()

    public static func get(_ url: String,
                           headers: [String: String] = [:],
                           completion: @escaping (Result<Data, HttpError>) -> Void) {
        request("GET", url, headers: headers, body: nil, completion: completion)
    }

    public static func post(_ url: String,
                            headers: [String: String] = [:],
                            body: Data?,
                            completion: @escaping (Result<Data, HttpError>) -> Void) {
        request("POST", url, headers: headers, body: body, completion: completion)
    }

    public static func request(_ method: String,
                               _ url: String,
                               headers: [String: String],
                               body: Data?,
                               completion: @escaping (Result<Data, HttpError>) -> Void) {
        guard let u = URL(string: url) else { completion(.failure(.empty)); return }
        var req = URLRequest(url: u)
        req.httpMethod = method
        req.httpBody = body
        headers.forEach { req.setValue($1, forHTTPHeaderField: $0) }
        session.dataTask(with: req) { data, resp, err in
            if let e = err { completion(.failure(.transport(e))); return }
            let code = (resp as? HTTPURLResponse)?.statusCode ?? 0
            guard (200..<300).contains(code) else { completion(.failure(.status(code))); return }
            completion(.success(data ?? Data()))
        }.resume()
    }
}
