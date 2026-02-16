import Foundation

enum ConnectionMode: String, CaseIterable {
    case ap = "AP"
    case wifi = "WIFI"
}

struct CarConnection {
    static let defaultAPIP = "192.168.100.1"

    var mode: ConnectionMode
    var ipAddress: String

    var baseURL: String {
        "http://\(ipAddress)"
    }

    init(mode: ConnectionMode = .ap, ipAddress: String = defaultAPIP) {
        self.mode = mode
        self.ipAddress = ipAddress
    }
}
