import SceneKit
import UIKit

/// Soft HT SoftCornerNotcherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerNotcherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVZBlooms(on: root)
        addEVZStems(on: root)
        addEVZLeaves(on: root)
        addEVZBees(on: root)
        addEVZDew(on: root)
        addEVZGrass(on: root)
        addEVZButterfly(on: root)
        addEVZStone(on: root)
        addEVZSoil(on: root)
        addEVZCloth(on: root)
        addEVZBase(on: root)
        addEVZShadow(on: root)
        polishSoftCornerNotcherMossCrestMaterials(on: root)
    }

    private static func addEVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerNotcherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVZStems(on root: SCNNode) {
        if root.childNode(withName: "htEVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerNotcherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerNotcherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVZBees(on root: SCNNode) {
        if root.childNode(withName: "htEVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerNotcherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVZDew(on root: SCNNode) {
        if root.childNode(withName: "htEVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerNotcherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerNotcherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerNotcherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVZStone(on root: SCNNode) {
        if root.childNode(withName: "htEVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerNotcherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerNotcherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerNotcherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVZBase(on root: SCNNode) {
        if root.childNode(withName: "htEVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerNotcherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCornerNotcherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerNotcherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
