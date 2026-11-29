import SceneKit
import UIKit

/// Soft HT ranch chapel accents near town — nave, steeple, pews, stained glass, bell, path.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesChapelLook3D {

    static func applyAll(on root: SCNNode) {
        addChapelNave(on: root)
        addSteeple(on: root)
        addPews(on: root)
        addStainedGlass(on: root)
        addChapelBell(on: root)
        addApproachPath(on: root)
        addFlowerBeds(on: root)
        addNoticeBoard(on: root)
        polishChapelMaterials(on: root)
    }

    // MARK: - Nave

    /// Soft chapel nave body.
    private static func addChapelNave(on root: SCNNode) {
        if root.childNode(withName: "htChapelNave", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChapelNave"
        let p = WorldCoords3D.place(.townPlaza)
        let nave = GeometryKit3D.chapelNave()
        nave.position = SCNVector3(p.x + 10.0, 0, p.z - 8.0)
        group.addChildNode(nave)
        root.addChildNode(group)
    }

    // MARK: - Steeple

    /// Soft steeple.
    private static func addSteeple(on root: SCNNode) {
        if root.childNode(withName: "htChapelSteeple", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChapelSteeple"
        let p = WorldCoords3D.place(.townPlaza)
        let steeple = GeometryKit3D.chapelSteeple()
        steeple.position = SCNVector3(p.x + 10.0, 3.5, p.z - 8.0)
        group.addChildNode(steeple)
        root.addChildNode(group)
    }

    // MARK: - Pews

    /// Soft outdoor ceremony pews.
    private static func addPews(on root: SCNNode) {
        if root.childNode(withName: "htChapelPews", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChapelPews"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let pew = GeometryKit3D.chapelPew()
            pew.position = SCNVector3(p.x + 8.0 + Float(i % 2) * 3.5, 0, p.z - 5.5 - Float(i / 2) * 1.2)
            group.addChildNode(pew)
        }
        root.addChildNode(group)
    }

    // MARK: - Stained glass

    /// Soft stained-glass window cards.
    private static func addStainedGlass(on root: SCNNode) {
        if root.childNode(withName: "htStainedGlass", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStainedGlass"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let glass = GeometryKit3D.stainedGlassPane(index: i)
            glass.position = SCNVector3(p.x + 8.5 + Float(i) * 1.2, 2.0, p.z - 6.9)
            group.addChildNode(glass)
        }
        root.addChildNode(group)
    }

    // MARK: - Bell

    /// Soft chapel bell.
    private static func addChapelBell(on root: SCNNode) {
        if root.childNode(withName: "htChapelBell", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChapelBell"
        let p = WorldCoords3D.place(.townPlaza)
        let bell = GeometryKit3D.dinnerBell()
        bell.scale = SCNVector3(1.2, 1.2, 1.2)
        bell.position = SCNVector3(p.x + 10.0, 5.5, p.z - 8.0)
        group.addChildNode(bell)
        root.addChildNode(group)
    }

    // MARK: - Path

    /// Soft stone approach path.
    private static func addApproachPath(on root: SCNNode) {
        if root.childNode(withName: "htChapelPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChapelPath"
        let p = WorldCoords3D.place(.townPlaza)
        let mat = Materials3D.matte(
            UIColor(red: 0.55, green: 0.52, blue: 0.48, alpha: 1),
            roughness: 0.95,
            map: TextureFactory3D.stonePavers
        )
        for i in 0..<7 {
            let pad = SCNNode(geometry: SCNBox(width: 0.7, height: 0.05, length: 0.5, chamferRadius: 0.02))
            pad.geometry?.firstMaterial = mat
            pad.position = SCNVector3(p.x + 10.0, 0.025, p.z - 4.0 + Float(i) * 0.55)
            pad.castsShadow = false
            pad.name = "htChapelPad-\(i)"
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    // MARK: - Flowers

    /// Soft chapel flower beds.
    private static func addFlowerBeds(on root: SCNNode) {
        if root.childNode(withName: "htChapelFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChapelFlowers"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<6 {
            let bed = GeometryKit3D.raisedGardenBed()
            bed.scale = SCNVector3(0.5, 0.5, 0.5)
            bed.position = SCNVector3(p.x + 7.5 + Float(i % 3) * 2.0, 0, p.z - 9.5 + Float(i / 3) * 1.5)
            group.addChildNode(bed)
        }
        root.addChildNode(group)
    }

    // MARK: - Notice board

    /// Soft chapel notice board.
    private static func addNoticeBoard(on root: SCNNode) {
        if root.childNode(withName: "htChapelNotice", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChapelNotice"
        let p = WorldCoords3D.place(.townPlaza)
        let board = GeometryKit3D.trailMapBoard()
        board.position = SCNVector3(p.x + 7.0, 1.3, p.z - 5.0)
        group.addChildNode(board)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft painted wood + warm glass — ranch neutrals, no harsh black outlines.
    private static func polishChapelMaterials(on root: SCNNode) {
        let names = [
            "htChapelNave", "htChapelSteeple", "htChapelPews", "htStainedGlass",
            "htChapelBell", "htChapelPath", "htChapelFlowers", "htChapelNotice",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("glass") || n.contains("stained") {
                        mat.transparency = 0.55
                        mat.roughness.contents = NSNumber(value: 0.2)
                    } else if n.contains("bell") || n.contains("metal") {
                        mat.roughness.contents = NSNumber(value: 0.4)
                        mat.metalness.contents = NSNumber(value: 0.5)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
