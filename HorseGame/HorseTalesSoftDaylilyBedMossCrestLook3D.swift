import SceneKit
import UIKit

/// Soft HT SoftDaylilyBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDaylilyBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANTBlooms(on: root)
        addANTStems(on: root)
        addANTLeaves(on: root)
        addANTBees(on: root)
        addANTDew(on: root)
        addANTGrass(on: root)
        addANTButterfly(on: root)
        addANTStone(on: root)
        addANTSoil(on: root)
        addANTCloth(on: root)
        addANTBase(on: root)
        addANTShadow(on: root)
        polishSoftDaylilyBedMossCrestMaterials(on: root)
    }

    private static func addANTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDaylilyBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANTStems(on root: SCNNode) {
        if root.childNode(withName: "htANTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDaylilyBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDaylilyBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANTBees(on root: SCNNode) {
        if root.childNode(withName: "htANTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDaylilyBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANTDew(on root: SCNNode) {
        if root.childNode(withName: "htANTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDaylilyBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANTGrass(on root: SCNNode) {
        if root.childNode(withName: "htANTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDaylilyBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDaylilyBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANTStone(on root: SCNNode) {
        if root.childNode(withName: "htANTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDaylilyBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANTSoil(on root: SCNNode) {
        if root.childNode(withName: "htANTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaylilyBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANTCloth(on root: SCNNode) {
        if root.childNode(withName: "htANTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaylilyBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANTBase(on root: SCNNode) {
        if root.childNode(withName: "htANTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaylilyBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANTShadow(on root: SCNNode) {
        if root.childNode(withName: "htANTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaylilyBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDaylilyBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
