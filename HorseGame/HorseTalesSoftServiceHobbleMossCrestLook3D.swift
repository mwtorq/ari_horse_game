import SceneKit
import UIKit

/// Soft HT SoftServiceHobbleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftServiceHobbleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNHBlooms(on: root)
        addCNHStems(on: root)
        addCNHLeaves(on: root)
        addCNHBees(on: root)
        addCNHDew(on: root)
        addCNHGrass(on: root)
        addCNHButterfly(on: root)
        addCNHStone(on: root)
        addCNHSoil(on: root)
        addCNHCloth(on: root)
        addCNHBase(on: root)
        addCNHShadow(on: root)
        polishSoftServiceHobbleMossCrestMaterials(on: root)
    }

    private static func addCNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softServiceHobbleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNHStems(on root: SCNNode) {
        if root.childNode(withName: "htCNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softServiceHobbleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softServiceHobbleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNHBees(on root: SCNNode) {
        if root.childNode(withName: "htCNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softServiceHobbleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNHDew(on root: SCNNode) {
        if root.childNode(withName: "htCNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softServiceHobbleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softServiceHobbleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softServiceHobbleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNHStone(on root: SCNNode) {
        if root.childNode(withName: "htCNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softServiceHobbleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServiceHobbleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServiceHobbleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNHBase(on root: SCNNode) {
        if root.childNode(withName: "htCNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServiceHobbleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNHShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServiceHobbleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftServiceHobbleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
