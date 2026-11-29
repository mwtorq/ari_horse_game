import SceneKit
import UIKit

/// Soft HT SoftPuddleJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPuddleJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQbiBlooms(on: root)
        addQbiStems(on: root)
        addQbiLeaves(on: root)
        addQbiBees(on: root)
        addQbiDew(on: root)
        addQbiGrass(on: root)
        addQbiButterfly(on: root)
        addQbiStone(on: root)
        addQbiSoil(on: root)
        addQbiCloth(on: root)
        addQbiBase(on: root)
        addQbiShadow(on: root)
        polishSoftPuddleJumpMossCrestMaterials(on: root)
    }

    private static func addQbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPuddleJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbiStems(on root: SCNNode) {
        if root.childNode(withName: "htQbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPuddleJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPuddleJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQbiBees(on root: SCNNode) {
        if root.childNode(withName: "htQbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPuddleJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbiDew(on root: SCNNode) {
        if root.childNode(withName: "htQbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPuddleJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPuddleJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPuddleJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQbiStone(on root: SCNNode) {
        if root.childNode(withName: "htQbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPuddleJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPuddleJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPuddleJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbiBase(on root: SCNNode) {
        if root.childNode(withName: "htQbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPuddleJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQbiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPuddleJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPuddleJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
