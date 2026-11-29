import SceneKit
import UIKit

/// Soft HT SoftPessoaPolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPessoaPolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFGBlooms(on: root)
        addFFGStems(on: root)
        addFFGLeaves(on: root)
        addFFGBees(on: root)
        addFFGDew(on: root)
        addFFGGrass(on: root)
        addFFGButterfly(on: root)
        addFFGStone(on: root)
        addFFGSoil(on: root)
        addFFGCloth(on: root)
        addFFGBase(on: root)
        addFFGShadow(on: root)
        polishSoftPessoaPolishMossCrestMaterials(on: root)
    }

    private static func addFFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPessoaPolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFGStems(on root: SCNNode) {
        if root.childNode(withName: "htFFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPessoaPolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPessoaPolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFGBees(on root: SCNNode) {
        if root.childNode(withName: "htFFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPessoaPolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFGDew(on root: SCNNode) {
        if root.childNode(withName: "htFFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPessoaPolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPessoaPolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPessoaPolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFGStone(on root: SCNNode) {
        if root.childNode(withName: "htFFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPessoaPolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPessoaPolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPessoaPolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFGBase(on root: SCNNode) {
        if root.childNode(withName: "htFFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPessoaPolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPessoaPolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPessoaPolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
