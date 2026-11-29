import SceneKit
import UIKit

/// Soft HT SoftStableBandageBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBandageBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZWBlooms(on: root)
        addFZWStems(on: root)
        addFZWLeaves(on: root)
        addFZWBees(on: root)
        addFZWDew(on: root)
        addFZWGrass(on: root)
        addFZWButterfly(on: root)
        addFZWStone(on: root)
        addFZWSoil(on: root)
        addFZWCloth(on: root)
        addFZWBase(on: root)
        addFZWShadow(on: root)
        polishSoftStableBandageBarnMossCrestMaterials(on: root)
    }

    private static func addFZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBandageBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZWStems(on root: SCNNode) {
        if root.childNode(withName: "htFZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBandageBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBandageBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZWBees(on root: SCNNode) {
        if root.childNode(withName: "htFZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBandageBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZWDew(on root: SCNNode) {
        if root.childNode(withName: "htFZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBandageBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBandageBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBandageBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZWStone(on root: SCNNode) {
        if root.childNode(withName: "htFZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBandageBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZWBase(on root: SCNNode) {
        if root.childNode(withName: "htFZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBandageBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBandageBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
