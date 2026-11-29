import SceneKit
import UIKit

/// Soft HT SoftBreechesPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIKBlooms(on: root)
        addIIKStems(on: root)
        addIIKLeaves(on: root)
        addIIKBees(on: root)
        addIIKDew(on: root)
        addIIKGrass(on: root)
        addIIKButterfly(on: root)
        addIIKStone(on: root)
        addIIKSoil(on: root)
        addIIKCloth(on: root)
        addIIKBase(on: root)
        addIIKShadow(on: root)
        polishSoftBreechesPressMossCrestMaterials(on: root)
    }

    private static func addIIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIKStems(on root: SCNNode) {
        if root.childNode(withName: "htIIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIKBees(on root: SCNNode) {
        if root.childNode(withName: "htIIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIKDew(on root: SCNNode) {
        if root.childNode(withName: "htIIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIKStone(on root: SCNNode) {
        if root.childNode(withName: "htIIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIKBase(on root: SCNNode) {
        if root.childNode(withName: "htIIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBreechesPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
