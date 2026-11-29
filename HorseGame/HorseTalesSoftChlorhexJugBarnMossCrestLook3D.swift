import SceneKit
import UIKit

/// Soft HT SoftChlorhexJugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChlorhexJugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFXBlooms(on: root)
        addGFXStems(on: root)
        addGFXLeaves(on: root)
        addGFXBees(on: root)
        addGFXDew(on: root)
        addGFXGrass(on: root)
        addGFXButterfly(on: root)
        addGFXStone(on: root)
        addGFXSoil(on: root)
        addGFXCloth(on: root)
        addGFXBase(on: root)
        addGFXShadow(on: root)
        polishSoftChlorhexJugBarnMossCrestMaterials(on: root)
    }

    private static func addGFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChlorhexJugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFXStems(on root: SCNNode) {
        if root.childNode(withName: "htGFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChlorhexJugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChlorhexJugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFXBees(on root: SCNNode) {
        if root.childNode(withName: "htGFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChlorhexJugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFXDew(on root: SCNNode) {
        if root.childNode(withName: "htGFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChlorhexJugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChlorhexJugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChlorhexJugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFXStone(on root: SCNNode) {
        if root.childNode(withName: "htGFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChlorhexJugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChlorhexJugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChlorhexJugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFXBase(on root: SCNNode) {
        if root.childNode(withName: "htGFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChlorhexJugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChlorhexJugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChlorhexJugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
