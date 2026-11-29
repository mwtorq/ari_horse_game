import SceneKit
import UIKit

/// Soft HT SoftDaldiniaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDaldiniaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZawBlooms(on: root)
        addZawStems(on: root)
        addZawLeaves(on: root)
        addZawBees(on: root)
        addZawDew(on: root)
        addZawGrass(on: root)
        addZawButterfly(on: root)
        addZawStone(on: root)
        addZawSoil(on: root)
        addZawCloth(on: root)
        addZawBase(on: root)
        addZawShadow(on: root)
        polishSoftDaldiniaCrestMaterials(on: root)
    }

    private static func addZawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDaldiniaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZawStems(on root: SCNNode) {
        if root.childNode(withName: "htZawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDaldiniaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDaldiniaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZawBees(on root: SCNNode) {
        if root.childNode(withName: "htZawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDaldiniaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZawDew(on root: SCNNode) {
        if root.childNode(withName: "htZawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDaldiniaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZawGrass(on root: SCNNode) {
        if root.childNode(withName: "htZawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDaldiniaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDaldiniaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZawStone(on root: SCNNode) {
        if root.childNode(withName: "htZawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDaldiniaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZawSoil(on root: SCNNode) {
        if root.childNode(withName: "htZawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaldiniaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZawCloth(on root: SCNNode) {
        if root.childNode(withName: "htZawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaldiniaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZawBase(on root: SCNNode) {
        if root.childNode(withName: "htZawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaldiniaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZawShadow(on root: SCNNode) {
        if root.childNode(withName: "htZawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZawShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDaldiniaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDaldiniaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
