import SceneKit
import UIKit

/// Soft HT SoftCrestGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUUBlooms(on: root)
        addJUUStems(on: root)
        addJUULeaves(on: root)
        addJUUBees(on: root)
        addJUUDew(on: root)
        addJUUGrass(on: root)
        addJUUButterfly(on: root)
        addJUUStone(on: root)
        addJUUSoil(on: root)
        addJUUCloth(on: root)
        addJUUBase(on: root)
        addJUUShadow(on: root)
        polishSoftCrestGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUUStems(on root: SCNNode) {
        if root.childNode(withName: "htJUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUUBees(on root: SCNNode) {
        if root.childNode(withName: "htJUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUUDew(on root: SCNNode) {
        if root.childNode(withName: "htJUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUUStone(on root: SCNNode) {
        if root.childNode(withName: "htJUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUUBase(on root: SCNNode) {
        if root.childNode(withName: "htJUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrestGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
