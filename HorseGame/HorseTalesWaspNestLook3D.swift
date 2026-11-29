import SceneKit
import UIKit

/// Soft HT WaspNest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWaspNestLook3D {

    static func applyAll(on root: SCNNode) {
        addWspBlooms(on: root)
        addWspStems(on: root)
        addWspLeaves(on: root)
        addWspBees(on: root)
        addWspDew(on: root)
        addWspGrass(on: root)
        addWspButterfly(on: root)
        addWspStone(on: root)
        addWspSoil(on: root)
        addWspCloth(on: root)
        addWspBase(on: root)
        addWspShadow(on: root)
        polishWaspNestMaterials(on: root)
    }

    private static func addWspBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWspBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.waspNestBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.4, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWspStems(on root: SCNNode) {
        if root.childNode(withName: "htWspStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.waspNestStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.2, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWspLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWspLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.waspNestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6000000000000001 + Float(i) * 0.12, 0.43000000000000005, p.z + 0.6)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWspBees(on root: SCNNode) {
        if root.childNode(withName: "htWspBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.waspNestBee(index: i)
            b.position = SCNVector3(p.x + -0.45000000000000007 + Float(i) * 0.12, 0.5, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWspDew(on root: SCNNode) {
        if root.childNode(withName: "htWspDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.waspNestDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.22, p.z + 0.7000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWspGrass(on root: SCNNode) {
        if root.childNode(withName: "htWspGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.waspNestGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.42000000000000004, p.z + 0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWspButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWspButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.waspNestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.56, p.z + 0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWspStone(on root: SCNNode) {
        if root.childNode(withName: "htWspStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.waspNestStone(index: i)
            st.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.18, 0.05, p.z + 0.8)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWspSoil(on root: SCNNode) {
        if root.childNode(withName: "htWspSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.waspNestSoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + 0.7000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addWspCloth(on root: SCNNode) {
        if root.childNode(withName: "htWspCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.waspNestCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + 0.7000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWspBase(on root: SCNNode) {
        if root.childNode(withName: "htWspBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.waspNestBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + 0.7000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWspShadow(on root: SCNNode) {
        if root.childNode(withName: "htWspShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWspShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.waspNestShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + 0.7000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWaspNestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
