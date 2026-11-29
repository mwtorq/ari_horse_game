import SceneKit
import UIKit

/// Soft HT SoftSalviaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSalviaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXmlBlooms(on: root)
        addXmlStems(on: root)
        addXmlLeaves(on: root)
        addXmlBees(on: root)
        addXmlDew(on: root)
        addXmlGrass(on: root)
        addXmlButterfly(on: root)
        addXmlStone(on: root)
        addXmlSoil(on: root)
        addXmlCloth(on: root)
        addXmlBase(on: root)
        addXmlShadow(on: root)
        polishSoftSalviaMossCrestMaterials(on: root)
    }

    private static func addXmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSalviaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmlStems(on root: SCNNode) {
        if root.childNode(withName: "htXmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSalviaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSalviaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXmlBees(on root: SCNNode) {
        if root.childNode(withName: "htXmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSalviaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmlDew(on root: SCNNode) {
        if root.childNode(withName: "htXmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSalviaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htXmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSalviaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSalviaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmlStone(on root: SCNNode) {
        if root.childNode(withName: "htXmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSalviaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htXmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalviaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htXmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalviaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmlBase(on root: SCNNode) {
        if root.childNode(withName: "htXmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalviaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htXmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmlShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSalviaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSalviaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
