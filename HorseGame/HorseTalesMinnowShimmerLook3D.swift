import SceneKit
import UIKit

/// Soft HT MinnowShimmer accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMinnowShimmerLook3D {

    static func applyAll(on root: SCNNode) {
        addMnwBlooms(on: root)
        addMnwStems(on: root)
        addMnwLeaves(on: root)
        addMnwBees(on: root)
        addMnwDew(on: root)
        addMnwGrass(on: root)
        addMnwButterfly(on: root)
        addMnwStone(on: root)
        addMnwSoil(on: root)
        addMnwCloth(on: root)
        addMnwBase(on: root)
        addMnwShadow(on: root)
        polishMinnowShimmerMaterials(on: root)
    }

    private static func addMnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.minnowShimmerBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.05, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnwStems(on root: SCNNode) {
        if root.childNode(withName: "htMnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.minnowShimmerStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.02, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.minnowShimmerLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.08, p.z + -0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMnwBees(on root: SCNNode) {
        if root.childNode(withName: "htMnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.minnowShimmerBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.12, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnwDew(on root: SCNNode) {
        if root.childNode(withName: "htMnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.minnowShimmerDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.03, p.z + -0.2)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.minnowShimmerGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.07, p.z + -0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.minnowShimmerButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.18, p.z + -0.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnwStone(on root: SCNNode) {
        if root.childNode(withName: "htMnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.minnowShimmerStone(index: i)
            st.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.18, 0.05, p.z + -0.1)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.minnowShimmerSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + -0.2)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.minnowShimmerCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + -0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMnwBase(on root: SCNNode) {
        if root.childNode(withName: "htMnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.minnowShimmerBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + -0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnwShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.minnowShimmerShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + -0.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMinnowShimmerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
