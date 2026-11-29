import SceneKit
import UIKit

/// Soft HT SoftClematisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClematisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYcqBlooms(on: root)
        addYcqStems(on: root)
        addYcqLeaves(on: root)
        addYcqBees(on: root)
        addYcqDew(on: root)
        addYcqGrass(on: root)
        addYcqButterfly(on: root)
        addYcqStone(on: root)
        addYcqSoil(on: root)
        addYcqCloth(on: root)
        addYcqBase(on: root)
        addYcqShadow(on: root)
        polishSoftClematisMossCrestMaterials(on: root)
    }

    private static func addYcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softClematisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYcqStems(on root: SCNNode) {
        if root.childNode(withName: "htYcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softClematisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softClematisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYcqBees(on root: SCNNode) {
        if root.childNode(withName: "htYcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softClematisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYcqDew(on root: SCNNode) {
        if root.childNode(withName: "htYcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softClematisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htYcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softClematisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softClematisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYcqStone(on root: SCNNode) {
        if root.childNode(withName: "htYcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softClematisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htYcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClematisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htYcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClematisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYcqBase(on root: SCNNode) {
        if root.childNode(withName: "htYcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClematisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htYcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYcqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClematisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClematisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
