import SceneKit
import UIKit

/// Soft HT SoftPhloxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhloxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZmlBlooms(on: root)
        addZmlStems(on: root)
        addZmlLeaves(on: root)
        addZmlBees(on: root)
        addZmlDew(on: root)
        addZmlGrass(on: root)
        addZmlButterfly(on: root)
        addZmlStone(on: root)
        addZmlSoil(on: root)
        addZmlCloth(on: root)
        addZmlBase(on: root)
        addZmlShadow(on: root)
        polishSoftPhloxMossCrestMaterials(on: root)
    }

    private static func addZmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhloxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmlStems(on root: SCNNode) {
        if root.childNode(withName: "htZmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhloxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhloxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZmlBees(on root: SCNNode) {
        if root.childNode(withName: "htZmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhloxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmlDew(on root: SCNNode) {
        if root.childNode(withName: "htZmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhloxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htZmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhloxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhloxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmlStone(on root: SCNNode) {
        if root.childNode(withName: "htZmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhloxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htZmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhloxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htZmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhloxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmlBase(on root: SCNNode) {
        if root.childNode(withName: "htZmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhloxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htZmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmlShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhloxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhloxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
