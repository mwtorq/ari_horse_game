import SceneKit
import UIKit

/// Storyboard coat read helpers — dapples, blaze, socks, soft muscle shade.
/// Applied as look overlays so densify can keep owning Horse3DNode geometry.
enum HorseTalesCoatMaps3D {

    /// Soft dapple grey / paint patches — painterly, not noisy photo grain.
    static func dappleOverlay(base: UIColor, light: UIColor) -> UIImage {
        TextureFactory3D.image(size: 512) { c, s in
            c.setFillColor(base.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            for _ in 0..<70 {
                TextureFactory3D.softBlob(
                    c,
                    x: CGFloat.random(in: 0...s),
                    y: CGFloat.random(in: 0...s),
                    rx: CGFloat.random(in: 8...28),
                    ry: CGFloat.random(in: 6...22),
                    color: light.withAlphaComponent(CGFloat.random(in: 0.18...0.42))
                )
            }
            // Cool soft muscle pockets
            for _ in 0..<20 {
                TextureFactory3D.softBlob(
                    c,
                    x: CGFloat.random(in: 0...s),
                    y: CGFloat.random(in: s * 0.45...s),
                    rx: CGFloat.random(in: 16...40),
                    ry: CGFloat.random(in: 10...26),
                    color: UIColor(red: 0.15, green: 0.18, blue: 0.28, alpha: 0.12)
                )
            }
        }
    }

    /// Soft facial blaze card (white stripe) — English/western storyboard mark.
    static func blazeMask() -> UIImage {
        let size = 256
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size), format: format)
        return renderer.image { ctx in
            let c = ctx.cgContext
            c.clear(CGRect(x: 0, y: 0, width: size, height: size))
            let s = CGFloat(size)
            TextureFactory3D.softBlob(
                c, x: s * 0.5, y: s * 0.42,
                rx: s * 0.12, ry: s * 0.38,
                color: UIColor(white: 0.96, alpha: 0.92)
            )
            TextureFactory3D.softBlob(
                c, x: s * 0.5, y: s * 0.18,
                rx: s * 0.16, ry: s * 0.12,
                color: UIColor(white: 0.97, alpha: 0.85)
            )
        }
    }

    /// Soft sock band for bay/palomino points — clean HT lower-leg read.
    static func sockBand(white: Bool) -> UIImage {
        TextureFactory3D.image(size: 128) { c, s in
            let fill = white
                ? UIColor(red: 0.94, green: 0.93, blue: 0.90, alpha: 1)
                : UIColor(red: 0.10, green: 0.08, blue: 0.07, alpha: 1)
            c.setFillColor(fill.cgColor)
            c.fill(CGRect(x: 0, y: 0, width: s, height: s))
            TextureFactory3D.softBlob(
                c, x: s * 0.5, y: s * 0.15,
                rx: s * 0.55, ry: s * 0.2,
                color: UIColor(white: white ? 0.2 : 0.35, alpha: 0.18)
            )
        }
    }

    /// Apply soft coat multiply + optional dapple for white/grey read without rebinding baked USDZ albedo.
    static func polishCoat(on horse: SCNNode, coat: MorganCoat) {
        let colors = RanchPalette.coat(coat)
        let wantsDapple = coat == .white || coat == .tan || coat == .palomino
        let dapple = wantsDapple
            ? dappleOverlay(
                base: colors.body,
                light: coat == .white
                    ? UIColor(red: 0.78, green: 0.78, blue: 0.80, alpha: 1)
                    : UIColor(red: 0.96, green: 0.92, blue: 0.82, alpha: 1)
            )
            : nil
        let authoredAlbedo = BundledModel3D.morganAlbedo
        let authoredHair = BundledModel3D.morganHair

        horse.enumerateChildNodes { node, _ in
            let name = (node.name ?? "").lowercased()
            guard let geo = node.geometry else { return }
            if name.contains("mane") || name.contains("tail") || name.contains("crest") || name.contains("hair") {
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.84)
                    mat.metalness.contents = NSNumber(value: 0.0)
                    mat.lightingModel = .lambert
                    if let authoredHair, mat.diffuse.contents == nil || mat.diffuse.contents is UIColor {
                        mat.diffuse.contents = authoredHair
                    }
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = colors.mane
                    }
                }
                return
            }
            if name.contains("eye") { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                mat.roughness.contents = NSNumber(value: 0.90)
                mat.metalness.contents = NSNumber(value: 0.0)
                mat.fresnelExponent = 0.45
                // Prefer repo morgan_albedo when node lost its map (OBJ flat fallback)
                if let authoredAlbedo, mat.diffuse.contents is UIColor || mat.diffuse.contents == nil {
                    mat.diffuse.contents = authoredAlbedo
                    mat.multiply.contents = colors.body.withAlphaComponent(0.55)
                } else if let dapple, mat.multiply.contents == nil {
                    mat.multiply.contents = dapple
                } else if mat.multiply.contents == nil {
                    mat.multiply.contents = UIColor(red: 0.97, green: 0.96, blue: 0.93, alpha: 1)
                }
            }
        }

        // Soft blaze accent card on head for bay / white / palomino storyboard marks
        if coat == .bay || coat == .white || coat == .palomino || coat == .tan {
            ensureBlazeAccent(on: horse)
        }
        if colors.socks {
            ensureSockAccents(on: horse, white: true)
        } else if coat == .bay || coat == .black {
            ensureSockAccents(on: horse, white: false)
        }
    }

    private static func ensureBlazeAccent(on horse: SCNNode) {
        if horse.childNode(withName: "htBlazeAccent", recursively: true) != nil { return }
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = blazeMask()
        mat.transparent.contents = blazeMask()
        mat.transparencyMode = .aOne
        mat.writesToDepthBuffer = false
        mat.isDoubleSided = true
        let card = SCNNode(geometry: SCNPlane(width: 0.12, height: 0.28))
        card.geometry?.firstMaterial = mat
        card.name = "htBlazeAccent"
        card.renderingOrder = 3
        // Approximate head front — refined when densify seat/head anchors move
        let (bmin, bmax) = horse.boundingBox
        let sx = max(0.001, bmax.x - bmin.x)
        card.position = SCNVector3(bmin.x + sx * 0.88, bmin.y + (bmax.y - bmin.y) * 0.72, 0)
        card.eulerAngles.y = .pi / 2
        horse.addChildNode(card)
    }

    private static func ensureSockAccents(on horse: SCNNode, white: Bool) {
        if horse.childNode(withName: "htSockAccents", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSockAccents"
        let img = sockBand(white: white)
        let mat = Materials3D.matte(white ? UIColor(white: 0.94, alpha: 1) : UIColor(white: 0.1, alpha: 1), roughness: 0.92, map: img)
        let (bmin, bmax) = horse.boundingBox
        let midY = bmin.y + (bmax.y - bmin.y) * 0.12
        let zSpan = (bmax.z - bmin.z) * 0.22
        let xFront = bmin.x + (bmax.x - bmin.x) * 0.72
        let xBack = bmin.x + (bmax.x - bmin.x) * 0.28
        for (x, z) in [(xFront, zSpan), (xFront, -zSpan), (xBack, zSpan), (xBack, -zSpan)] {
            let band = SCNNode(geometry: SCNCylinder(radius: 0.045, height: 0.14))
            band.geometry?.firstMaterial = mat
            band.position = SCNVector3(x, midY, z)
            band.castsShadow = false
            group.addChildNode(band)
        }
        horse.addChildNode(group)
    }
}
