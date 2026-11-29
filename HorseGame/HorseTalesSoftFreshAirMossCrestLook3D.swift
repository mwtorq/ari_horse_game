import SceneKit
import UIKit

/// Soft HT SoftFreshAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFreshAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVasBlooms(on: root)
        addVasStems(on: root)
        addVasLeaves(on: root)
        addVasBees(on: root)
        addVasDew(on: root)
        addVasGrass(on: root)
        addVasButterfly(on: root)
        addVasStone(on: root)
        addVasSoil(on: root)
        addVasCloth(on: root)
        addVasBase(on: root)
        addVasShadow(on: root)
        polishSoftFreshAirMossCrestMaterials(on: root)
    }

    private static func addVasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFreshAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVasStems(on root: SCNNode) {
        if root.childNode(withName: "htVasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFreshAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFreshAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVasBees(on root: SCNNode) {
        if root.childNode(withName: "htVasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFreshAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVasDew(on root: SCNNode) {
        if root.childNode(withName: "htVasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFreshAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVasGrass(on root: SCNNode) {
        if root.childNode(withName: "htVasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFreshAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFreshAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVasStone(on root: SCNNode) {
        if root.childNode(withName: "htVasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFreshAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVasSoil(on root: SCNNode) {
        if root.childNode(withName: "htVasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreshAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVasCloth(on root: SCNNode) {
        if root.childNode(withName: "htVasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreshAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVasBase(on root: SCNNode) {
        if root.childNode(withName: "htVasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreshAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVasShadow(on root: SCNNode) {
        if root.childNode(withName: "htVasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVasShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreshAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFreshAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
