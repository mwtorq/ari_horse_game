import SceneKit
import UIKit

/// Soft HT SoftHayloftCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTMBlooms(on: root)
        addGTMStems(on: root)
        addGTMLeaves(on: root)
        addGTMBees(on: root)
        addGTMDew(on: root)
        addGTMGrass(on: root)
        addGTMButterfly(on: root)
        addGTMStone(on: root)
        addGTMSoil(on: root)
        addGTMCloth(on: root)
        addGTMBase(on: root)
        addGTMShadow(on: root)
        polishSoftHayloftCartMossCrestMaterials(on: root)
    }

    private static func addGTMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTMStems(on root: SCNNode) {
        if root.childNode(withName: "htGTMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTMBees(on root: SCNNode) {
        if root.childNode(withName: "htGTMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTMDew(on root: SCNNode) {
        if root.childNode(withName: "htGTMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTMStone(on root: SCNNode) {
        if root.childNode(withName: "htGTMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTMBase(on root: SCNNode) {
        if root.childNode(withName: "htGTMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHayloftCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
