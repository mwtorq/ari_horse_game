import SceneKit
import UIKit

/// Soft HT SoftFireplaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFireplaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZyjBlooms(on: root)
        addZyjStems(on: root)
        addZyjLeaves(on: root)
        addZyjBees(on: root)
        addZyjDew(on: root)
        addZyjGrass(on: root)
        addZyjButterfly(on: root)
        addZyjStone(on: root)
        addZyjSoil(on: root)
        addZyjCloth(on: root)
        addZyjBase(on: root)
        addZyjShadow(on: root)
        polishSoftFireplaceMossCrestMaterials(on: root)
    }

    private static func addZyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFireplaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyjStems(on root: SCNNode) {
        if root.childNode(withName: "htZyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFireplaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFireplaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZyjBees(on root: SCNNode) {
        if root.childNode(withName: "htZyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFireplaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyjDew(on root: SCNNode) {
        if root.childNode(withName: "htZyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFireplaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htZyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFireplaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFireplaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyjStone(on root: SCNNode) {
        if root.childNode(withName: "htZyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFireplaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htZyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFireplaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htZyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFireplaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyjBase(on root: SCNNode) {
        if root.childNode(withName: "htZyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFireplaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htZyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFireplaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFireplaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
