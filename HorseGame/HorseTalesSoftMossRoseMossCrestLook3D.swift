import SceneKit
import UIKit

/// Soft HT SoftMossRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMossRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOHBlooms(on: root)
        addAOHStems(on: root)
        addAOHLeaves(on: root)
        addAOHBees(on: root)
        addAOHDew(on: root)
        addAOHGrass(on: root)
        addAOHButterfly(on: root)
        addAOHStone(on: root)
        addAOHSoil(on: root)
        addAOHCloth(on: root)
        addAOHBase(on: root)
        addAOHShadow(on: root)
        polishSoftMossRoseMossCrestMaterials(on: root)
    }

    private static func addAOHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMossRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOHStems(on root: SCNNode) {
        if root.childNode(withName: "htAOHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMossRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMossRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOHBees(on root: SCNNode) {
        if root.childNode(withName: "htAOHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMossRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOHDew(on root: SCNNode) {
        if root.childNode(withName: "htAOHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMossRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMossRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMossRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOHStone(on root: SCNNode) {
        if root.childNode(withName: "htAOHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMossRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMossRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMossRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOHBase(on root: SCNNode) {
        if root.childNode(withName: "htAOHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMossRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMossRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMossRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
