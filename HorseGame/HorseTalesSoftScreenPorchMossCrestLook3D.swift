import SceneKit
import UIKit

/// Soft HT SoftScreenPorchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScreenPorchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCiuBlooms(on: root)
        addCiuStems(on: root)
        addCiuLeaves(on: root)
        addCiuBees(on: root)
        addCiuDew(on: root)
        addCiuGrass(on: root)
        addCiuButterfly(on: root)
        addCiuStone(on: root)
        addCiuSoil(on: root)
        addCiuCloth(on: root)
        addCiuBase(on: root)
        addCiuShadow(on: root)
        polishSoftScreenPorchMossCrestMaterials(on: root)
    }

    private static func addCiuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCiuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScreenPorchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiuStems(on root: SCNNode) {
        if root.childNode(withName: "htCiuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScreenPorchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCiuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScreenPorchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCiuBees(on root: SCNNode) {
        if root.childNode(withName: "htCiuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScreenPorchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiuDew(on root: SCNNode) {
        if root.childNode(withName: "htCiuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScreenPorchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCiuGrass(on root: SCNNode) {
        if root.childNode(withName: "htCiuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScreenPorchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCiuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCiuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScreenPorchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiuStone(on root: SCNNode) {
        if root.childNode(withName: "htCiuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScreenPorchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiuSoil(on root: SCNNode) {
        if root.childNode(withName: "htCiuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenPorchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiuCloth(on root: SCNNode) {
        if root.childNode(withName: "htCiuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenPorchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiuBase(on root: SCNNode) {
        if root.childNode(withName: "htCiuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenPorchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiuShadow(on root: SCNNode) {
        if root.childNode(withName: "htCiuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScreenPorchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScreenPorchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
