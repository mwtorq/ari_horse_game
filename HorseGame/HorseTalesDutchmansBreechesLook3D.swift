import SceneKit
import UIKit

/// Soft HT DutchmansBreeches accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDutchmansBreechesLook3D {

    static func applyAll(on root: SCNNode) {
        addDtbBlooms(on: root)
        addDtbStems(on: root)
        addDtbLeaves(on: root)
        addDtbBees(on: root)
        addDtbDew(on: root)
        addDtbGrass(on: root)
        addDtbButterfly(on: root)
        addDtbStone(on: root)
        addDtbSoil(on: root)
        addDtbCloth(on: root)
        addDtbBase(on: root)
        addDtbShadow(on: root)
        polishDutchmansBreechesMaterials(on: root)
    }

    private static func addDtbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDtbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.dutchmansBreechesBloom(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.14, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtbStems(on root: SCNNode) {
        if root.childNode(withName: "htDtbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.dutchmansBreechesStem(index: i)
            st.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.07, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDtbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.dutchmansBreechesLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.17, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDtbBees(on root: SCNNode) {
        if root.childNode(withName: "htDtbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.dutchmansBreechesBee(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.12, 0.24, p.z + 0.45)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtbDew(on root: SCNNode) {
        if root.childNode(withName: "htDtbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.dutchmansBreechesDew(index: i)
            d.position = SCNVector3(p.x + 0.6 + Float(i) * 0.08, 0.08, p.z + 0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDtbGrass(on root: SCNNode) {
        if root.childNode(withName: "htDtbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.dutchmansBreechesGrass(index: i)
            g.position = SCNVector3(p.x + 0.45 + Float(i) * 0.1, 0.16, p.z + 0.25)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDtbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDtbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.dutchmansBreechesButterfly(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.2, 0.3, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtbStone(on root: SCNNode) {
        if root.childNode(withName: "htDtbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.dutchmansBreechesStone(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtbSoil(on root: SCNNode) {
        if root.childNode(withName: "htDtbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.dutchmansBreechesSoil()
        so.position = SCNVector3(p.x + 0.7, 0.03, p.z + 0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDtbCloth(on root: SCNNode) {
        if root.childNode(withName: "htDtbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.dutchmansBreechesCloth()
        c.position = SCNVector3(p.x + 0.7, 0.04, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDtbBase(on root: SCNNode) {
        if root.childNode(withName: "htDtbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.dutchmansBreechesBase()
        b.position = SCNVector3(p.x + 0.7, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDtbShadow(on root: SCNNode) {
        if root.childNode(withName: "htDtbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtbShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.dutchmansBreechesShadow()
        sh.position = SCNVector3(p.x + 0.7, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDutchmansBreechesMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
