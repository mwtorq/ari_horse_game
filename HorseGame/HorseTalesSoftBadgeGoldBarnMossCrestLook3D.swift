import SceneKit
import UIKit

/// Soft HT SoftBadgeGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMEBlooms(on: root)
        addJMEStems(on: root)
        addJMELeaves(on: root)
        addJMEBees(on: root)
        addJMEDew(on: root)
        addJMEGrass(on: root)
        addJMEButterfly(on: root)
        addJMEStone(on: root)
        addJMESoil(on: root)
        addJMECloth(on: root)
        addJMEBase(on: root)
        addJMEShadow(on: root)
        polishSoftBadgeGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMEStems(on root: SCNNode) {
        if root.childNode(withName: "htJMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMEBees(on root: SCNNode) {
        if root.childNode(withName: "htJMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMEDew(on root: SCNNode) {
        if root.childNode(withName: "htJMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMEStone(on root: SCNNode) {
        if root.childNode(withName: "htJMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMESoil(on root: SCNNode) {
        if root.childNode(withName: "htJMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMECloth(on root: SCNNode) {
        if root.childNode(withName: "htJMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMEBase(on root: SCNNode) {
        if root.childNode(withName: "htJMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
