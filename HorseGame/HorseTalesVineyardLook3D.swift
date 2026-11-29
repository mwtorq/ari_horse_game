import SceneKit
import UIKit

/// Soft HT vineyard accents at orchard edge — vine rows, posts, grapes, press, barrels, trellis.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesVineyardLook3D {

    static func applyAll(on root: SCNNode) {
        addVineRows(on: root)
        addEndPosts(on: root)
        addGrapeClusters(on: root)
        addWinePress(on: root)
        addBarrelStack(on: root)
        addTrellisArch(on: root)
        addCrushPad(on: root)
        addVineyardSign(on: root)
        polishVineyardMaterials(on: root)
    }

    // MARK: - Vine rows

    /// Soft vine rows on wires.
    private static func addVineRows(on root: SCNNode) {
        if root.childNode(withName: "htVineRows", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVineRows"
        let p = WorldCoords3D.place(.orchard)
        for row in 0..<4 {
            let vines = GeometryKit3D.vineRow(length: 8)
            vines.position = SCNVector3(p.x - 4.0, 0, p.z - 6.0 - Float(row) * 2.2)
            group.addChildNode(vines)
        }
        root.addChildNode(group)
    }

    // MARK: - End posts

    /// Soft row-end posts with guy wires.
    private static func addEndPosts(on root: SCNNode) {
        if root.childNode(withName: "htVineEnds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVineEnds"
        let p = WorldCoords3D.place(.orchard)
        for row in 0..<4 {
            for xSign: Float in [-1, 1] {
                let post = GeometryKit3D.vineEndPost()
                post.position = SCNVector3(
                    p.x - 4.0 + xSign * 4.2,
                    0,
                    p.z - 6.0 - Float(row) * 2.2
                )
                group.addChildNode(post)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Grapes

    /// Soft grape cluster accents on vines.
    private static func addGrapeClusters(on root: SCNNode) {
        if root.childNode(withName: "htGrapeClusters", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrapeClusters"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<12 {
            let cluster = GeometryKit3D.grapeCluster()
            cluster.position = SCNVector3(
                p.x - 6.0 + Float(i % 6) * 1.4,
                0.9,
                p.z - 6.5 - Float(i / 6) * 2.2
            )
            group.addChildNode(cluster)
        }
        root.addChildNode(group)
    }

    // MARK: - Wine press

    /// Soft basket wine press.
    private static func addWinePress(on root: SCNNode) {
        if root.childNode(withName: "htWinePress", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWinePress"
        let p = WorldCoords3D.place(.orchard)
        let press = GeometryKit3D.winePress()
        press.position = SCNVector3(p.x - 8.0, 0, p.z - 4.0)
        group.addChildNode(press)
        root.addChildNode(group)
    }

    // MARK: - Barrels

    /// Soft barrel stack beside press.
    private static func addBarrelStack(on root: SCNNode) {
        if root.childNode(withName: "htWineBarrels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWineBarrels"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let barrel = GeometryKit3D.wineBarrel()
            barrel.position = SCNVector3(
                p.x - 9.5 + Float(i % 2) * 0.9,
                Float(i / 2) * 0.7,
                p.z - 3.5
            )
            group.addChildNode(barrel)
        }
        root.addChildNode(group)
    }

    // MARK: - Trellis

    /// Soft entry trellis arch.
    private static func addTrellisArch(on root: SCNNode) {
        if root.childNode(withName: "htVineTrellis", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVineTrellis"
        let p = WorldCoords3D.place(.orchard)
        let arch = GeometryKit3D.trellisArch()
        arch.position = SCNVector3(p.x - 4.0, 0, p.z - 3.0)
        group.addChildNode(arch)
        root.addChildNode(group)
    }

    // MARK: - Crush pad

    /// Soft crush-pad deck.
    private static func addCrushPad(on root: SCNNode) {
        if root.childNode(withName: "htCrushPad", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrushPad"
        let p = WorldCoords3D.place(.orchard)
        let pad = SCNNode(geometry: SCNPlane(width: 3.5, height: 2.5))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.driveApron
        m.roughness.contents = NSNumber(value: 0.95)
        pad.geometry?.firstMaterial = m
        pad.eulerAngles.x = -.pi / 2
        pad.position = SCNVector3(p.x - 8.0, 0.02, p.z - 4.5)
        pad.castsShadow = false
        pad.name = "htCrushPadPlane"
        group.addChildNode(pad)
        root.addChildNode(group)
    }

    // MARK: - Sign

    /// Soft vineyard row sign.
    private static func addVineyardSign(on root: SCNNode) {
        if root.childNode(withName: "htVineSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVineSign"
        let p = WorldCoords3D.place(.orchard)
        let sign = GeometryKit3D.hangingMarketSign(index: 1)
        sign.position = SCNVector3(p.x - 2.0, 1.4, p.z - 3.2)
        group.addChildNode(sign)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft foliage vines + dry wood — bright HT greens, ranch neutrals.
    private static func polishVineyardMaterials(on root: SCNNode) {
        let names = [
            "htVineRows", "htVineEnds", "htGrapeClusters", "htWinePress",
            "htWineBarrels", "htVineTrellis", "htCrushPad", "htVineSign",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("grape") || n.contains("foliage") || n.contains("vine") {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("barrel") || n.contains("press") {
                        mat.roughness.contents = NSNumber(value: 0.85)
                        mat.metalness.contents = NSNumber(value: 0.05)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
