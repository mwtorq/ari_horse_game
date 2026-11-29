import SceneKit
import UIKit

/// Soft HT SoftCampAxeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCampAxeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKTBlooms(on: root)
        addDKTStems(on: root)
        addDKTLeaves(on: root)
        addDKTBees(on: root)
        addDKTDew(on: root)
        addDKTGrass(on: root)
        addDKTButterfly(on: root)
        addDKTStone(on: root)
        addDKTSoil(on: root)
        addDKTCloth(on: root)
        addDKTBase(on: root)
        addDKTShadow(on: root)
        polishSoftCampAxeMossCrestMaterials(on: root)
    }

    private static func addDKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCampAxeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKTStems(on root: SCNNode) {
        if root.childNode(withName: "htDKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCampAxeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCampAxeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKTBees(on root: SCNNode) {
        if root.childNode(withName: "htDKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCampAxeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKTDew(on root: SCNNode) {
        if root.childNode(withName: "htDKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCampAxeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCampAxeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCampAxeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKTStone(on root: SCNNode) {
        if root.childNode(withName: "htDKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCampAxeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCampAxeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCampAxeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKTBase(on root: SCNNode) {
        if root.childNode(withName: "htDKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCampAxeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCampAxeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCampAxeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
