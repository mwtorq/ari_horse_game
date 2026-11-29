import SceneKit
import UIKit

/// Soft HT SoftHeelBulbWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeelBulbWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCWBlooms(on: root)
        addFCWStems(on: root)
        addFCWLeaves(on: root)
        addFCWBees(on: root)
        addFCWDew(on: root)
        addFCWGrass(on: root)
        addFCWButterfly(on: root)
        addFCWStone(on: root)
        addFCWSoil(on: root)
        addFCWCloth(on: root)
        addFCWBase(on: root)
        addFCWShadow(on: root)
        polishSoftHeelBulbWrapMossCrestMaterials(on: root)
    }

    private static func addFCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeelBulbWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCWStems(on root: SCNNode) {
        if root.childNode(withName: "htFCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeelBulbWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeelBulbWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCWBees(on root: SCNNode) {
        if root.childNode(withName: "htFCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeelBulbWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCWDew(on root: SCNNode) {
        if root.childNode(withName: "htFCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeelBulbWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeelBulbWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeelBulbWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCWStone(on root: SCNNode) {
        if root.childNode(withName: "htFCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeelBulbWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeelBulbWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeelBulbWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCWBase(on root: SCNNode) {
        if root.childNode(withName: "htFCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeelBulbWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeelBulbWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeelBulbWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
