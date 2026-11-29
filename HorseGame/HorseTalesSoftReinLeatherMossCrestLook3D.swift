import SceneKit
import UIKit

/// Soft HT SoftReinLeatherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinLeatherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUCBlooms(on: root)
        addHUCStems(on: root)
        addHUCLeaves(on: root)
        addHUCBees(on: root)
        addHUCDew(on: root)
        addHUCGrass(on: root)
        addHUCButterfly(on: root)
        addHUCStone(on: root)
        addHUCSoil(on: root)
        addHUCCloth(on: root)
        addHUCBase(on: root)
        addHUCShadow(on: root)
        polishSoftReinLeatherMossCrestMaterials(on: root)
    }

    private static func addHUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinLeatherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUCStems(on root: SCNNode) {
        if root.childNode(withName: "htHUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinLeatherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinLeatherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUCBees(on root: SCNNode) {
        if root.childNode(withName: "htHUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinLeatherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUCDew(on root: SCNNode) {
        if root.childNode(withName: "htHUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinLeatherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinLeatherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinLeatherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUCStone(on root: SCNNode) {
        if root.childNode(withName: "htHUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinLeatherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinLeatherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinLeatherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUCBase(on root: SCNNode) {
        if root.childNode(withName: "htHUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinLeatherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReinLeatherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinLeatherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
