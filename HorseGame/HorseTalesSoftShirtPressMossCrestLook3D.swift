import SceneKit
import UIKit

/// Soft HT SoftShirtPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKWBlooms(on: root)
        addIKWStems(on: root)
        addIKWLeaves(on: root)
        addIKWBees(on: root)
        addIKWDew(on: root)
        addIKWGrass(on: root)
        addIKWButterfly(on: root)
        addIKWStone(on: root)
        addIKWSoil(on: root)
        addIKWCloth(on: root)
        addIKWBase(on: root)
        addIKWShadow(on: root)
        polishSoftShirtPressMossCrestMaterials(on: root)
    }

    private static func addIKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKWStems(on root: SCNNode) {
        if root.childNode(withName: "htIKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKWBees(on root: SCNNode) {
        if root.childNode(withName: "htIKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKWDew(on root: SCNNode) {
        if root.childNode(withName: "htIKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKWStone(on root: SCNNode) {
        if root.childNode(withName: "htIKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKWBase(on root: SCNNode) {
        if root.childNode(withName: "htIKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
