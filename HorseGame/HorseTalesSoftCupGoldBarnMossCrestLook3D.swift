import SceneKit
import UIKit

/// Soft HT SoftCupGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCIBlooms(on: root)
        addJCIStems(on: root)
        addJCILeaves(on: root)
        addJCIBees(on: root)
        addJCIDew(on: root)
        addJCIGrass(on: root)
        addJCIButterfly(on: root)
        addJCIStone(on: root)
        addJCISoil(on: root)
        addJCICloth(on: root)
        addJCIBase(on: root)
        addJCIShadow(on: root)
        polishSoftCupGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJCIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCIStems(on root: SCNNode) {
        if root.childNode(withName: "htJCIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCIBees(on root: SCNNode) {
        if root.childNode(withName: "htJCIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCIDew(on root: SCNNode) {
        if root.childNode(withName: "htJCIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCIStone(on root: SCNNode) {
        if root.childNode(withName: "htJCIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCISoil(on root: SCNNode) {
        if root.childNode(withName: "htJCISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCICloth(on root: SCNNode) {
        if root.childNode(withName: "htJCICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCIBase(on root: SCNNode) {
        if root.childNode(withName: "htJCIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
