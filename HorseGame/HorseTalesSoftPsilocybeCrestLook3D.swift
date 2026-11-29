import SceneKit
import UIKit

/// Soft HT SoftPsilocybeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPsilocybeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVooBlooms(on: root)
        addVooStems(on: root)
        addVooLeaves(on: root)
        addVooBees(on: root)
        addVooDew(on: root)
        addVooGrass(on: root)
        addVooButterfly(on: root)
        addVooStone(on: root)
        addVooSoil(on: root)
        addVooCloth(on: root)
        addVooBase(on: root)
        addVooShadow(on: root)
        polishSoftPsilocybeCrestMaterials(on: root)
    }

    private static func addVooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPsilocybeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVooStems(on root: SCNNode) {
        if root.childNode(withName: "htVooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPsilocybeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPsilocybeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVooBees(on root: SCNNode) {
        if root.childNode(withName: "htVooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPsilocybeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVooDew(on root: SCNNode) {
        if root.childNode(withName: "htVooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPsilocybeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVooGrass(on root: SCNNode) {
        if root.childNode(withName: "htVooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPsilocybeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPsilocybeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVooStone(on root: SCNNode) {
        if root.childNode(withName: "htVooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPsilocybeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVooSoil(on root: SCNNode) {
        if root.childNode(withName: "htVooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPsilocybeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVooCloth(on root: SCNNode) {
        if root.childNode(withName: "htVooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPsilocybeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVooBase(on root: SCNNode) {
        if root.childNode(withName: "htVooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPsilocybeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVooShadow(on root: SCNNode) {
        if root.childNode(withName: "htVooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVooShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPsilocybeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPsilocybeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
