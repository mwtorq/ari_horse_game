import SceneKit
import UIKit

/// Soft HT SoftRimWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHWBlooms(on: root)
        addKHWStems(on: root)
        addKHWLeaves(on: root)
        addKHWBees(on: root)
        addKHWDew(on: root)
        addKHWGrass(on: root)
        addKHWButterfly(on: root)
        addKHWStone(on: root)
        addKHWSoil(on: root)
        addKHWCloth(on: root)
        addKHWBase(on: root)
        addKHWShadow(on: root)
        polishSoftRimWashBarnMossCrestMaterials(on: root)
    }

    private static func addKHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHWStems(on root: SCNNode) {
        if root.childNode(withName: "htKHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHWBees(on root: SCNNode) {
        if root.childNode(withName: "htKHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHWDew(on root: SCNNode) {
        if root.childNode(withName: "htKHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHWStone(on root: SCNNode) {
        if root.childNode(withName: "htKHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHWBase(on root: SCNNode) {
        if root.childNode(withName: "htKHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
