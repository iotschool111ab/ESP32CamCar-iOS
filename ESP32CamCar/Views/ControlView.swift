import SwiftUI

struct ControlView: View {
    let apiService: CarAPIService
    let ipAddress: String

    @State private var speed: Double = 255
    @State private var servoValue: Double = 487
    @State private var lightOn = false
    @State private var lightBrightness: Double = 100
    @State private var highRes = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Live camera feed
                MJPEGImageView(apiService: apiService, highRes: $highRes)
                    .padding(.horizontal)

                // Resolution toggle
                HStack {
                    Text("解析度")
                        .font(.subheadline)
                    Picker("解析度", selection: $highRes) {
                        Text("低 320×240").tag(false)
                        Text("高 800×600").tag(true)
                    }
                    .pickerStyle(.segmented)
                }
                .padding(.horizontal)

                Divider()

                // Speed slider
                VStack(alignment: .leading, spacing: 4) {
                    Text("速度: \(Int(speed))")
                        .font(.subheadline)
                    Slider(value: $speed, in: 50...255, step: 1) {
                        Text("速度")
                    }
                    .onChange(of: speed) {
                        apiService.setSpeed(Int(speed))
                    }
                }
                .padding(.horizontal)

                // Servo slider
                VStack(alignment: .leading, spacing: 4) {
                    Text("伺服馬達: \(Int(servoValue))")
                        .font(.subheadline)
                    Slider(value: $servoValue, in: 300...700, step: 1) {
                        Text("伺服馬達")
                    }
                    .onChange(of: servoValue) {
                        apiService.setServo(Int(servoValue))
                        // Turn off light when adjusting servo (save power, same as original app)
                        if lightOn {
                            lightOn = false
                            apiService.setLight(on: false)
                        }
                    }
                }
                .padding(.horizontal)

                Divider()

                // Direction pad + light control
                HStack(alignment: .center, spacing: 24) {
                    DirectionPadView(apiService: apiService)

                    VStack(spacing: 12) {
                        // Light toggle
                        Button {
                            lightOn.toggle()
                            apiService.setLight(on: lightOn, brightness: Int(lightBrightness))
                        } label: {
                            VStack(spacing: 4) {
                                Image(systemName: lightOn ? "flashlight.on.fill" : "flashlight.off.fill")
                                    .font(.title)
                                Text(lightOn ? "關燈" : "開燈")
                                    .font(.caption)
                            }
                            .frame(width: 70, height: 70)
                            .background(lightOn ? Color.yellow.opacity(0.7) : Color.gray.opacity(0.3))
                            .foregroundStyle(lightOn ? .black : .primary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }

                        // Brightness slider (vertical-ish)
                        VStack(spacing: 2) {
                            Text("亮度")
                                .font(.caption2)
                            Text("\(Int(lightBrightness))")
                                .font(.caption)
                            Slider(value: $lightBrightness, in: 0...255, step: 1)
                                .frame(width: 80)
                                .onChange(of: lightBrightness) {
                                    if lightOn {
                                        apiService.setLight(on: true, brightness: Int(lightBrightness))
                                    }
                                }
                        }
                    }
                }
                .padding(.horizontal)

                Spacer(minLength: 20)
            }
            .padding(.top, 8)
        }
        .navigationTitle("控制面板")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Text(ipAddress)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .onAppear {
            apiService.setSpeed(Int(speed))
        }
    }
}
