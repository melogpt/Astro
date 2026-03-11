import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case unauthorized
    
    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL provided."
        case .noData: return "No data received from the server."
        case .decodingError: return "Failed to decode the response."
        case .serverError(let code): return "Server returned an error: \(code)."
        case .unauthorized: return "Unauthorized request. Please check API keys."
        }
    }
}

class APIManager {
    static let shared = APIManager()
    
    // In-memory caching
    private var cache = NSCache<NSString, NSData>()
    
    private init() {}
    
    func request<T: Decodable>(url: URL, headers: [String: String]? = nil, method: String = "GET", body: Data? = nil, useCache: Bool = true) async throws -> T {
        let cacheKey = url.absoluteString as NSString
        
        if useCache, method == "GET", let cachedData = cache.object(forKey: cacheKey) {
            let decoded = try JSONDecoder().decode(T.self, from: cachedData as Data)
            return decoded
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.allHTTPHeaderFields = headers
        if let body = body {
            request.httpBody = body
        }
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.serverError(0)
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            if httpResponse.statusCode == 401 || httpResponse.statusCode == 403 {
                throw NetworkError.unauthorized
            }
            throw NetworkError.serverError(httpResponse.statusCode)
        }
        
        if useCache, method == "GET" {
            cache.setObject(data as NSData, forKey: cacheKey)
        }
        
        do {
            let decodedData = try JSONDecoder().decode(T.self, from: data)
            return decodedData
        } catch {
            print("Decoding error: \(error)")
            throw NetworkError.decodingError
        }
    }
}
