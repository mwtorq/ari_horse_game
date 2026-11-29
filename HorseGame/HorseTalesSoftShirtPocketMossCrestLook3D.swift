import SceneKit
import UIKit

/// Soft HT SoftShirtPocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtPocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKCBlooms(on: root)
        addIKCStems(on: root)
        addIKCLeaves(on: root)
        addIKCBees(on: root)
        addIKCDew(on: root)
        addIKCGrass(on: root)
        addIKCButterfly(on: root)
        addIKCStone(on: root)
        addIKCSoil(on: root)
        addIKCCloth(on: root)
        addIKCBase(on: root)
        addIKCShadow(on: root)
        polishSoftShirtPocketMossCrestMaterials(on: root)
    }

    private static func addIKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtPocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKCStems(on root: SCNNode) {
        if root.childNode(withName: "htIKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtPocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtPocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKCBees(on root: SCNNode) {
        if root.childNode(withName: "htIKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtPocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKCDew(on root: SCNNode) {
        if root.childNode(withName: "htIKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtPocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtPocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtPocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKCStone(on root: SCNNode) {
        if root.childNode(withName: "htIKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtPocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKCBase(on root: SCNNode) {
        if root.childNode(withName: "htIKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShirtPocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtPocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
