import SceneKit
import UIKit

/// Soft HT SoftDropSpreaderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropSpreaderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMTBlooms(on: root)
        addDMTStems(on: root)
        addDMTLeaves(on: root)
        addDMTBees(on: root)
        addDMTDew(on: root)
        addDMTGrass(on: root)
        addDMTButterfly(on: root)
        addDMTStone(on: root)
        addDMTSoil(on: root)
        addDMTCloth(on: root)
        addDMTBase(on: root)
        addDMTShadow(on: root)
        polishSoftDropSpreaderMossCrestMaterials(on: root)
    }

    private static func addDMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropSpreaderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMTStems(on root: SCNNode) {
        if root.childNode(withName: "htDMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropSpreaderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropSpreaderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMTBees(on root: SCNNode) {
        if root.childNode(withName: "htDMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropSpreaderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMTDew(on root: SCNNode) {
        if root.childNode(withName: "htDMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropSpreaderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropSpreaderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropSpreaderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMTStone(on root: SCNNode) {
        if root.childNode(withName: "htDMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropSpreaderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDropSpreaderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDropSpreaderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMTBase(on root: SCNNode) {
        if root.childNode(withName: "htDMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDropSpreaderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDropSpreaderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropSpreaderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
