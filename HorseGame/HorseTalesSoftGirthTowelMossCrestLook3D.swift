import SceneKit
import UIKit

/// Soft HT SoftGirthTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVTBlooms(on: root)
        addHVTStems(on: root)
        addHVTLeaves(on: root)
        addHVTBees(on: root)
        addHVTDew(on: root)
        addHVTGrass(on: root)
        addHVTButterfly(on: root)
        addHVTStone(on: root)
        addHVTSoil(on: root)
        addHVTCloth(on: root)
        addHVTBase(on: root)
        addHVTShadow(on: root)
        polishSoftGirthTowelMossCrestMaterials(on: root)
    }

    private static func addHVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVTStems(on root: SCNNode) {
        if root.childNode(withName: "htHVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVTBees(on root: SCNNode) {
        if root.childNode(withName: "htHVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVTDew(on root: SCNNode) {
        if root.childNode(withName: "htHVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVTStone(on root: SCNNode) {
        if root.childNode(withName: "htHVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVTBase(on root: SCNNode) {
        if root.childNode(withName: "htHVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
