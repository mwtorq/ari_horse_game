import SceneKit
import UIKit

/// Soft HT SoftSnaffleBitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnaffleBitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHWBlooms(on: root)
        addFHWStems(on: root)
        addFHWLeaves(on: root)
        addFHWBees(on: root)
        addFHWDew(on: root)
        addFHWGrass(on: root)
        addFHWButterfly(on: root)
        addFHWStone(on: root)
        addFHWSoil(on: root)
        addFHWCloth(on: root)
        addFHWBase(on: root)
        addFHWShadow(on: root)
        polishSoftSnaffleBitBarnMossCrestMaterials(on: root)
    }

    private static func addFHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnaffleBitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHWStems(on root: SCNNode) {
        if root.childNode(withName: "htFHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnaffleBitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnaffleBitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHWBees(on root: SCNNode) {
        if root.childNode(withName: "htFHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnaffleBitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHWDew(on root: SCNNode) {
        if root.childNode(withName: "htFHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnaffleBitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnaffleBitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnaffleBitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHWStone(on root: SCNNode) {
        if root.childNode(withName: "htFHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnaffleBitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnaffleBitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnaffleBitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHWBase(on root: SCNNode) {
        if root.childNode(withName: "htFHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnaffleBitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnaffleBitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnaffleBitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
