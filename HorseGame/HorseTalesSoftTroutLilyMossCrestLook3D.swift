import SceneKit
import UIKit

/// Soft HT SoftTroutLilyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTroutLilyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWajBlooms(on: root)
        addWajStems(on: root)
        addWajLeaves(on: root)
        addWajBees(on: root)
        addWajDew(on: root)
        addWajGrass(on: root)
        addWajButterfly(on: root)
        addWajStone(on: root)
        addWajSoil(on: root)
        addWajCloth(on: root)
        addWajBase(on: root)
        addWajShadow(on: root)
        polishSoftTroutLilyMossCrestMaterials(on: root)
    }

    private static func addWajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTroutLilyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWajStems(on root: SCNNode) {
        if root.childNode(withName: "htWajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTroutLilyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTroutLilyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWajBees(on root: SCNNode) {
        if root.childNode(withName: "htWajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTroutLilyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWajDew(on root: SCNNode) {
        if root.childNode(withName: "htWajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTroutLilyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWajGrass(on root: SCNNode) {
        if root.childNode(withName: "htWajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTroutLilyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTroutLilyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWajStone(on root: SCNNode) {
        if root.childNode(withName: "htWajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTroutLilyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWajSoil(on root: SCNNode) {
        if root.childNode(withName: "htWajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTroutLilyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWajCloth(on root: SCNNode) {
        if root.childNode(withName: "htWajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTroutLilyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWajBase(on root: SCNNode) {
        if root.childNode(withName: "htWajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTroutLilyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWajShadow(on root: SCNNode) {
        if root.childNode(withName: "htWajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWajShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTroutLilyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTroutLilyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
