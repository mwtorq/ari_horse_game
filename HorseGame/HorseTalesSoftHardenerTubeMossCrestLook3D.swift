import SceneKit
import UIKit

/// Soft HT SoftHardenerTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHardenerTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPHBlooms(on: root)
        addEPHStems(on: root)
        addEPHLeaves(on: root)
        addEPHBees(on: root)
        addEPHDew(on: root)
        addEPHGrass(on: root)
        addEPHButterfly(on: root)
        addEPHStone(on: root)
        addEPHSoil(on: root)
        addEPHCloth(on: root)
        addEPHBase(on: root)
        addEPHShadow(on: root)
        polishSoftHardenerTubeMossCrestMaterials(on: root)
    }

    private static func addEPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHardenerTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPHStems(on root: SCNNode) {
        if root.childNode(withName: "htEPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHardenerTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHardenerTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPHBees(on root: SCNNode) {
        if root.childNode(withName: "htEPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHardenerTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPHDew(on root: SCNNode) {
        if root.childNode(withName: "htEPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHardenerTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHardenerTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHardenerTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPHStone(on root: SCNNode) {
        if root.childNode(withName: "htEPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHardenerTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardenerTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardenerTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPHBase(on root: SCNNode) {
        if root.childNode(withName: "htEPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardenerTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHardenerTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHardenerTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
