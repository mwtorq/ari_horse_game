import SceneKit
import UIKit

/// Soft HT SoftToorDalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToorDalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACWBlooms(on: root)
        addACWStems(on: root)
        addACWLeaves(on: root)
        addACWBees(on: root)
        addACWDew(on: root)
        addACWGrass(on: root)
        addACWButterfly(on: root)
        addACWStone(on: root)
        addACWSoil(on: root)
        addACWCloth(on: root)
        addACWBase(on: root)
        addACWShadow(on: root)
        polishSoftToorDalMossCrestMaterials(on: root)
    }

    private static func addACWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softToorDalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACWStems(on root: SCNNode) {
        if root.childNode(withName: "htACWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softToorDalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softToorDalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACWBees(on root: SCNNode) {
        if root.childNode(withName: "htACWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softToorDalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACWDew(on root: SCNNode) {
        if root.childNode(withName: "htACWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softToorDalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACWGrass(on root: SCNNode) {
        if root.childNode(withName: "htACWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softToorDalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softToorDalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACWStone(on root: SCNNode) {
        if root.childNode(withName: "htACWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softToorDalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACWSoil(on root: SCNNode) {
        if root.childNode(withName: "htACWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToorDalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACWCloth(on root: SCNNode) {
        if root.childNode(withName: "htACWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToorDalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACWBase(on root: SCNNode) {
        if root.childNode(withName: "htACWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToorDalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACWShadow(on root: SCNNode) {
        if root.childNode(withName: "htACWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToorDalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToorDalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
