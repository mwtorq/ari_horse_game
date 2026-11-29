import SceneKit
import UIKit

/// Soft HT SoftAwardGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZWBlooms(on: root)
        addIZWStems(on: root)
        addIZWLeaves(on: root)
        addIZWBees(on: root)
        addIZWDew(on: root)
        addIZWGrass(on: root)
        addIZWButterfly(on: root)
        addIZWStone(on: root)
        addIZWSoil(on: root)
        addIZWCloth(on: root)
        addIZWBase(on: root)
        addIZWShadow(on: root)
        polishSoftAwardGoldBarnMossCrestMaterials(on: root)
    }

    private static func addIZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZWStems(on root: SCNNode) {
        if root.childNode(withName: "htIZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZWBees(on root: SCNNode) {
        if root.childNode(withName: "htIZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZWDew(on root: SCNNode) {
        if root.childNode(withName: "htIZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZWStone(on root: SCNNode) {
        if root.childNode(withName: "htIZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZWBase(on root: SCNNode) {
        if root.childNode(withName: "htIZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
