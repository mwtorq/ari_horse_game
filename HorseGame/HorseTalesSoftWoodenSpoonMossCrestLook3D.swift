import SceneKit
import UIKit

/// Soft HT SoftWoodenSpoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodenSpoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEeqBlooms(on: root)
        addEeqStems(on: root)
        addEeqLeaves(on: root)
        addEeqBees(on: root)
        addEeqDew(on: root)
        addEeqGrass(on: root)
        addEeqButterfly(on: root)
        addEeqStone(on: root)
        addEeqSoil(on: root)
        addEeqCloth(on: root)
        addEeqBase(on: root)
        addEeqShadow(on: root)
        polishSoftWoodenSpoonMossCrestMaterials(on: root)
    }

    private static func addEeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodenSpoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEeqStems(on root: SCNNode) {
        if root.childNode(withName: "htEeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodenSpoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodenSpoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEeqBees(on root: SCNNode) {
        if root.childNode(withName: "htEeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodenSpoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEeqDew(on root: SCNNode) {
        if root.childNode(withName: "htEeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodenSpoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htEeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodenSpoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodenSpoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEeqStone(on root: SCNNode) {
        if root.childNode(withName: "htEeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodenSpoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htEeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodenSpoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htEeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodenSpoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEeqBase(on root: SCNNode) {
        if root.childNode(withName: "htEeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodenSpoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htEeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEeqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodenSpoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodenSpoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
