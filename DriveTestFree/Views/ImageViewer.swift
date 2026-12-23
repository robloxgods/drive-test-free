import SwiftUI

/// The Expandable Images setting.
enum ExpandableImages {
    static let key = "expandableImages"
    static let isOnDefault = false
}

private struct ExpandImageKey: EnvironmentKey {
    static let defaultValue: (Question.Picture) -> Void = { _ in }
}

extension EnvironmentValues {
    /// Shows a picture over the whole app, from anywhere below RootView.
    var expandImage: (Question.Picture) -> Void {
        get { self[ExpandImageKey.self] }
        set { self[ExpandImageKey.self] = newValue }
    }
}

/// One picture filling the screen. Pinch to zoom, drag to move around, double-tap to zoom in or out.
struct ImageViewer: View {
    let picture: Question.Picture
    let close: () -> Void

    var body: some View {
        // The background is the card's, so white-edged and black signs both stand out.
        #if os(iOS)
        ZoomableImage(picture: picture, close: close)
            .ignoresSafeArea()
            .background(Color.panel.ignoresSafeArea())
        #else
        ZoomableImage(picture: picture)
            .background(Color.panel)
            .overlay(alignment: .topTrailing) {
                Button(action: close) {
                    Image(systemName: "xmark").font(.system(size: 17, weight: .bold)).foregroundStyle(Color.primary)
                        .frame(width: 44, height: 44)
                        .background(Color.page, in: Circle())
                        .overlay(Circle().strokeBorder(Color.hairline, lineWidth: 1))
                        .contentShape(Circle())
                }
                .buttonStyle(.plain).keyboardShortcut(.cancelAction)
                .accessibilityLabel("Close image").help("Close image")
                .padding(16)
            }
        #endif
    }
}

private enum Zoom {
    static let range: ClosedRange<CGFloat> = 1...6
    static let doubleTap: CGFloat = 3

    /// The largest size with the picture's shape that fits, with a little space around it.
    static func fit(_ image: CGSize, in space: CGSize) -> CGSize {
        let room = CGSize(width: max(space.width - 32, 1), height: max(space.height - 32, 1))
        let scale = min(room.width / max(image.width, 1), room.height / max(image.height, 1))
        return CGSize(width: image.width * scale, height: image.height * scale)
    }
}

#if os(iOS)
private struct ZoomableImage: UIViewRepresentable {
    let picture: Question.Picture
    let close: () -> Void

    /// The close button is a UIKit one too: after a pinch, a SwiftUI button on top ignores the first tap.
    func makeUIView(context: Context) -> UIView {
        let page = UIView()
        let zoom = ZoomView(picture)
        zoom.frame = page.bounds
        zoom.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        page.addSubview(zoom)

        let button = CloseButton(primaryAction: UIAction { _ in Haptics.tap(); close() })
        button.translatesAutoresizingMaskIntoConstraints = false
        page.addSubview(button)
        NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: page.safeAreaLayoutGuide.topAnchor, constant: 16),
            button.trailingAnchor.constraint(equalTo: page.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            button.widthAnchor.constraint(equalToConstant: 44),
            button.heightAnchor.constraint(equalToConstant: 44),
        ])
        return page
    }

    func updateUIView(_ view: UIView, context: Context) {}
}

/// The X is drawn here rather than set as the button's image, because on an older
/// version of iPadOS the image didn't show in dark mode.
private final class CloseButton: UIButton {
    private let cross = CAShapeLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(Color.page)
        layer.cornerRadius = 22
        layer.borderWidth = 1
        cross.fillColor = nil
        cross.lineWidth = 2.8
        cross.lineCap = .round
        layer.addSublayer(cross)
        accessibilityLabel = "Close image"
        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (button: CloseButton, _) in button.setNeedsLayout() }
    }

    required init?(coder: NSCoder) { nil }

    override var isHighlighted: Bool { didSet { cross.opacity = isHighlighted ? 0.4 : 1 } }

    override func layoutSubviews() {
        super.layoutSubviews()
        let arm = bounds.insetBy(dx: bounds.width / 2 - 7.2, dy: bounds.height / 2 - 7.2)
        let path = UIBezierPath()
        path.move(to: CGPoint(x: arm.minX, y: arm.minY))
        path.addLine(to: CGPoint(x: arm.maxX, y: arm.maxY))
        path.move(to: CGPoint(x: arm.maxX, y: arm.minY))
        path.addLine(to: CGPoint(x: arm.minX, y: arm.maxY))
        cross.path = path.cgPath
        // Set here because a layer's colours don't follow light and dark mode by themselves.
        cross.strokeColor = UIColor.label.resolvedColor(with: traitCollection).cgColor
        layer.borderColor = UIColor(Color.hairline).resolvedColor(with: traitCollection).cgColor
    }
}

private final class ZoomView: UIScrollView, UIScrollViewDelegate {
    private let picture: UIImageView
    private var laidOut = CGSize.zero

