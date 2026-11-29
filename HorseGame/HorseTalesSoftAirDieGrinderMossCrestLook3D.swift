import SceneKit
import UIKit

/// Soft HT SoftAirDieGrinderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirDieGrinderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKWBlooms(on: root)
        addEKWStems(on: root)
        addEKWLeaves(on: root)
        addEKWBees(on: root)
        addEKWDew(on: root)
        addEKWGrass(on: root)
        addEKWButterfly(on: root)
        addEKWStone(on: root)
        addEKWSoil(on: root)
        addEKWCloth(on: root)
        addEKWBase(on: root)
        addEKWShadow(on: root)
        polishSoftAirDieGrinderMossCrestMaterials(on: root)
    }

    private static func addEKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirDieGrinderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKWStems(on root: SCNNode) {
        if root.childNode(withName: "htEKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirDieGrinderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirDieGrinderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKWBees(on root: SCNNode) {
        if root.childNode(withName: "htEKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirDieGrinderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKWDew(on root: SCNNode) {
        if root.childNode(withName: "htEKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirDieGrinderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirDieGrinderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirDieGrinderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKWStone(on root: SCNNode) {
        if root.childNode(withName: "htEKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirDieGrinderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirDieGrinderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirDieGrinderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKWBase(on root: SCNNode) {
        if root.childNode(withName: "htEKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirDieGrinderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirDieGrinderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirDieGrinderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
