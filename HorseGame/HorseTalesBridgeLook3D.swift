import SceneKit
import UIKit

/// Soft HT bridge accents near well/trail — deck, rails, abutments, lanterns, reflection cue.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBridgeLook3D {

    static func applyAll(on root: SCNNode) {
        addFootbridge(on: root)
        addBridgeRails(on: root)
        addAbutments(on: root)
        addBridgeLanterns(on: root)
        addReflectionCards(on: root)
        addApproachPlanks(on: root)
        addWarningPosts(on: root)
        addUnderArchMoss(on: root)
        polishBridgeMaterials(on: root)
    }

    // MARK: - Footbridge

    /// Soft arched footbridge over well stream.
    private static func addFootbridge(on root: SCNNode) {
        if root.childNode(withName: "htFootbridge", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFootbridge"
        let p = WorldCoords3D.place(.well)
        let bridge = GeometryKit3D.footbridgeDeck()
        bridge.position = SCNVector3(p.x + 4.0, 0.15, p.z - 2.5)
        group.addChildNode(bridge)
        root.addChildNode(group)
    }

    // MARK: - Rails

    /// Soft bridge handrails.
    private static func addBridgeRails(on root: SCNNode) {
        if root.childNode(withName: "htBridgeRails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeRails"
        let p = WorldCoords3D.place(.well)
        let rails = GeometryKit3D.bridgeHandrails()
        rails.position = SCNVector3(p.x + 4.0, 0.15, p.z - 2.5)
        group.addChildNode(rails)
        root.addChildNode(group)
    }

    // MARK: - Abutments

    /// Soft stone abutments.
    private static func addAbutments(on root: SCNNode) {
        if root.childNode(withName: "htBridgeAbut", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeAbut"
        let p = WorldCoords3D.place(.well)
        for xSign: Float in [-1, 1] {
            let abut = GeometryKit3D.bridgeAbutment()
            abut.position = SCNVector3(p.x + 4.0 + xSign * 2.2, 0, p.z - 2.5)
            group.addChildNode(abut)
        }
        root.addChildNode(group)
    }

    // MARK: - Lanterns

    /// Soft bridge-end lanterns.
    private static func addBridgeLanterns(on root: SCNNode) {
        if root.childNode(withName: "htBridgeLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeLanterns"
        let p = WorldCoords3D.place(.well)
        for xSign: Float in [-1, 1] {
            let lantern = GeometryKit3D.ranchLantern()
            lantern.position = SCNVector3(p.x + 4.0 + xSign * 2.4, 1.0, p.z - 2.5)
            group.addChildNode(lantern)
        }
        root.addChildNode(group)
    }

    // MARK: - Reflection

    /// Soft water reflection cards under bridge — additive, no harsh black.
    private static func addReflectionCards(on root: SCNNode) {
        if root.childNode(withName: "htBridgeReflect", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeReflect"
        let p = WorldCoords3D.place(.well)
        let card = SCNNode(geometry: SCNPlane(width: 3.5, height: 1.2))
        let m = SCNMaterial()
        m.lightingModel = .constant
        m.diffuse.contents = TextureFactory3D.bridgeReflect
        m.transparency = 0.45
        m.blendMode = .add
        m.isDoubleSided = true
        card.geometry?.firstMaterial = m
        card.eulerAngles.x = -.pi / 2
        card.position = SCNVector3(p.x + 4.0, 0.04, p.z - 2.5)
        card.castsShadow = false
        card.name = "htBridgeReflectCard"
        group.addChildNode(card)
        root.addChildNode(group)
    }

    // MARK: - Approach

    /// Soft approach boardwalk planks.
    private static func addApproachPlanks(on root: SCNNode) {
        if root.childNode(withName: "htBridgeApproach", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeApproach"
        let p = WorldCoords3D.place(.well)
        for i in 0..<4 {
            let plank = GeometryKit3D.boardwalkPlank(width: 1.0)
            plank.position = SCNVector3(p.x + 1.2 + Float(i) * 0.55, 0.08, p.z - 2.5)
            group.addChildNode(plank)
        }
        for i in 0..<4 {
            let plank = GeometryKit3D.boardwalkPlank(width: 1.0)
            plank.position = SCNVector3(p.x + 5.5 + Float(i) * 0.55, 0.08, p.z - 2.5)
            group.addChildNode(plank)
        }
        root.addChildNode(group)
    }

    // MARK: - Warning posts

    /// Soft low warning posts at bridge ends.
    private static func addWarningPosts(on root: SCNNode) {
        if root.childNode(withName: "htBridgeWarn", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeWarn"
        let p = WorldCoords3D.place(.well)
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let post = GeometryKit3D.fencePost(height: 0.7)
                post.position = SCNVector3(p.x + 4.0 + xSign * 2.6, 0, p.z - 2.5 + zSign * 0.8)
                group.addChildNode(post)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Moss

    /// Soft under-arch moss puffs.
    private static func addUnderArchMoss(on root: SCNNode) {
        if root.childNode(withName: "htBridgeMoss", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeMoss"
        let p = WorldCoords3D.place(.well)
        for i in 0..<5 {
            let moss = GeometryKit3D.foliagePuff(
                radius: 0.2,
                material: Materials3D.foliage(RanchPalette.meadowLit)
            )
            moss.position = SCNVector3(p.x + 3.0 + Float(i) * 0.5, 0.1, p.z - 3.2)
            group.addChildNode(moss)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft wet wood + stone — cool shadows, no chrome.
    private static func polishBridgeMaterials(on root: SCNNode) {
        let names = [
            "htFootbridge", "htBridgeRails", "htBridgeAbut", "htBridgeLanterns",
            "htBridgeReflect", "htBridgeApproach", "htBridgeWarn", "htBridgeMoss",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("stone") || n.contains("abut") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("reflect") || n.contains("water") {
                        mat.roughness.contents = NSNumber(value: 0.25)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
