import SceneKit
import UIKit

/// Soft HT SoftCoreRollBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreRollBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYEBlooms(on: root)
        addJYEStems(on: root)
        addJYELeaves(on: root)
        addJYEBees(on: root)
        addJYEDew(on: root)
        addJYEGrass(on: root)
        addJYEButterfly(on: root)
        addJYEStone(on: root)
        addJYESoil(on: root)
        addJYECloth(on: root)
        addJYEBase(on: root)
        addJYEShadow(on: root)
        polishSoftCoreRollBarnMossCrestMaterials(on: root)
    }

    private static func addJYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreRollBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYEStems(on root: SCNNode) {
        if root.childNode(withName: "htJYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreRollBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreRollBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYEBees(on root: SCNNode) {
        if root.childNode(withName: "htJYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreRollBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYEDew(on root: SCNNode) {
        if root.childNode(withName: "htJYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreRollBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreRollBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreRollBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYEStone(on root: SCNNode) {
        if root.childNode(withName: "htJYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreRollBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYESoil(on root: SCNNode) {
        if root.childNode(withName: "htJYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRollBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYECloth(on root: SCNNode) {
        if root.childNode(withName: "htJYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRollBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYEBase(on root: SCNNode) {
        if root.childNode(withName: "htJYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRollBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRollBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreRollBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
