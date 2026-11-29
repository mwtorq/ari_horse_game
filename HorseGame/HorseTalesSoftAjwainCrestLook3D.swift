import SceneKit
import UIKit

/// Soft HT SoftAjwainCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAjwainCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAjwBlooms(on: root)
        addAjwStems(on: root)
        addAjwLeaves(on: root)
        addAjwBees(on: root)
        addAjwDew(on: root)
        addAjwGrass(on: root)
        addAjwButterfly(on: root)
        addAjwStone(on: root)
        addAjwSoil(on: root)
        addAjwCloth(on: root)
        addAjwBase(on: root)
        addAjwShadow(on: root)
        polishSoftAjwainCrestMaterials(on: root)
    }

    private static func addAjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAjwainCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjwStems(on root: SCNNode) {
        if root.childNode(withName: "htAjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAjwainCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAjwainCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAjwBees(on root: SCNNode) {
        if root.childNode(withName: "htAjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAjwainCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjwDew(on root: SCNNode) {
        if root.childNode(withName: "htAjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAjwainCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAjwainCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAjwainCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjwStone(on root: SCNNode) {
        if root.childNode(withName: "htAjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAjwainCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjwBase(on root: SCNNode) {
        if root.childNode(withName: "htAjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAjwainCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
