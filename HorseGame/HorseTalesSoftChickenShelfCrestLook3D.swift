import SceneKit
import UIKit

/// Soft HT SoftChickenShelfCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickenShelfCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHuuBlooms(on: root)
        addHuuStems(on: root)
        addHuuLeaves(on: root)
        addHuuBees(on: root)
        addHuuDew(on: root)
        addHuuGrass(on: root)
        addHuuButterfly(on: root)
        addHuuStone(on: root)
        addHuuSoil(on: root)
        addHuuCloth(on: root)
        addHuuBase(on: root)
        addHuuShadow(on: root)
        polishSoftChickenShelfCrestMaterials(on: root)
    }

    private static func addHuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickenShelfCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHuuStems(on root: SCNNode) {
        if root.childNode(withName: "htHuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickenShelfCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickenShelfCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHuuBees(on root: SCNNode) {
        if root.childNode(withName: "htHuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickenShelfCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHuuDew(on root: SCNNode) {
        if root.childNode(withName: "htHuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickenShelfCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htHuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickenShelfCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickenShelfCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHuuStone(on root: SCNNode) {
        if root.childNode(withName: "htHuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickenShelfCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htHuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickenShelfCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htHuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickenShelfCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHuuBase(on root: SCNNode) {
        if root.childNode(withName: "htHuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickenShelfCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htHuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHuuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickenShelfCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickenShelfCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
