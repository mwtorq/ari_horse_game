import SceneKit
import UIKit

/// Soft HT SoftManureSkidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureSkidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYTBlooms(on: root)
        addGYTStems(on: root)
        addGYTLeaves(on: root)
        addGYTBees(on: root)
        addGYTDew(on: root)
        addGYTGrass(on: root)
        addGYTButterfly(on: root)
        addGYTStone(on: root)
        addGYTSoil(on: root)
        addGYTCloth(on: root)
        addGYTBase(on: root)
        addGYTShadow(on: root)
        polishSoftManureSkidBarnMossCrestMaterials(on: root)
    }

    private static func addGYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureSkidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYTStems(on root: SCNNode) {
        if root.childNode(withName: "htGYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureSkidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureSkidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYTBees(on root: SCNNode) {
        if root.childNode(withName: "htGYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureSkidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYTDew(on root: SCNNode) {
        if root.childNode(withName: "htGYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureSkidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureSkidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureSkidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYTStone(on root: SCNNode) {
        if root.childNode(withName: "htGYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureSkidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureSkidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureSkidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYTBase(on root: SCNNode) {
        if root.childNode(withName: "htGYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureSkidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManureSkidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureSkidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
