import SceneKit
import UIKit

/// Soft HT SoftReinGripBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinGripBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTWBlooms(on: root)
        addHTWStems(on: root)
        addHTWLeaves(on: root)
        addHTWBees(on: root)
        addHTWDew(on: root)
        addHTWGrass(on: root)
        addHTWButterfly(on: root)
        addHTWStone(on: root)
        addHTWSoil(on: root)
        addHTWCloth(on: root)
        addHTWBase(on: root)
        addHTWShadow(on: root)
        polishSoftReinGripBarnMossCrestMaterials(on: root)
    }

    private static func addHTWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinGripBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTWStems(on root: SCNNode) {
        if root.childNode(withName: "htHTWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinGripBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinGripBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTWBees(on root: SCNNode) {
        if root.childNode(withName: "htHTWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinGripBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTWDew(on root: SCNNode) {
        if root.childNode(withName: "htHTWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinGripBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinGripBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinGripBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTWStone(on root: SCNNode) {
        if root.childNode(withName: "htHTWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinGripBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinGripBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinGripBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTWBase(on root: SCNNode) {
        if root.childNode(withName: "htHTWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinGripBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinGripBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinGripBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
