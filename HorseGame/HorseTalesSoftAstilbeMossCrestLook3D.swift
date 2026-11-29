import SceneKit
import UIKit

/// Soft HT SoftAstilbeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAstilbeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAmlBlooms(on: root)
        addAmlStems(on: root)
        addAmlLeaves(on: root)
        addAmlBees(on: root)
        addAmlDew(on: root)
        addAmlGrass(on: root)
        addAmlButterfly(on: root)
        addAmlStone(on: root)
        addAmlSoil(on: root)
        addAmlCloth(on: root)
        addAmlBase(on: root)
        addAmlShadow(on: root)
        polishSoftAstilbeMossCrestMaterials(on: root)
    }

    private static func addAmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAstilbeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmlStems(on root: SCNNode) {
        if root.childNode(withName: "htAmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAstilbeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAstilbeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAmlBees(on root: SCNNode) {
        if root.childNode(withName: "htAmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAstilbeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmlDew(on root: SCNNode) {
        if root.childNode(withName: "htAmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAstilbeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htAmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAstilbeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAstilbeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmlStone(on root: SCNNode) {
        if root.childNode(withName: "htAmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAstilbeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htAmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAstilbeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htAmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAstilbeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmlBase(on root: SCNNode) {
        if root.childNode(withName: "htAmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAstilbeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htAmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmlShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAstilbeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAstilbeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
