import UIKit
import AVFoundation

class ColourDetector: NSObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    var onColourDetected: ((String, UIColor) -> Void)?
    private let session = AVCaptureSession()
    private let output = AVCaptureVideoDataOutput()
    var previewLayer: AVCaptureVideoPreviewLayer?

    func start() {
        session.sessionPreset = .high

        guard let device = AVCaptureDevice.default(for: .video),
              let input = try? AVCaptureDeviceInput(device: device) else { return }

        session.addInput(input)

        output.setSampleBufferDelegate(self, queue: DispatchQueue(label: "videoQueue"))
        output.alwaysDiscardsLateVideoFrames = true
        session.addOutput(output)

        previewLayer = AVCaptureVideoPreviewLayer(session: session)
        previewLayer?.videoGravity = .resizeAspectFill

        DispatchQueue.global(qos: .background).async {
            self.session.startRunning()
        }
    }

    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard let imageBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }

        CVPixelBufferLockBaseAddress(imageBuffer, .readOnly)
        let width = CVPixelBufferGetWidth(imageBuffer)
        let height = CVPixelBufferGetHeight(imageBuffer)
        let baseAddress = CVPixelBufferGetBaseAddress(imageBuffer)

        let cx = width / 2
        let cy = height / 2
        let bytesPerRow = CVPixelBufferGetBytesPerRow(imageBuffer)
        let byteOffset = cy * bytesPerRow + cx * 4

        if let ptr = baseAddress?.advanced(by: byteOffset).assumingMemoryBound(to: UInt8.self) {
            let b = CGFloat(ptr[0]) / 255
            let g = CGFloat(ptr[1]) / 255
            let r = CGFloat(ptr[2]) / 255
            let color = UIColor(red: r, green: g, blue: b, alpha: 1)
            let name = ColourNamer.name(r: r, g: g, b: b)

            DispatchQueue.main.async {
                self.onColourDetected?(name, color)
            }
        }

        CVPixelBufferUnlockBaseAddress(imageBuffer, .readOnly)
    }
}
