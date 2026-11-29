import SceneKit
import UIKit

/// Soft HT SoftHardyHoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardyHoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCHBlooms(on: root)
        addCCHStems(on: root)
        addCCHLeaves(on: root)
        addCCHBees(on: root)
        addCCHDew(on: root)
        addCCHGrass(on: root)
        addCCHButterfly(on: root)
        addCCHStone(on: root)
        addCCHSoil(on: root)
        addCCHCloth(on: root)
        addCCHBase(on: root)
        addCCHShadow(on: root)
        polishSoftHardyHoleMossCrestMaterials(on: root)
    }

    private static func addCCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardyHoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCHStems(on root: SCNNode) {
        if root.childNode(withName: "htCCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardyHoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardyHoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCHBees(on root: SCNNode) {
        if root.childNode(withName: "htCCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardyHoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCHDew(on root: SCNNode) {
        if root.childNode(withName: "htCCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardyHoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardyHoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardyHoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCHStone(on root: SCNNode) {
        if root.childNode(withName: "htCCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardyHoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardyHoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardyHoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCHBase(on root: SCNNode) {
        if root.childNode(withName: "htCCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardyHoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHardyHoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardyHoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
