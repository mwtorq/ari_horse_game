import SceneKit
import UIKit

/// Soft HT SoftTeeAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeeAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMWBlooms(on: root)
        addEMWStems(on: root)
        addEMWLeaves(on: root)
        addEMWBees(on: root)
        addEMWDew(on: root)
        addEMWGrass(on: root)
        addEMWButterfly(on: root)
        addEMWStone(on: root)
        addEMWSoil(on: root)
        addEMWCloth(on: root)
        addEMWBase(on: root)
        addEMWShadow(on: root)
        polishSoftTeeAirMossCrestMaterials(on: root)
    }

    private static func addEMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeeAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMWStems(on root: SCNNode) {
        if root.childNode(withName: "htEMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeeAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeeAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMWBees(on root: SCNNode) {
        if root.childNode(withName: "htEMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeeAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMWDew(on root: SCNNode) {
        if root.childNode(withName: "htEMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeeAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeeAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeeAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMWStone(on root: SCNNode) {
        if root.childNode(withName: "htEMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeeAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMWBase(on root: SCNNode) {
        if root.childNode(withName: "htEMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeeAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
