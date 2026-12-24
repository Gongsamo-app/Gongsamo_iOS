import CoreImage
import UIKit

final class GlowView: UIImageView {

    let contentPadding: CGFloat

    init(size: CGSize, cornerRadius: CGFloat, color: UIColor, blurRadius: CGFloat) {
        contentPadding = ceil(blurRadius * 3)
        super.init(frame: .zero)
        image = Self.makeImage(size: size, padding: contentPadding, cornerRadius: cornerRadius, color: color, blurRadius: blurRadius)
        isUserInteractionEnabled = false
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private static func makeImage(size: CGSize, padding: CGFloat, cornerRadius: CGFloat, color: UIColor, blurRadius: CGFloat) -> UIImage? {
        let canvas = CGSize(width: size.width + padding * 2, height: size.height + padding * 2)
        let shape = UIGraphicsImageRenderer(size: canvas).image { _ in
            color.setFill()
            let rect = CGRect(origin: CGPoint(x: padding, y: padding), size: size)
            UIBezierPath(roundedRect: rect, cornerRadius: cornerRadius).fill()
        }

        guard let input = CIImage(image: shape),
              let blur = CIFilter(name: "CIGaussianBlur", parameters: [
                  kCIInputImageKey: input.clampedToExtent(),
                  kCIInputRadiusKey: blurRadius
              ]),
              let output = blur.outputImage?.cropped(to: input.extent),
              let cgImage = CIContext().createCGImage(output, from: output.extent)
        else {
            return shape
        }

        return UIImage(cgImage: cgImage, scale: shape.scale, orientation: .up)
    }
}
