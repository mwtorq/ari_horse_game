import SceneKit
import UIKit

/// Soft HT SoftHayloftHygroMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftHygroMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTPBlooms(on: root)
        addGTPStems(on: root)
        addGTPLeaves(on: root)
        addGTPBees(on: root)
        addGTPDew(on: root)
        addGTPGrass(on: root)
        addGTPButterfly(on: root)
        addGTPStone(on: root)
        addGTPSoil(on: root)
        addGTPCloth(on: root)
        addGTPBase(on: root)
        addGTPShadow(on: root)
        polishSoftHayloftHygroMossCrestMaterials(on: root)
    }

    private static func addGTPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftHygroMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTPStems(on root: SCNNode) {
        if root.childNode(withName: "htGTPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftHygroMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftHygroMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTPBees(on root: SCNNode) {
        if root.childNode(withName: "htGTPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftHygroMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTPDew(on root: SCNNode) {
        if root.childNode(withName: "htGTPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftHygroMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftHygroMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftHygroMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTPStone(on root: SCNNode) {
        if root.childNode(withName: "htGTPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftHygroMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftHygroMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftHygroMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTPBase(on root: SCNNode) {
        if root.childNode(withName: "htGTPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftHygroMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftHygroMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftHygroMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
