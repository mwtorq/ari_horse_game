import SceneKit
import UIKit

/// Soft HT SoftCoenogoniumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoenogoniumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNnwBlooms(on: root)
        addNnwStems(on: root)
        addNnwLeaves(on: root)
        addNnwBees(on: root)
        addNnwDew(on: root)
        addNnwGrass(on: root)
        addNnwButterfly(on: root)
        addNnwStone(on: root)
        addNnwSoil(on: root)
        addNnwCloth(on: root)
        addNnwBase(on: root)
        addNnwShadow(on: root)
        polishSoftCoenogoniumCrestMaterials(on: root)
    }

    private static func addNnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoenogoniumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNnwStems(on root: SCNNode) {
        if root.childNode(withName: "htNnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoenogoniumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoenogoniumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNnwBees(on root: SCNNode) {
        if root.childNode(withName: "htNnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoenogoniumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNnwDew(on root: SCNNode) {
        if root.childNode(withName: "htNnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoenogoniumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoenogoniumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoenogoniumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNnwStone(on root: SCNNode) {
        if root.childNode(withName: "htNnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoenogoniumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoenogoniumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoenogoniumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNnwBase(on root: SCNNode) {
        if root.childNode(withName: "htNnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoenogoniumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNnwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoenogoniumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoenogoniumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
