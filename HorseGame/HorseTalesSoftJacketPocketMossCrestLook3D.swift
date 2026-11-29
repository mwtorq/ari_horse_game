import SceneKit
import UIKit

/// Soft HT SoftJacketPocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketPocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIWBlooms(on: root)
        addIIWStems(on: root)
        addIIWLeaves(on: root)
        addIIWBees(on: root)
        addIIWDew(on: root)
        addIIWGrass(on: root)
        addIIWButterfly(on: root)
        addIIWStone(on: root)
        addIIWSoil(on: root)
        addIIWCloth(on: root)
        addIIWBase(on: root)
        addIIWShadow(on: root)
        polishSoftJacketPocketMossCrestMaterials(on: root)
    }

    private static func addIIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketPocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIWStems(on root: SCNNode) {
        if root.childNode(withName: "htIIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketPocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketPocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIWBees(on root: SCNNode) {
        if root.childNode(withName: "htIIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketPocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIWDew(on root: SCNNode) {
        if root.childNode(withName: "htIIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketPocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketPocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketPocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIWStone(on root: SCNNode) {
        if root.childNode(withName: "htIIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketPocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIWBase(on root: SCNNode) {
        if root.childNode(withName: "htIIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketPocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
