import SceneKit
import UIKit

/// Soft HT SoftLipEdgeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipEdgeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLTBlooms(on: root)
        addKLTStems(on: root)
        addKLTLeaves(on: root)
        addKLTBees(on: root)
        addKLTDew(on: root)
        addKLTGrass(on: root)
        addKLTButterfly(on: root)
        addKLTStone(on: root)
        addKLTSoil(on: root)
        addKLTCloth(on: root)
        addKLTBase(on: root)
        addKLTShadow(on: root)
        polishSoftLipEdgeBarnMossCrestMaterials(on: root)
    }

    private static func addKLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipEdgeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLTStems(on root: SCNNode) {
        if root.childNode(withName: "htKLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipEdgeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipEdgeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLTBees(on root: SCNNode) {
        if root.childNode(withName: "htKLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipEdgeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLTDew(on root: SCNNode) {
        if root.childNode(withName: "htKLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipEdgeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipEdgeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipEdgeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLTStone(on root: SCNNode) {
        if root.childNode(withName: "htKLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipEdgeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipEdgeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipEdgeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLTBase(on root: SCNNode) {
        if root.childNode(withName: "htKLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipEdgeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLipEdgeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipEdgeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
