import SwiftUI
import AVFoundation

struct CameraView: UIViewRepresentable {
    let pixelBuffer: CVPixelBuffer?
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        guard let pixelBuffer = pixelBuffer else { return }
        
        // Convert pixel buffer to UIImage
        let ciImage = CIImage(cvPixelBuffer: pixelBuffer)
        let ciContext = CIContext()
        
        guard let cgImage = ciContext.createCGImage(ciImage, from: ciImage.extent) else {
            return
        }
        
        let image = UIImage(cgImage: cgImage)
        
        // Update the view's layer contents
        DispatchQueue.main.async {
            let imageView: UIImageView
            if let existingImageView = uiView.subviews.first as? UIImageView {
                imageView = existingImageView
            } else {
                imageView = UIImageView()
                imageView.contentMode = .scaleAspectFit
                imageView.frame = uiView.bounds
                imageView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
                uiView.addSubview(imageView)
            }
            imageView.image = image
        }
    }
}

