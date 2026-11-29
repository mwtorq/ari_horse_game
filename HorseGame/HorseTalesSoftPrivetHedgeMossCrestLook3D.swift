import SceneKit
import UIKit

/// Soft HT SoftPrivetHedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrivetHedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOTBlooms(on: root)
        addAOTStems(on: root)
        addAOTLeaves(on: root)
        addAOTBees(on: root)
        addAOTDew(on: root)
        addAOTGrass(on: root)
        addAOTButterfly(on: root)
        addAOTStone(on: root)
        addAOTSoil(on: root)
        addAOTCloth(on: root)
        addAOTBase(on: root)
        addAOTShadow(on: root)
        polishSoftPrivetHedgeMossCrestMaterials(on: root)
    }

    private static func addAOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrivetHedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOTStems(on root: SCNNode) {
        if root.childNode(withName: "htAOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrivetHedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrivetHedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOTBees(on root: SCNNode) {
        if root.childNode(withName: "htAOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrivetHedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOTDew(on root: SCNNode) {
        if root.childNode(withName: "htAOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrivetHedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrivetHedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrivetHedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOTStone(on root: SCNNode) {
        if root.childNode(withName: "htAOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrivetHedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPrivetHedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPrivetHedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOTBase(on root: SCNNode) {
        if root.childNode(withName: "htAOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPrivetHedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPrivetHedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrivetHedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
