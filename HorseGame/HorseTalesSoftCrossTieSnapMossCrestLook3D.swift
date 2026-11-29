import SceneKit
import UIKit

/// Soft HT SoftCrossTieSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCTBlooms(on: root)
        addHCTStems(on: root)
        addHCTLeaves(on: root)
        addHCTBees(on: root)
        addHCTDew(on: root)
        addHCTGrass(on: root)
        addHCTButterfly(on: root)
        addHCTStone(on: root)
        addHCTSoil(on: root)
        addHCTCloth(on: root)
        addHCTBase(on: root)
        addHCTShadow(on: root)
        polishSoftCrossTieSnapMossCrestMaterials(on: root)
    }

    private static func addHCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCTStems(on root: SCNNode) {
        if root.childNode(withName: "htHCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCTBees(on root: SCNNode) {
        if root.childNode(withName: "htHCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCTDew(on root: SCNNode) {
        if root.childNode(withName: "htHCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCTStone(on root: SCNNode) {
        if root.childNode(withName: "htHCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCTBase(on root: SCNNode) {
        if root.childNode(withName: "htHCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossTieSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
