import SceneKit
import UIKit

/// Soft HT SoftSashClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISWBlooms(on: root)
        addISWStems(on: root)
        addISWLeaves(on: root)
        addISWBees(on: root)
        addISWDew(on: root)
        addISWGrass(on: root)
        addISWButterfly(on: root)
        addISWStone(on: root)
        addISWSoil(on: root)
        addISWCloth(on: root)
        addISWBase(on: root)
        addISWShadow(on: root)
        polishSoftSashClothMossCrestMaterials(on: root)
    }

    private static func addISWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISWStems(on root: SCNNode) {
        if root.childNode(withName: "htISWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISWBees(on root: SCNNode) {
        if root.childNode(withName: "htISWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISWDew(on root: SCNNode) {
        if root.childNode(withName: "htISWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISWGrass(on root: SCNNode) {
        if root.childNode(withName: "htISWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISWStone(on root: SCNNode) {
        if root.childNode(withName: "htISWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISWSoil(on root: SCNNode) {
        if root.childNode(withName: "htISWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISWCloth(on root: SCNNode) {
        if root.childNode(withName: "htISWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISWBase(on root: SCNNode) {
        if root.childNode(withName: "htISWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISWShadow(on root: SCNNode) {
        if root.childNode(withName: "htISWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
