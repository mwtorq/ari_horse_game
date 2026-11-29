import SceneKit
import UIKit

/// Soft HT SoftSolderSleeveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolderSleeveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEHBlooms(on: root)
        addEEHStems(on: root)
        addEEHLeaves(on: root)
        addEEHBees(on: root)
        addEEHDew(on: root)
        addEEHGrass(on: root)
        addEEHButterfly(on: root)
        addEEHStone(on: root)
        addEEHSoil(on: root)
        addEEHCloth(on: root)
        addEEHBase(on: root)
        addEEHShadow(on: root)
        polishSoftSolderSleeveMossCrestMaterials(on: root)
    }

    private static func addEEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolderSleeveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEHStems(on root: SCNNode) {
        if root.childNode(withName: "htEEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolderSleeveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolderSleeveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEHBees(on root: SCNNode) {
        if root.childNode(withName: "htEEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolderSleeveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEHDew(on root: SCNNode) {
        if root.childNode(withName: "htEEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolderSleeveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolderSleeveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolderSleeveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEHStone(on root: SCNNode) {
        if root.childNode(withName: "htEEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolderSleeveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolderSleeveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolderSleeveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEHBase(on root: SCNNode) {
        if root.childNode(withName: "htEEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolderSleeveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSolderSleeveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolderSleeveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
