import SceneKit
import UIKit

/// Soft HT SoftStirrupCageRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupCageRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMYBlooms(on: root)
        addGMYStems(on: root)
        addGMYLeaves(on: root)
        addGMYBees(on: root)
        addGMYDew(on: root)
        addGMYGrass(on: root)
        addGMYButterfly(on: root)
        addGMYStone(on: root)
        addGMYSoil(on: root)
        addGMYCloth(on: root)
        addGMYBase(on: root)
        addGMYShadow(on: root)
        polishSoftStirrupCageRaceMossCrestMaterials(on: root)
    }

    private static func addGMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupCageRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMYStems(on root: SCNNode) {
        if root.childNode(withName: "htGMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupCageRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupCageRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMYBees(on root: SCNNode) {
        if root.childNode(withName: "htGMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupCageRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMYDew(on root: SCNNode) {
        if root.childNode(withName: "htGMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupCageRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupCageRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupCageRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMYStone(on root: SCNNode) {
        if root.childNode(withName: "htGMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupCageRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupCageRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupCageRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMYBase(on root: SCNNode) {
        if root.childNode(withName: "htGMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupCageRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupCageRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupCageRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
