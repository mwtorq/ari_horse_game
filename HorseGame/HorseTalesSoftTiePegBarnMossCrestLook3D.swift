import SceneKit
import UIKit

/// Soft HT SoftTiePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTiePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILTBlooms(on: root)
        addILTStems(on: root)
        addILTLeaves(on: root)
        addILTBees(on: root)
        addILTDew(on: root)
        addILTGrass(on: root)
        addILTButterfly(on: root)
        addILTStone(on: root)
        addILTSoil(on: root)
        addILTCloth(on: root)
        addILTBase(on: root)
        addILTShadow(on: root)
        polishSoftTiePegBarnMossCrestMaterials(on: root)
    }

    private static func addILTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTiePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILTStems(on root: SCNNode) {
        if root.childNode(withName: "htILTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTiePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTiePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILTBees(on root: SCNNode) {
        if root.childNode(withName: "htILTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTiePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILTDew(on root: SCNNode) {
        if root.childNode(withName: "htILTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTiePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILTGrass(on root: SCNNode) {
        if root.childNode(withName: "htILTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTiePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTiePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILTStone(on root: SCNNode) {
        if root.childNode(withName: "htILTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTiePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILTSoil(on root: SCNNode) {
        if root.childNode(withName: "htILTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTiePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILTCloth(on root: SCNNode) {
        if root.childNode(withName: "htILTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTiePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILTBase(on root: SCNNode) {
        if root.childNode(withName: "htILTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTiePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILTShadow(on root: SCNNode) {
        if root.childNode(withName: "htILTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTiePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTiePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
