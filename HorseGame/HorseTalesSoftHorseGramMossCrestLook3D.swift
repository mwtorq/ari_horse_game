import SceneKit
import UIKit

/// Soft HT SoftHorseGramMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseGramMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADABlooms(on: root)
        addADAStems(on: root)
        addADALeaves(on: root)
        addADABees(on: root)
        addADADew(on: root)
        addADAGrass(on: root)
        addADAButterfly(on: root)
        addADAStone(on: root)
        addADASoil(on: root)
        addADACloth(on: root)
        addADABase(on: root)
        addADAShadow(on: root)
        polishSoftHorseGramMossCrestMaterials(on: root)
    }

    private static func addADABlooms(on root: SCNNode) {
        if root.childNode(withName: "htADABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseGramMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADAStems(on root: SCNNode) {
        if root.childNode(withName: "htADAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseGramMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADALeaves(on root: SCNNode) {
        if root.childNode(withName: "htADALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseGramMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADABees(on root: SCNNode) {
        if root.childNode(withName: "htADABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseGramMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADADew(on root: SCNNode) {
        if root.childNode(withName: "htADADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseGramMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADAGrass(on root: SCNNode) {
        if root.childNode(withName: "htADAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseGramMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseGramMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADAStone(on root: SCNNode) {
        if root.childNode(withName: "htADAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseGramMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADASoil(on root: SCNNode) {
        if root.childNode(withName: "htADASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseGramMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADACloth(on root: SCNNode) {
        if root.childNode(withName: "htADACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseGramMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADABase(on root: SCNNode) {
        if root.childNode(withName: "htADABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseGramMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADAShadow(on root: SCNNode) {
        if root.childNode(withName: "htADAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHorseGramMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseGramMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
