import Foundation
import UIKit

// MARK: - API HANDLER (SINGLE SOURCE OF TRUTH)
class APIHandler {

    static let shared = APIHandler()
    private init() {}

    private var dynamicId = ""

    // MARK: - GET API
    func getAPIValues<T: Codable>(
        type: T.Type,
        apiUrl: String,
        onCompletion: @escaping (Result<T, Error>) -> Void
    ) {

        guard let url = URL(string: apiUrl) else {
            onCompletion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                onCompletion(.failure(error))
                return
            }

            guard let data = data else {
                onCompletion(.failure(NSError(domain: "No Data", code: 1)))
                return
            }

            self.decodeResponse(type: type, data: data, onCompletion: onCompletion)
        }
        .resume()
    }

    // MARK: - POST FORM URL ENCODED
    func postAPIValues<T: Codable>(
        type: T.Type,
        apiUrl: String,
        formData: [String: Any],
        onCompletion: @escaping (Result<T, Error>) -> Void
    ) {

        guard let url = URL(string: apiUrl) else {
            onCompletion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue(
            "application/x-www-form-urlencoded",
            forHTTPHeaderField: "Content-Type"
        )

        var bodyString = ""
        for (key, value) in formData {
            let escapedValue = "\(value)"
                .addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            bodyString += "\(key)=\(escapedValue)&"
        }

        if !bodyString.isEmpty {
            bodyString.removeLast()
        }

        request.httpBody = bodyString.data(using: .utf8)

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                onCompletion(.failure(error))
                return
            }

            guard let data = data else {
                onCompletion(.failure(NSError(domain: "No Data", code: 1)))
                return
            }

            self.decodeResponse(type: type, data: data, onCompletion: onCompletion)
        }
        .resume()
    }

    // MARK: - POST RAW JSON
    func postAPIRawJSON<T: Codable>(
        type: T.Type,
        apiUrl: String,
        jsonBody: [String: Any],
        onCompletion: @escaping (Result<T, Error>) -> Void
    ) {

        guard
            let url = URL(string: apiUrl),
            let jsonData = try? JSONSerialization.data(withJSONObject: jsonBody)
        else {
            onCompletion(.failure(NSError(domain: "Invalid JSON", code: 0)))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = jsonData
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                onCompletion(.failure(error))
                return
            }

            guard let data = data else {
                onCompletion(.failure(NSError(domain: "No Data", code: 1)))
                return
            }

            self.decodeResponse(type: type, data: data, onCompletion: onCompletion)
        }
        .resume()
    }

    // MARK: - IMAGE MULTIPART UPLOAD
    func postImageMultipart(
        apiUrl: String,
        id: String,
        parameters: [String: Any],
        onCompletion: @escaping (Result<Any, Error>) -> Void
    ) {

        guard let url = URL(string: apiUrl) else {
            onCompletion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }

        dynamicId = id
        let boundary = UUID().uuidString

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue(
            "multipart/form-data; boundary=\(boundary)",
            forHTTPHeaderField: "Content-Type"
        )

        request.httpBody = createMultipartBody(
            parameters: parameters,
            boundary: boundary
        )

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                onCompletion(.failure(error))
                return
            }

            guard let data = data else {
                onCompletion(.failure(NSError(domain: "No Data", code: 1)))
                return
            }

            do {
                let json = try JSONSerialization.jsonObject(with: data)
                onCompletion(.success(json))
            } catch {
                onCompletion(.failure(error))
            }
        }
        .resume()
    }

    // MARK: - CENTRAL DECODER
    private func decodeResponse<T: Codable>(
        type: T.Type,
        data: Data,
        onCompletion: @escaping (Result<T, Error>) -> Void
    ) {

        // DEBUG RAW RESPONSE
        print("✅ RAW API RESPONSE:")
        print(String(data: data, encoding: .utf8) ?? "NO DATA")

        do {
            let decoder = JSONDecoder()
            let decoded = try decoder.decode(type, from: data)
            onCompletion(.success(decoded))
        } catch {
            print("❌ DECODING ERROR:", error)
            onCompletion(.failure(error))
        }
    }

    // MARK: - MULTIPART BODY BUILDER
    private func createMultipartBody(
        parameters: [String: Any],
        boundary: String
    ) -> Data {

        var body = Data()

        for (key, value) in parameters {

            if let image = value as? UIImage,
               let imageData = image.jpegData(compressionQuality: 0.9) {

                body.append("--\(boundary)\r\n".data(using: .utf8)!)
                body.append(
                    "Content-Disposition: form-data; name=\"\(key)\"; filename=\"\(dynamicId)_\(key).jpg\"\r\n"
                        .data(using: .utf8)!
                )
                body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
                body.append(imageData)
                body.append("\r\n".data(using: .utf8)!)

            } else {
                body.append("--\(boundary)\r\n".data(using: .utf8)!)
                body.append(
                    "Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n"
                        .data(using: .utf8)!
                )
                body.append("\(value)\r\n".data(using: .utf8)!)
            }
        }

        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        return body
    }
}

