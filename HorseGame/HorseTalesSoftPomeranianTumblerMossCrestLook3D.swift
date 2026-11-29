import SceneKit
import UIKit

/// Soft HT SoftPomeranianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPomeranianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSCBlooms(on: root)
        addBSCStems(on: root)
        addBSCLeaves(on: root)
        addBSCBees(on: root)
        addBSCDew(on: root)
        addBSCGrass(on: root)
        addBSCButterfly(on: root)
        addBSCStone(on: root)
        addBSCSoil(on: root)
        addBSCCloth(on: root)
        addBSCBase(on: root)
        addBSCShadow(on: root)
        polishSoftPomeranianTumblerMossCrestMaterials(on: root)
    }

    private static func addBSCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPomeranianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSCStems(on root: SCNNode) {
        if root.childNode(withName: "htBSCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPomeranianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPomeranianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSCBees(on root: SCNNode) {
        if root.childNode(withName: "htBSCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPomeranianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSCDew(on root: SCNNode) {
        if root.childNode(withName: "htBSCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPomeranianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPomeranianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPomeranianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSCStone(on root: SCNNode) {
        if root.childNode(withName: "htBSCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPomeranianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPomeranianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPomeranianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSCBase(on root: SCNNode) {
        if root.childNode(withName: "htBSCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPomeranianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPomeranianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPomeranianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
