import SceneKit
import UIKit

/// Soft HT SoftJumpStandardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpStandardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDWBlooms(on: root)
        addHDWStems(on: root)
        addHDWLeaves(on: root)
        addHDWBees(on: root)
        addHDWDew(on: root)
        addHDWGrass(on: root)
        addHDWButterfly(on: root)
        addHDWStone(on: root)
        addHDWSoil(on: root)
        addHDWCloth(on: root)
        addHDWBase(on: root)
        addHDWShadow(on: root)
        polishSoftJumpStandardBarnMossCrestMaterials(on: root)
    }

    private static func addHDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpStandardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDWStems(on root: SCNNode) {
        if root.childNode(withName: "htHDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpStandardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpStandardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDWBees(on root: SCNNode) {
        if root.childNode(withName: "htHDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpStandardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDWDew(on root: SCNNode) {
        if root.childNode(withName: "htHDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpStandardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpStandardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpStandardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDWStone(on root: SCNNode) {
        if root.childNode(withName: "htHDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpStandardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpStandardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpStandardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDWBase(on root: SCNNode) {
        if root.childNode(withName: "htHDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpStandardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpStandardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpStandardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
