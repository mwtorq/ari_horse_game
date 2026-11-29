import SceneKit
import UIKit

/// Soft HT SoftSideCuttersWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideCuttersWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKHBlooms(on: root)
        addEKHStems(on: root)
        addEKHLeaves(on: root)
        addEKHBees(on: root)
        addEKHDew(on: root)
        addEKHGrass(on: root)
        addEKHButterfly(on: root)
        addEKHStone(on: root)
        addEKHSoil(on: root)
        addEKHCloth(on: root)
        addEKHBase(on: root)
        addEKHShadow(on: root)
        polishSoftSideCuttersWeldMossCrestMaterials(on: root)
    }

    private static func addEKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideCuttersWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKHStems(on root: SCNNode) {
        if root.childNode(withName: "htEKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideCuttersWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideCuttersWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKHBees(on root: SCNNode) {
        if root.childNode(withName: "htEKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideCuttersWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKHDew(on root: SCNNode) {
        if root.childNode(withName: "htEKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideCuttersWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideCuttersWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideCuttersWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKHStone(on root: SCNNode) {
        if root.childNode(withName: "htEKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideCuttersWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSideCuttersWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSideCuttersWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKHBase(on root: SCNNode) {
        if root.childNode(withName: "htEKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSideCuttersWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSideCuttersWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideCuttersWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
