import SceneKit
import UIKit

/// Soft HT SoftTinWhistleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTinWhistleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKkuBlooms(on: root)
        addKkuStems(on: root)
        addKkuLeaves(on: root)
        addKkuBees(on: root)
        addKkuDew(on: root)
        addKkuGrass(on: root)
        addKkuButterfly(on: root)
        addKkuStone(on: root)
        addKkuSoil(on: root)
        addKkuCloth(on: root)
        addKkuBase(on: root)
        addKkuShadow(on: root)
        polishSoftTinWhistleMossCrestMaterials(on: root)
    }

    private static func addKkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTinWhistleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKkuStems(on root: SCNNode) {
        if root.childNode(withName: "htKkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTinWhistleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTinWhistleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKkuBees(on root: SCNNode) {
        if root.childNode(withName: "htKkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTinWhistleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKkuDew(on root: SCNNode) {
        if root.childNode(withName: "htKkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTinWhistleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htKkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTinWhistleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTinWhistleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKkuStone(on root: SCNNode) {
        if root.childNode(withName: "htKkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTinWhistleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htKkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinWhistleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htKkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinWhistleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKkuBase(on root: SCNNode) {
        if root.childNode(withName: "htKkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinWhistleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htKkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKkuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTinWhistleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTinWhistleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
