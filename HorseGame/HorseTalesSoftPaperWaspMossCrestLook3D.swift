import SceneKit
import UIKit

/// Soft HT SoftPaperWaspMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaperWaspMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEhwBlooms(on: root)
        addEhwStems(on: root)
        addEhwLeaves(on: root)
        addEhwBees(on: root)
        addEhwDew(on: root)
        addEhwGrass(on: root)
        addEhwButterfly(on: root)
        addEhwStone(on: root)
        addEhwSoil(on: root)
        addEhwCloth(on: root)
        addEhwBase(on: root)
        addEhwShadow(on: root)
        polishSoftPaperWaspMossCrestMaterials(on: root)
    }

    private static func addEhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaperWaspMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEhwStems(on root: SCNNode) {
        if root.childNode(withName: "htEhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaperWaspMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaperWaspMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEhwBees(on root: SCNNode) {
        if root.childNode(withName: "htEhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaperWaspMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEhwDew(on root: SCNNode) {
        if root.childNode(withName: "htEhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaperWaspMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htEhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaperWaspMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaperWaspMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEhwStone(on root: SCNNode) {
        if root.childNode(withName: "htEhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaperWaspMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htEhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaperWaspMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htEhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaperWaspMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEhwBase(on root: SCNNode) {
        if root.childNode(withName: "htEhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaperWaspMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htEhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEhwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPaperWaspMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaperWaspMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
