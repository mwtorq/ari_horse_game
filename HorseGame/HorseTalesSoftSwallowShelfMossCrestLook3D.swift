import SceneKit
import UIKit

/// Soft HT SoftSwallowShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwallowShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKWBlooms(on: root)
        addBKWStems(on: root)
        addBKWLeaves(on: root)
        addBKWBees(on: root)
        addBKWDew(on: root)
        addBKWGrass(on: root)
        addBKWButterfly(on: root)
        addBKWStone(on: root)
        addBKWSoil(on: root)
        addBKWCloth(on: root)
        addBKWBase(on: root)
        addBKWShadow(on: root)
        polishSoftSwallowShelfMossCrestMaterials(on: root)
    }

    private static func addBKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwallowShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKWStems(on root: SCNNode) {
        if root.childNode(withName: "htBKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwallowShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwallowShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKWBees(on root: SCNNode) {
        if root.childNode(withName: "htBKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwallowShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKWDew(on root: SCNNode) {
        if root.childNode(withName: "htBKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwallowShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwallowShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwallowShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKWStone(on root: SCNNode) {
        if root.childNode(withName: "htBKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwallowShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwallowShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwallowShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKWBase(on root: SCNNode) {
        if root.childNode(withName: "htBKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwallowShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSwallowShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwallowShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
