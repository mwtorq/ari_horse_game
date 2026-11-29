import SceneKit
import UIKit

/// Soft HT SoftBarnAisleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnAisleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNWBlooms(on: root)
        addGNWStems(on: root)
        addGNWLeaves(on: root)
        addGNWBees(on: root)
        addGNWDew(on: root)
        addGNWGrass(on: root)
        addGNWButterfly(on: root)
        addGNWStone(on: root)
        addGNWSoil(on: root)
        addGNWCloth(on: root)
        addGNWBase(on: root)
        addGNWShadow(on: root)
        polishSoftBarnAisleBarnMossCrestMaterials(on: root)
    }

    private static func addGNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnAisleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNWStems(on root: SCNNode) {
        if root.childNode(withName: "htGNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnAisleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnAisleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNWBees(on root: SCNNode) {
        if root.childNode(withName: "htGNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnAisleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNWDew(on root: SCNNode) {
        if root.childNode(withName: "htGNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnAisleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnAisleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnAisleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNWStone(on root: SCNNode) {
        if root.childNode(withName: "htGNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnAisleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNWBase(on root: SCNNode) {
        if root.childNode(withName: "htGNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAisleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnAisleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
