import SceneKit
import UIKit

/// Soft HT SoftBarClampLongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarClampLongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHCBlooms(on: root)
        addEHCStems(on: root)
        addEHCLeaves(on: root)
        addEHCBees(on: root)
        addEHCDew(on: root)
        addEHCGrass(on: root)
        addEHCButterfly(on: root)
        addEHCStone(on: root)
        addEHCSoil(on: root)
        addEHCCloth(on: root)
        addEHCBase(on: root)
        addEHCShadow(on: root)
        polishSoftBarClampLongMossCrestMaterials(on: root)
    }

    private static func addEHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarClampLongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHCStems(on root: SCNNode) {
        if root.childNode(withName: "htEHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarClampLongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarClampLongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHCBees(on root: SCNNode) {
        if root.childNode(withName: "htEHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarClampLongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHCDew(on root: SCNNode) {
        if root.childNode(withName: "htEHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarClampLongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarClampLongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarClampLongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHCStone(on root: SCNNode) {
        if root.childNode(withName: "htEHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarClampLongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarClampLongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarClampLongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHCBase(on root: SCNNode) {
        if root.childNode(withName: "htEHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarClampLongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarClampLongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarClampLongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
