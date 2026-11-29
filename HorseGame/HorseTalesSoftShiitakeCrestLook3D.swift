import SceneKit
import UIKit

/// Soft HT SoftShiitakeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShiitakeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShiBlooms(on: root)
        addShiStems(on: root)
        addShiLeaves(on: root)
        addShiBees(on: root)
        addShiDew(on: root)
        addShiGrass(on: root)
        addShiButterfly(on: root)
        addShiStone(on: root)
        addShiSoil(on: root)
        addShiCloth(on: root)
        addShiBase(on: root)
        addShiShadow(on: root)
        polishSoftShiitakeCrestMaterials(on: root)
    }

    private static func addShiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShiitakeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShiStems(on root: SCNNode) {
        if root.childNode(withName: "htShiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShiitakeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShiitakeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShiBees(on root: SCNNode) {
        if root.childNode(withName: "htShiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShiitakeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShiDew(on root: SCNNode) {
        if root.childNode(withName: "htShiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShiitakeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShiGrass(on root: SCNNode) {
        if root.childNode(withName: "htShiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShiitakeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShiitakeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShiStone(on root: SCNNode) {
        if root.childNode(withName: "htShiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShiitakeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShiSoil(on root: SCNNode) {
        if root.childNode(withName: "htShiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShiitakeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShiCloth(on root: SCNNode) {
        if root.childNode(withName: "htShiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShiitakeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShiBase(on root: SCNNode) {
        if root.childNode(withName: "htShiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShiitakeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShiShadow(on root: SCNNode) {
        if root.childNode(withName: "htShiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShiitakeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShiitakeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
