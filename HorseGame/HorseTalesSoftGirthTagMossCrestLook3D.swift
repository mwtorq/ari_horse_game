import SceneKit
import UIKit

/// Soft HT SoftGirthTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVWBlooms(on: root)
        addHVWStems(on: root)
        addHVWLeaves(on: root)
        addHVWBees(on: root)
        addHVWDew(on: root)
        addHVWGrass(on: root)
        addHVWButterfly(on: root)
        addHVWStone(on: root)
        addHVWSoil(on: root)
        addHVWCloth(on: root)
        addHVWBase(on: root)
        addHVWShadow(on: root)
        polishSoftGirthTagMossCrestMaterials(on: root)
    }

    private static func addHVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVWStems(on root: SCNNode) {
        if root.childNode(withName: "htHVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVWBees(on root: SCNNode) {
        if root.childNode(withName: "htHVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVWDew(on root: SCNNode) {
        if root.childNode(withName: "htHVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVWStone(on root: SCNNode) {
        if root.childNode(withName: "htHVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVWBase(on root: SCNNode) {
        if root.childNode(withName: "htHVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
