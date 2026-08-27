import SwiftUI

struct ContentView: View {
    @State private var colourName: String = "Detecting..."
    @State private var detectedColor: Color = .gray

    var body: some View {
        ZStack {
            CameraView(colourName: $colourName, detectedColor: $detectedColor)
                .edgesIgnoringSafeArea(.all)

            Circle()
                .strokeBorder(Color.white, lineWidth: 3)
                .frame(width: 60, height: 60)

            VStack {
                Spacer()
                RoundedRectangle(cornerRadius: 20)
                    .fill(detectedColor)
                    .frame(height: 120)
                    .overlay(
                        Text(colourName)
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.white)
                    )
                    .padding()
            }
        }
    }
}
