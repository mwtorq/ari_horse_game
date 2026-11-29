import SceneKit
import UIKit

/// Soft HT SoftDeadMansFingersCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeadMansFingersCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUawBlooms(on: root)
        addUawStems(on: root)
        addUawLeaves(on: root)
        addUawBees(on: root)
        addUawDew(on: root)
        addUawGrass(on: root)
        addUawButterfly(on: root)
        addUawStone(on: root)
        addUawSoil(on: root)
        addUawCloth(on: root)
        addUawBase(on: root)
        addUawShadow(on: root)
        polishSoftDeadMansFingersCrestMaterials(on: root)
    }

    private static func addUawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeadMansFingersCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUawStems(on root: SCNNode) {
        if root.childNode(withName: "htUawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeadMansFingersCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeadMansFingersCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUawBees(on root: SCNNode) {
        if root.childNode(withName: "htUawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeadMansFingersCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUawDew(on root: SCNNode) {
        if root.childNode(withName: "htUawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeadMansFingersCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUawGrass(on root: SCNNode) {
        if root.childNode(withName: "htUawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeadMansFingersCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeadMansFingersCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUawStone(on root: SCNNode) {
        if root.childNode(withName: "htUawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeadMansFingersCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUawSoil(on root: SCNNode) {
        if root.childNode(withName: "htUawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeadMansFingersCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUawCloth(on root: SCNNode) {
        if root.childNode(withName: "htUawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeadMansFingersCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUawBase(on root: SCNNode) {
        if root.childNode(withName: "htUawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeadMansFingersCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUawShadow(on root: SCNNode) {
        if root.childNode(withName: "htUawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUawShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDeadMansFingersCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeadMansFingersCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
