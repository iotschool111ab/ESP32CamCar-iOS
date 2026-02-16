import SwiftUI

struct ConnectionView: View {
    @AppStorage("connectionMode") private var modeRaw = ConnectionMode.ap.rawValue
    @AppStorage("wifiIP") private var wifiIP = ""

    @State private var isTesting = false
    @State private var showError = false
    @State private var navigateToControl = false
    @State private var connectedService: CarAPIService?

    private var selectedMode: ConnectionMode {
        ConnectionMode(rawValue: modeRaw) ?? .ap
    }

    private var currentIP: String {
        selectedMode == .ap ? CarConnection.defaultAPIP : wifiIP
    }

    var body: some View {
        Form {
            Section("連線模式") {
                Picker("模式", selection: $modeRaw) {
                    ForEach(ConnectionMode.allCases, id: \.rawValue) { mode in
                        Text(mode.rawValue).tag(mode.rawValue)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("IP 位址") {
                if selectedMode == .ap {
                    HStack {
                        Text("IP")
                        Spacer()
                        Text(CarConnection.defaultAPIP)
                            .foregroundStyle(.secondary)
                    }
                    Text("請先連接 winmarkAP WiFi 熱點")
                        .font(.caption)
                        .foregroundStyle(.orange)
                } else {
                    TextField("輸入 ESP32-CAM IP", text: $wifiIP)
                        .keyboardType(.decimalPad)
                        .autocorrectionDisabled()
                }
            }

            Section {
                Button {
                    testAndConnect()
                } label: {
                    HStack {
                        Spacer()
                        if isTesting {
                            ProgressView()
                                .padding(.trailing, 8)
                        }
                        Text(isTesting ? "連線測試中..." : "連線")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                }
                .disabled(isTesting || (selectedMode == .wifi && wifiIP.isEmpty))
            }
        }
        .navigationTitle("ESP32-CAM 影像車")
        .navigationDestination(isPresented: $navigateToControl) {
            if let service = connectedService {
                ControlView(apiService: service, ipAddress: currentIP)
            }
        }
        .alert("連線失敗", isPresented: $showError) {
            Button("確定", role: .cancel) {}
        } message: {
            Text("無法連線到 \(currentIP)，請確認 WiFi 連線及 IP 位址是否正確。")
        }
    }

    private func testAndConnect() {
        let ip = currentIP
        guard !ip.isEmpty else { return }

        let connection = CarConnection(mode: selectedMode, ipAddress: ip)
        let service = CarAPIService(baseURL: connection.baseURL)

        isTesting = true
        service.testConnection { success in
            DispatchQueue.main.async {
                isTesting = false
                if success {
                    connectedService = service
                    navigateToControl = true
                } else {
                    showError = true
                }
            }
        }
    }
}
