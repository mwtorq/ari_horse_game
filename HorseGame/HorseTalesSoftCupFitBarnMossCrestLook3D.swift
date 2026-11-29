import SceneKit
import UIKit

/// Soft HT SoftCupFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCWBlooms(on: root)
        addJCWStems(on: root)
        addJCWLeaves(on: root)
        addJCWBees(on: root)
        addJCWDew(on: root)
        addJCWGrass(on: root)
        addJCWButterfly(on: root)
        addJCWStone(on: root)
        addJCWSoil(on: root)
        addJCWCloth(on: root)
        addJCWBase(on: root)
        addJCWShadow(on: root)
        polishSoftCupFitBarnMossCrestMaterials(on: root)
    }

    private static func addJCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCWStems(on root: SCNNode) {
        if root.childNode(withName: "htJCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCWBees(on root: SCNNode) {
        if root.childNode(withName: "htJCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCWDew(on root: SCNNode) {
        if root.childNode(withName: "htJCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCWStone(on root: SCNNode) {
        if root.childNode(withName: "htJCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCWBase(on root: SCNNode) {
        if root.childNode(withName: "htJCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCupFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
