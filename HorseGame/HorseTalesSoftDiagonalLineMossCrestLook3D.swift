import SceneKit
import UIKit

/// Soft HT SoftDiagonalLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiagonalLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZYBlooms(on: root)
        addAZYStems(on: root)
        addAZYLeaves(on: root)
        addAZYBees(on: root)
        addAZYDew(on: root)
        addAZYGrass(on: root)
        addAZYButterfly(on: root)
        addAZYStone(on: root)
        addAZYSoil(on: root)
        addAZYCloth(on: root)
        addAZYBase(on: root)
        addAZYShadow(on: root)
        polishSoftDiagonalLineMossCrestMaterials(on: root)
    }

    private static func addAZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiagonalLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZYStems(on root: SCNNode) {
        if root.childNode(withName: "htAZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiagonalLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiagonalLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZYBees(on root: SCNNode) {
        if root.childNode(withName: "htAZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiagonalLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZYDew(on root: SCNNode) {
        if root.childNode(withName: "htAZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiagonalLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiagonalLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiagonalLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZYStone(on root: SCNNode) {
        if root.childNode(withName: "htAZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiagonalLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZYBase(on root: SCNNode) {
        if root.childNode(withName: "htAZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZYShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiagonalLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiagonalLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
