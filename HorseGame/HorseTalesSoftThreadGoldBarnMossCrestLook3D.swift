import SceneKit
import UIKit

/// Soft HT SoftThreadGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYMBlooms(on: root)
        addJYMStems(on: root)
        addJYMLeaves(on: root)
        addJYMBees(on: root)
        addJYMDew(on: root)
        addJYMGrass(on: root)
        addJYMButterfly(on: root)
        addJYMStone(on: root)
        addJYMSoil(on: root)
        addJYMCloth(on: root)
        addJYMBase(on: root)
        addJYMShadow(on: root)
        polishSoftThreadGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYMStems(on root: SCNNode) {
        if root.childNode(withName: "htJYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYMBees(on root: SCNNode) {
        if root.childNode(withName: "htJYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYMDew(on root: SCNNode) {
        if root.childNode(withName: "htJYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYMStone(on root: SCNNode) {
        if root.childNode(withName: "htJYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYMBase(on root: SCNNode) {
        if root.childNode(withName: "htJYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
