import SceneKit
import UIKit

/// Soft HT SoftPairHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPairHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYNBlooms(on: root)
        addBYNStems(on: root)
        addBYNLeaves(on: root)
        addBYNBees(on: root)
        addBYNDew(on: root)
        addBYNGrass(on: root)
        addBYNButterfly(on: root)
        addBYNStone(on: root)
        addBYNSoil(on: root)
        addBYNCloth(on: root)
        addBYNBase(on: root)
        addBYNShadow(on: root)
        polishSoftPairHarnessMossCrestMaterials(on: root)
    }

    private static func addBYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPairHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYNStems(on root: SCNNode) {
        if root.childNode(withName: "htBYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPairHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPairHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYNBees(on root: SCNNode) {
        if root.childNode(withName: "htBYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPairHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYNDew(on root: SCNNode) {
        if root.childNode(withName: "htBYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPairHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPairHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPairHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYNStone(on root: SCNNode) {
        if root.childNode(withName: "htBYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPairHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPairHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPairHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYNBase(on root: SCNNode) {
        if root.childNode(withName: "htBYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPairHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPairHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPairHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
