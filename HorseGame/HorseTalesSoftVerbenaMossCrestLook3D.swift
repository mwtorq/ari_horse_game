import SceneKit
import UIKit

/// Soft HT SoftVerbenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVerbenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYmlBlooms(on: root)
        addYmlStems(on: root)
        addYmlLeaves(on: root)
        addYmlBees(on: root)
        addYmlDew(on: root)
        addYmlGrass(on: root)
        addYmlButterfly(on: root)
        addYmlStone(on: root)
        addYmlSoil(on: root)
        addYmlCloth(on: root)
        addYmlBase(on: root)
        addYmlShadow(on: root)
        polishSoftVerbenaMossCrestMaterials(on: root)
    }

    private static func addYmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softVerbenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmlStems(on root: SCNNode) {
        if root.childNode(withName: "htYmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softVerbenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softVerbenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYmlBees(on root: SCNNode) {
        if root.childNode(withName: "htYmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softVerbenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmlDew(on root: SCNNode) {
        if root.childNode(withName: "htYmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softVerbenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htYmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softVerbenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softVerbenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYmlStone(on root: SCNNode) {
        if root.childNode(withName: "htYmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softVerbenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htYmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVerbenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htYmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVerbenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmlBase(on root: SCNNode) {
        if root.childNode(withName: "htYmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVerbenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htYmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYmlShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVerbenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVerbenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
