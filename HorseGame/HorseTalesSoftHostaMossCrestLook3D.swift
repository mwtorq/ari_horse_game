import SceneKit
import UIKit

/// Soft HT SoftHostaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHostaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBmlBlooms(on: root)
        addBmlStems(on: root)
        addBmlLeaves(on: root)
        addBmlBees(on: root)
        addBmlDew(on: root)
        addBmlGrass(on: root)
        addBmlButterfly(on: root)
        addBmlStone(on: root)
        addBmlSoil(on: root)
        addBmlCloth(on: root)
        addBmlBase(on: root)
        addBmlShadow(on: root)
        polishSoftHostaMossCrestMaterials(on: root)
    }

    private static func addBmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHostaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmlStems(on root: SCNNode) {
        if root.childNode(withName: "htBmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHostaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHostaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBmlBees(on root: SCNNode) {
        if root.childNode(withName: "htBmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHostaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmlDew(on root: SCNNode) {
        if root.childNode(withName: "htBmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHostaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htBmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHostaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHostaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmlStone(on root: SCNNode) {
        if root.childNode(withName: "htBmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHostaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htBmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHostaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htBmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHostaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmlBase(on root: SCNNode) {
        if root.childNode(withName: "htBmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHostaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htBmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmlShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHostaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHostaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
