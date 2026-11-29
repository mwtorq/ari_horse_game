import SceneKit
import UIKit

/// Soft HT SoftFoxtailCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoxtailCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFxuBlooms(on: root)
        addFxuStems(on: root)
        addFxuLeaves(on: root)
        addFxuBees(on: root)
        addFxuDew(on: root)
        addFxuGrass(on: root)
        addFxuButterfly(on: root)
        addFxuStone(on: root)
        addFxuSoil(on: root)
        addFxuCloth(on: root)
        addFxuBase(on: root)
        addFxuShadow(on: root)
        polishSoftFoxtailCrestMaterials(on: root)
    }

    private static func addFxuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFxuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoxtailCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxuStems(on root: SCNNode) {
        if root.childNode(withName: "htFxuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoxtailCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFxuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFxuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoxtailCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFxuBees(on root: SCNNode) {
        if root.childNode(withName: "htFxuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoxtailCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxuDew(on root: SCNNode) {
        if root.childNode(withName: "htFxuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoxtailCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFxuGrass(on root: SCNNode) {
        if root.childNode(withName: "htFxuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoxtailCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFxuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFxuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoxtailCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxuStone(on root: SCNNode) {
        if root.childNode(withName: "htFxuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoxtailCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFxuSoil(on root: SCNNode) {
        if root.childNode(withName: "htFxuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxtailCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFxuCloth(on root: SCNNode) {
        if root.childNode(withName: "htFxuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxtailCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFxuBase(on root: SCNNode) {
        if root.childNode(withName: "htFxuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxtailCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFxuShadow(on root: SCNNode) {
        if root.childNode(withName: "htFxuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxuShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFoxtailCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoxtailCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
