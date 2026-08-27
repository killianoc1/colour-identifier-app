import UIKit
import SwiftUI
import AVFoundation

class CameraUIView: UIView {
    var previewLayer: AVCaptureVideoPreviewLayer?

    override func layoutSubviews() {
        super.layoutSubviews()
        previewLayer?.frame = self.bounds
    }
}

struct CameraView: UIViewRepresentable {
    @Binding var colourName: String
    @Binding var detectedColor: Color

    func makeUIView(context: Context) -> CameraUIView {
        let view = CameraUIView()
        let detector = context.coordinator.detector

        detector.onColourDetected = { name, uiColor in
            colourName = name
            detectedColor = Color(uiColor)
        }

        detector.start()

        if let layer = detector.previewLayer {
            view.layer.addSublayer(layer)
            view.previewLayer = layer
        }

        return view
    }

    func updateUIView(_ uiView: CameraUIView, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    class Coordinator {
        let detector = ColourDetector()
    }
}
