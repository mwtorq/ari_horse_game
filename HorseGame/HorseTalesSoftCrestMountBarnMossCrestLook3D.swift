import SceneKit
import UIKit

/// Soft HT SoftCrestMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVTBlooms(on: root)
        addJVTStems(on: root)
        addJVTLeaves(on: root)
        addJVTBees(on: root)
        addJVTDew(on: root)
        addJVTGrass(on: root)
        addJVTButterfly(on: root)
        addJVTStone(on: root)
        addJVTSoil(on: root)
        addJVTCloth(on: root)
        addJVTBase(on: root)
        addJVTShadow(on: root)
        polishSoftCrestMountBarnMossCrestMaterials(on: root)
    }

    private static func addJVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVTStems(on root: SCNNode) {
        if root.childNode(withName: "htJVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVTBees(on root: SCNNode) {
        if root.childNode(withName: "htJVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVTDew(on root: SCNNode) {
        if root.childNode(withName: "htJVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVTStone(on root: SCNNode) {
        if root.childNode(withName: "htJVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVTBase(on root: SCNNode) {
        if root.childNode(withName: "htJVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
