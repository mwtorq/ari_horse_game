import SceneKit
import UIKit

/// Soft HT SoftCupLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCTBlooms(on: root)
        addJCTStems(on: root)
        addJCTLeaves(on: root)
        addJCTBees(on: root)
        addJCTDew(on: root)
        addJCTGrass(on: root)
        addJCTButterfly(on: root)
        addJCTStone(on: root)
        addJCTSoil(on: root)
        addJCTCloth(on: root)
        addJCTBase(on: root)
        addJCTShadow(on: root)
        polishSoftCupLabelMossCrestMaterials(on: root)
    }

    private static func addJCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCTStems(on root: SCNNode) {
        if root.childNode(withName: "htJCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCTBees(on root: SCNNode) {
        if root.childNode(withName: "htJCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCTDew(on root: SCNNode) {
        if root.childNode(withName: "htJCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCTStone(on root: SCNNode) {
        if root.childNode(withName: "htJCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCTBase(on root: SCNNode) {
        if root.childNode(withName: "htJCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
