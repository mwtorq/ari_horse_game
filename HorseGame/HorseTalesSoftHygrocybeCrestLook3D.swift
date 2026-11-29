import SceneKit
import UIKit

/// Soft HT SoftHygrocybeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHygrocybeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOooBlooms(on: root)
        addOooStems(on: root)
        addOooLeaves(on: root)
        addOooBees(on: root)
        addOooDew(on: root)
        addOooGrass(on: root)
        addOooButterfly(on: root)
        addOooStone(on: root)
        addOooSoil(on: root)
        addOooCloth(on: root)
        addOooBase(on: root)
        addOooShadow(on: root)
        polishSoftHygrocybeCrestMaterials(on: root)
    }

    private static func addOooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHygrocybeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOooStems(on root: SCNNode) {
        if root.childNode(withName: "htOooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHygrocybeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHygrocybeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOooBees(on root: SCNNode) {
        if root.childNode(withName: "htOooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHygrocybeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOooDew(on root: SCNNode) {
        if root.childNode(withName: "htOooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHygrocybeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOooGrass(on root: SCNNode) {
        if root.childNode(withName: "htOooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHygrocybeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHygrocybeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOooStone(on root: SCNNode) {
        if root.childNode(withName: "htOooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHygrocybeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOooSoil(on root: SCNNode) {
        if root.childNode(withName: "htOooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHygrocybeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOooCloth(on root: SCNNode) {
        if root.childNode(withName: "htOooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHygrocybeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOooBase(on root: SCNNode) {
        if root.childNode(withName: "htOooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHygrocybeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOooShadow(on root: SCNNode) {
        if root.childNode(withName: "htOooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOooShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHygrocybeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHygrocybeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
