import SceneKit
import UIKit

/// Soft HT SoftOwlPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOwlPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOWBlooms(on: root)
        addBOWStems(on: root)
        addBOWLeaves(on: root)
        addBOWBees(on: root)
        addBOWDew(on: root)
        addBOWGrass(on: root)
        addBOWButterfly(on: root)
        addBOWStone(on: root)
        addBOWSoil(on: root)
        addBOWCloth(on: root)
        addBOWBase(on: root)
        addBOWShadow(on: root)
        polishSoftOwlPigeonMossCrestMaterials(on: root)
    }

    private static func addBOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOwlPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOWStems(on root: SCNNode) {
        if root.childNode(withName: "htBOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOwlPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOwlPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOWBees(on root: SCNNode) {
        if root.childNode(withName: "htBOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOwlPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOWDew(on root: SCNNode) {
        if root.childNode(withName: "htBOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOwlPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOwlPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOwlPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOWStone(on root: SCNNode) {
        if root.childNode(withName: "htBOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOwlPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOwlPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOwlPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOWBase(on root: SCNNode) {
        if root.childNode(withName: "htBOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOwlPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOwlPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOwlPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
