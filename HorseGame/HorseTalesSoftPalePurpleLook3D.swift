import SceneKit
import UIKit

/// Soft HT SoftPalePurple accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPalePurpleLook3D {

    static func applyAll(on root: SCNNode) {
        addPppBlooms(on: root)
        addPppStems(on: root)
        addPppLeaves(on: root)
        addPppBees(on: root)
        addPppDew(on: root)
        addPppGrass(on: root)
        addPppButterfly(on: root)
        addPppStone(on: root)
        addPppSoil(on: root)
        addPppCloth(on: root)
        addPppBase(on: root)
        addPppShadow(on: root)
        polishSoftPalePurpleMaterials(on: root)
    }

    private static func addPppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPalePurpleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPppStems(on root: SCNNode) {
        if root.childNode(withName: "htPppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPalePurpleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPalePurpleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPppBees(on root: SCNNode) {
        if root.childNode(withName: "htPppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPalePurpleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPppDew(on root: SCNNode) {
        if root.childNode(withName: "htPppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPalePurpleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPppGrass(on root: SCNNode) {
        if root.childNode(withName: "htPppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPalePurpleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPalePurpleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPppStone(on root: SCNNode) {
        if root.childNode(withName: "htPppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPalePurpleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPppSoil(on root: SCNNode) {
        if root.childNode(withName: "htPppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPppCloth(on root: SCNNode) {
        if root.childNode(withName: "htPppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPppBase(on root: SCNNode) {
        if root.childNode(withName: "htPppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPppShadow(on root: SCNNode) {
        if root.childNode(withName: "htPppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPppShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPalePurpleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPalePurpleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
