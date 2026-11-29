import SceneKit
import UIKit

/// Soft HT SoftRodClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJABlooms(on: root)
        addKJAStems(on: root)
        addKJALeaves(on: root)
        addKJABees(on: root)
        addKJADew(on: root)
        addKJAGrass(on: root)
        addKJAButterfly(on: root)
        addKJAStone(on: root)
        addKJASoil(on: root)
        addKJACloth(on: root)
        addKJABase(on: root)
        addKJAShadow(on: root)
        polishSoftRodClockBarnMossCrestMaterials(on: root)
    }

    private static func addKJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJAStems(on root: SCNNode) {
        if root.childNode(withName: "htKJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJABees(on root: SCNNode) {
        if root.childNode(withName: "htKJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJADew(on root: SCNNode) {
        if root.childNode(withName: "htKJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJAStone(on root: SCNNode) {
        if root.childNode(withName: "htKJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJASoil(on root: SCNNode) {
        if root.childNode(withName: "htKJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJACloth(on root: SCNNode) {
        if root.childNode(withName: "htKJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJABase(on root: SCNNode) {
        if root.childNode(withName: "htKJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRodClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
