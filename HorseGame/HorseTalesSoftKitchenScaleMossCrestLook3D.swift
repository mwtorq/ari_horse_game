import SceneKit
import UIKit

/// Soft HT SoftKitchenScaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKitchenScaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVHBlooms(on: root)
        addDVHStems(on: root)
        addDVHLeaves(on: root)
        addDVHBees(on: root)
        addDVHDew(on: root)
        addDVHGrass(on: root)
        addDVHButterfly(on: root)
        addDVHStone(on: root)
        addDVHSoil(on: root)
        addDVHCloth(on: root)
        addDVHBase(on: root)
        addDVHShadow(on: root)
        polishSoftKitchenScaleMossCrestMaterials(on: root)
    }

    private static func addDVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKitchenScaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVHStems(on root: SCNNode) {
        if root.childNode(withName: "htDVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKitchenScaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKitchenScaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVHBees(on root: SCNNode) {
        if root.childNode(withName: "htDVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKitchenScaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVHDew(on root: SCNNode) {
        if root.childNode(withName: "htDVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKitchenScaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKitchenScaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKitchenScaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVHStone(on root: SCNNode) {
        if root.childNode(withName: "htDVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKitchenScaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKitchenScaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKitchenScaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVHBase(on root: SCNNode) {
        if root.childNode(withName: "htDVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKitchenScaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKitchenScaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKitchenScaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
