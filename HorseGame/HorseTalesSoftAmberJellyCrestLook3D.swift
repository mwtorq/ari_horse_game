import SceneKit
import UIKit

/// Soft HT SoftAmberJellyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmberJellyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOuuBlooms(on: root)
        addOuuStems(on: root)
        addOuuLeaves(on: root)
        addOuuBees(on: root)
        addOuuDew(on: root)
        addOuuGrass(on: root)
        addOuuButterfly(on: root)
        addOuuStone(on: root)
        addOuuSoil(on: root)
        addOuuCloth(on: root)
        addOuuBase(on: root)
        addOuuShadow(on: root)
        polishSoftAmberJellyCrestMaterials(on: root)
    }

    private static func addOuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmberJellyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOuuStems(on root: SCNNode) {
        if root.childNode(withName: "htOuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmberJellyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmberJellyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOuuBees(on root: SCNNode) {
        if root.childNode(withName: "htOuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmberJellyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOuuDew(on root: SCNNode) {
        if root.childNode(withName: "htOuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmberJellyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htOuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmberJellyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmberJellyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOuuStone(on root: SCNNode) {
        if root.childNode(withName: "htOuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmberJellyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htOuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmberJellyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htOuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmberJellyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOuuBase(on root: SCNNode) {
        if root.childNode(withName: "htOuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmberJellyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htOuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOuuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAmberJellyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmberJellyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
