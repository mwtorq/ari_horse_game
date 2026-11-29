import SceneKit
import UIKit

/// Soft HT SoftReinTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUTBlooms(on: root)
        addHUTStems(on: root)
        addHUTLeaves(on: root)
        addHUTBees(on: root)
        addHUTDew(on: root)
        addHUTGrass(on: root)
        addHUTButterfly(on: root)
        addHUTStone(on: root)
        addHUTSoil(on: root)
        addHUTCloth(on: root)
        addHUTBase(on: root)
        addHUTShadow(on: root)
        polishSoftReinTagMossCrestMaterials(on: root)
    }

    private static func addHUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUTStems(on root: SCNNode) {
        if root.childNode(withName: "htHUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUTBees(on root: SCNNode) {
        if root.childNode(withName: "htHUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUTDew(on root: SCNNode) {
        if root.childNode(withName: "htHUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUTStone(on root: SCNNode) {
        if root.childNode(withName: "htHUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUTBase(on root: SCNNode) {
        if root.childNode(withName: "htHUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReinTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