    init(_ source: Question.Picture) {
        picture = UIImageView(image: UIImage(named: source.name))
        super.init(frame: .zero)
        picture.isAccessibilityElement = true
        picture.accessibilityLabel = source.description
        addSubview(picture)
        delegate = self
        minimumZoomScale = Zoom.range.lowerBound
        maximumZoomScale = Zoom.range.upperBound
        showsVerticalScrollIndicator = false
        showsHorizontalScrollIndicator = false
        contentInsetAdjustmentBehavior = .never
        let twice = UITapGestureRecognizer(target: self, action: #selector(doubleTapped))
        twice.numberOfTapsRequired = 2
        addGestureRecognizer(twice)
    }

    required init?(coder: NSCoder) { nil }

    override func layoutSubviews() {
        super.layoutSubviews()
        if bounds.size != laidOut {
            // First shown, or the device was turned: start again with the whole picture showing.
            laidOut = bounds.size
            zoomScale = 1
            picture.frame = CGRect(origin: .zero, size: Zoom.fit(picture.image?.size ?? .zero, in: bounds.size))
            contentSize = picture.frame.size
        }
        // Keep the picture in the middle while it is smaller than the screen.
        picture.frame.origin = CGPoint(x: max(0, (bounds.width - picture.frame.width) / 2),
                                       y: max(0, (bounds.height - picture.frame.height) / 2))
    }

    func viewForZooming(in scrollView: UIScrollView) -> UIView? { picture }

    @objc private func doubleTapped(_ tap: UITapGestureRecognizer) {
        if zoomScale > 1.01 { setZoomScale(1, animated: true); return }
        let point = tap.location(in: picture)
        let size = CGSize(width: bounds.width / Zoom.doubleTap, height: bounds.height / Zoom.doubleTap)
        zoom(to: CGRect(x: point.x - size.width / 2, y: point.y - size.height / 2, width: size.width, height: size.height), animated: true)
    }
}
#else
private struct ZoomableImage: NSViewRepresentable {
    let picture: Question.Picture

    func makeNSView(context: Context) -> ZoomView { ZoomView(picture) }
    func updateNSView(_ view: ZoomView, context: Context) {}
}

private final class ZoomView: NSScrollView {
    /// Keeps the picture in the middle while it is smaller than the window.
    private final class CenteredClipView: NSClipView {
        override func constrainBoundsRect(_ proposed: NSRect) -> NSRect {
            var rect = super.constrainBoundsRect(proposed)
            guard let document = documentView?.frame else { return rect }
            if rect.width > document.width { rect.origin.x = document.midX - rect.width / 2 }
            if rect.height > document.height { rect.origin.y = document.midY - rect.height / 2 }
            return rect
        }
    }

    private let picture = NSImageView()
    private var laidOut = CGSize.zero

    init(_ source: Question.Picture) {
        super.init(frame: .zero)
        let clip = CenteredClipView()
        clip.drawsBackground = false
        contentView = clip
        drawsBackground = false
        picture.image = NSImage(named: source.name)
        picture.imageScaling = .scaleProportionallyUpOrDown
        picture.setAccessibilityLabel(source.description)
        documentView = picture
        automaticallyAdjustsContentInsets = false
        allowsMagnification = true
        minMagnification = Zoom.range.lowerBound
        maxMagnification = Zoom.range.upperBound
        let twice = NSClickGestureRecognizer(target: self, action: #selector(doubleClicked))
        twice.numberOfClicksRequired = 2
        addGestureRecognizer(twice)
        addGestureRecognizer(NSPanGestureRecognizer(target: self, action: #selector(dragged)))
    }

    required init?(coder: NSCoder) { nil }

    override func layout() {
        super.layout()
        guard bounds.size != laidOut else { return }
        laidOut = bounds.size
        magnification = 1
        picture.frame = CGRect(origin: .zero, size: Zoom.fit(picture.image?.size ?? .zero, in: bounds.size))
        contentView.scroll(to: contentView.constrainBoundsRect(CGRect(origin: .zero, size: contentView.bounds.size)).origin)
        reflectScrolledClipView(contentView)
    }

    @objc private func doubleClicked(_ click: NSClickGestureRecognizer) {
        let point = click.location(in: picture)
        animator().setMagnification(magnification > 1.01 ? 1 : Zoom.doubleTap, centeredAt: point)
    }

    /// For a mouse, which can't scroll sideways as easily as a trackpad.
    @objc private func dragged(_ pan: NSPanGestureRecognizer) {
        let move = pan.translation(in: contentView)
        pan.setTranslation(.zero, in: contentView)
        var bounds = contentView.bounds
        bounds.origin.x -= move.x
        bounds.origin.y -= move.y
        contentView.scroll(to: contentView.constrainBoundsRect(bounds).origin)
        reflectScrolledClipView(contentView)
    }
}
#endif
