import Foundation
import UIKit

class CarAPIService {
    let baseURL: String

    private let session: URLSession = {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 3
        config.timeoutIntervalForResource = 5
        return URLSession(configuration: config)
    }()

    init(baseURL: String) {
        self.baseURL = baseURL
    }

    // MARK: - Fire-and-forget command

    func sendCommand(endpoint: String) {
        guard let url = URL(string: "\(baseURL)\(endpoint)") else { return }
        session.dataTask(with: url).resume()
    }

    // MARK: - Direction control (1=forward, 2=left, 3=stop, 4=right, 5=backward)

    func moveForward()  { sendCommand(endpoint: "/car?value=1") }
    func turnLeft()     { sendCommand(endpoint: "/car?value=2") }
    func stop()         { sendCommand(endpoint: "/car?value=3") }
    func turnRight()    { sendCommand(endpoint: "/car?value=4") }
    func moveBackward() { sendCommand(endpoint: "/car?value=5") }

    // MARK: - Speed (50-255)

    func setSpeed(_ value: Int) {
        let clamped = max(50, min(255, value))
        sendCommand(endpoint: "/speed?value=\(clamped)")
    }

    // MARK: - Servo (300-700, center=487)

    func setServo(_ value: Int) {
        let clamped = max(300, min(700, value))
        sendCommand(endpoint: "/servo?turn=on&value=\(clamped)")
    }

    // MARK: - Light

    func setLight(on: Bool, brightness: Int = 100) {
        let sw = on ? "on" : "off"
        let clamped = max(0, min(255, brightness))
        sendCommand(endpoint: "/light?sw=\(sw)&value=\(clamped)")
    }

    // MARK: - Image fetch

    func fetchImage(highRes: Bool, completion: @escaping (UIImage?) -> Void) {
        let path = highRes ? "/cam-hi.jpg" : "/cam-lo.jpg"
        guard let url = URL(string: "\(baseURL)\(path)") else {
            completion(nil)
            return
        }
        session.dataTask(with: url) { data, _, _ in
            if let data = data, let image = UIImage(data: data) {
                completion(image)
            } else {
                completion(nil)
            }
        }.resume()
    }

    // MARK: - Connection test

    func testConnection(completion: @escaping (Bool) -> Void) {
        guard let url = URL(string: "\(baseURL)/cam-lo.jpg") else {
            completion(false)
            return
        }
        session.dataTask(with: url) { data, response, error in
            if let http = response as? HTTPURLResponse, http.statusCode == 200, data != nil {
                completion(true)
            } else {
                completion(false)
            }
        }.resume()
    }
}
