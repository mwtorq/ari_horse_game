import SceneKit
import UIKit

/// Soft HT SoftHalterShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSMBlooms(on: root)
        addHSMStems(on: root)
        addHSMLeaves(on: root)
        addHSMBees(on: root)
        addHSMDew(on: root)
        addHSMGrass(on: root)
        addHSMButterfly(on: root)
        addHSMStone(on: root)
        addHSMSoil(on: root)
        addHSMCloth(on: root)
        addHSMBase(on: root)
        addHSMShadow(on: root)
        polishSoftHalterShowMossCrestMaterials(on: root)
    }

    private static func addHSMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSMStems(on root: SCNNode) {
        if root.childNode(withName: "htHSMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSMBees(on root: SCNNode) {
        if root.childNode(withName: "htHSMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSMDew(on root: SCNNode) {
        if root.childNode(withName: "htHSMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSMStone(on root: SCNNode) {
        if root.childNode(withName: "htHSMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSMBase(on root: SCNNode) {
        if root.childNode(withName: "htHSMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
