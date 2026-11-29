import SceneKit
import UIKit

/// Soft HT SoftCedarWaxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCedarWaxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJABlooms(on: root)
        addBJAStems(on: root)
        addBJALeaves(on: root)
        addBJABees(on: root)
        addBJADew(on: root)
        addBJAGrass(on: root)
        addBJAButterfly(on: root)
        addBJAStone(on: root)
        addBJASoil(on: root)
        addBJACloth(on: root)
        addBJABase(on: root)
        addBJAShadow(on: root)
        polishSoftCedarWaxMossCrestMaterials(on: root)
    }

    private static func addBJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCedarWaxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJAStems(on root: SCNNode) {
        if root.childNode(withName: "htBJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCedarWaxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCedarWaxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJABees(on root: SCNNode) {
        if root.childNode(withName: "htBJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCedarWaxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJADew(on root: SCNNode) {
        if root.childNode(withName: "htBJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCedarWaxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCedarWaxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCedarWaxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJAStone(on root: SCNNode) {
        if root.childNode(withName: "htBJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCedarWaxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJASoil(on root: SCNNode) {
        if root.childNode(withName: "htBJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCedarWaxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJACloth(on root: SCNNode) {
        if root.childNode(withName: "htBJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCedarWaxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJABase(on root: SCNNode) {
        if root.childNode(withName: "htBJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCedarWaxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCedarWaxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCedarWaxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
