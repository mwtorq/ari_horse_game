import SceneKit
import UIKit

/// Soft HT SoftSkiPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkiPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUyjBlooms(on: root)
        addUyjStems(on: root)
        addUyjLeaves(on: root)
        addUyjBees(on: root)
        addUyjDew(on: root)
        addUyjGrass(on: root)
        addUyjButterfly(on: root)
        addUyjStone(on: root)
        addUyjSoil(on: root)
        addUyjCloth(on: root)
        addUyjBase(on: root)
        addUyjShadow(on: root)
        polishSoftSkiPoleMossCrestMaterials(on: root)
    }

    private static func addUyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkiPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyjStems(on root: SCNNode) {
        if root.childNode(withName: "htUyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkiPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkiPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUyjBees(on root: SCNNode) {
        if root.childNode(withName: "htUyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkiPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyjDew(on root: SCNNode) {
        if root.childNode(withName: "htUyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkiPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htUyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkiPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkiPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyjStone(on root: SCNNode) {
        if root.childNode(withName: "htUyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkiPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htUyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkiPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htUyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkiPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyjBase(on root: SCNNode) {
        if root.childNode(withName: "htUyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkiPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htUyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkiPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkiPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
