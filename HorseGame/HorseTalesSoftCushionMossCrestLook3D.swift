import SceneKit
import UIKit

/// Soft HT SoftCushionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCushionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCuuBlooms(on: root)
        addCuuStems(on: root)
        addCuuLeaves(on: root)
        addCuuBees(on: root)
        addCuuDew(on: root)
        addCuuGrass(on: root)
        addCuuButterfly(on: root)
        addCuuStone(on: root)
        addCuuSoil(on: root)
        addCuuCloth(on: root)
        addCuuBase(on: root)
        addCuuShadow(on: root)
        polishSoftCushionMossCrestMaterials(on: root)
    }

    private static func addCuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCushionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuuStems(on root: SCNNode) {
        if root.childNode(withName: "htCuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCushionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCushionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCuuBees(on root: SCNNode) {
        if root.childNode(withName: "htCuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCushionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuuDew(on root: SCNNode) {
        if root.childNode(withName: "htCuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCushionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htCuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCushionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCushionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuuStone(on root: SCNNode) {
        if root.childNode(withName: "htCuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCushionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htCuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCushionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htCuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCushionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuuBase(on root: SCNNode) {
        if root.childNode(withName: "htCuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCushionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htCuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCushionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCushionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
