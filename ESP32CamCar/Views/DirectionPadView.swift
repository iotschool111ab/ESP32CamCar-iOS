import SwiftUI

struct DirectionPadView: View {
    let apiService: CarAPIService

    private let buttonSize: CGFloat = 70

    var body: some View {
        VStack(spacing: 4) {
            directionButton(label: "arrow.up", action: apiService.moveForward)

            HStack(spacing: 4) {
                directionButton(label: "arrow.left", action: apiService.turnLeft)
                directionButton(label: "stop.fill", action: apiService.stop, isStop: true)
                directionButton(label: "arrow.right", action: apiService.turnRight)
            }

            directionButton(label: "arrow.down", action: apiService.moveBackward)
        }
    }

    private func directionButton(label: String, action: @escaping () -> Void, isStop: Bool = false) -> some View {
        Image(systemName: label)
            .font(.title2)
            .fontWeight(.bold)
            .frame(width: buttonSize, height: buttonSize)
            .background(isStop ? Color.red.opacity(0.8) : Color.blue.opacity(0.7))
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .onLongPressGesture(minimumDuration: .infinity, pressing: { pressing in
                if pressing {
                    action()
                } else {
                    apiService.stop()
                }
            }, perform: {})
    }
}
