import SceneKit
import UIKit

/// Soft HT SoftWhipHoseWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhipHoseWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIHBlooms(on: root)
        addEIHStems(on: root)
        addEIHLeaves(on: root)
        addEIHBees(on: root)
        addEIHDew(on: root)
        addEIHGrass(on: root)
        addEIHButterfly(on: root)
        addEIHStone(on: root)
        addEIHSoil(on: root)
        addEIHCloth(on: root)
        addEIHBase(on: root)
        addEIHShadow(on: root)
        polishSoftWhipHoseWeldMossCrestMaterials(on: root)
    }

    private static func addEIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhipHoseWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIHStems(on root: SCNNode) {
        if root.childNode(withName: "htEIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhipHoseWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhipHoseWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIHBees(on root: SCNNode) {
        if root.childNode(withName: "htEIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhipHoseWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIHDew(on root: SCNNode) {
        if root.childNode(withName: "htEIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhipHoseWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhipHoseWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhipHoseWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIHStone(on root: SCNNode) {
        if root.childNode(withName: "htEIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhipHoseWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipHoseWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipHoseWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIHBase(on root: SCNNode) {
        if root.childNode(withName: "htEIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipHoseWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhipHoseWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhipHoseWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
