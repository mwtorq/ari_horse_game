import SceneKit
import UIKit

/// Soft HT SoftNeedleAndThreadCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleAndThreadCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWpqBlooms(on: root)
        addWpqStems(on: root)
        addWpqLeaves(on: root)
        addWpqBees(on: root)
        addWpqDew(on: root)
        addWpqGrass(on: root)
        addWpqButterfly(on: root)
        addWpqStone(on: root)
        addWpqSoil(on: root)
        addWpqCloth(on: root)
        addWpqBase(on: root)
        addWpqShadow(on: root)
        polishSoftNeedleAndThreadCrestMaterials(on: root)
    }

    private static func addWpqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWpqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleAndThreadCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpqStems(on root: SCNNode) {
        if root.childNode(withName: "htWpqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleAndThreadCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWpqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWpqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleAndThreadCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWpqBees(on root: SCNNode) {
        if root.childNode(withName: "htWpqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleAndThreadCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpqDew(on root: SCNNode) {
        if root.childNode(withName: "htWpqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleAndThreadCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWpqGrass(on root: SCNNode) {
        if root.childNode(withName: "htWpqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleAndThreadCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWpqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWpqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleAndThreadCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWpqStone(on root: SCNNode) {
        if root.childNode(withName: "htWpqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleAndThreadCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWpqSoil(on root: SCNNode) {
        if root.childNode(withName: "htWpqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleAndThreadCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpqCloth(on root: SCNNode) {
        if root.childNode(withName: "htWpqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleAndThreadCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpqBase(on root: SCNNode) {
        if root.childNode(withName: "htWpqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleAndThreadCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWpqShadow(on root: SCNNode) {
        if root.childNode(withName: "htWpqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWpqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleAndThreadCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleAndThreadCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
