import SceneKit
import UIKit

/// Soft HT SoftFuelStabilizerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuelStabilizerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDWBlooms(on: root)
        addEDWStems(on: root)
        addEDWLeaves(on: root)
        addEDWBees(on: root)
        addEDWDew(on: root)
        addEDWGrass(on: root)
        addEDWButterfly(on: root)
        addEDWStone(on: root)
        addEDWSoil(on: root)
        addEDWCloth(on: root)
        addEDWBase(on: root)
        addEDWShadow(on: root)
        polishSoftFuelStabilizerMossCrestMaterials(on: root)
    }

    private static func addEDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuelStabilizerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDWStems(on root: SCNNode) {
        if root.childNode(withName: "htEDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuelStabilizerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuelStabilizerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDWBees(on root: SCNNode) {
        if root.childNode(withName: "htEDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuelStabilizerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDWDew(on root: SCNNode) {
        if root.childNode(withName: "htEDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuelStabilizerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuelStabilizerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuelStabilizerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDWStone(on root: SCNNode) {
        if root.childNode(withName: "htEDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuelStabilizerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFuelStabilizerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFuelStabilizerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDWBase(on root: SCNNode) {
        if root.childNode(withName: "htEDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFuelStabilizerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFuelStabilizerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuelStabilizerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
