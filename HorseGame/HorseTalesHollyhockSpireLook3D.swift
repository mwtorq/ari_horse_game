import SceneKit
import UIKit

/// Soft HT HollyhockSpire accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHollyhockSpireLook3D {

    static func applyAll(on root: SCNNode) {
        addHhsBlooms(on: root)
        addHhsStems(on: root)
        addHhsLeaves(on: root)
        addHhsBees(on: root)
        addHhsDew(on: root)
        addHhsGrass(on: root)
        addHhsButterfly(on: root)
        addHhsStone(on: root)
        addHhsSoil(on: root)
        addHhsCloth(on: root)
        addHhsBase(on: root)
        addHhsShadow(on: root)
        polishHollyhockSpireMaterials(on: root)
    }

    private static func addHhsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHhsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.hollyhockSpireBloom(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.45, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhsStems(on root: SCNNode) {
        if root.childNode(withName: "htHhsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.hollyhockSpireStem(index: i)
            st.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.22, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHhsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.hollyhockSpireLeaf(index: i)
            l.position = SCNVector3(p.x + -0.65 + Float(i) * 0.12, 0.48, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHhsBees(on root: SCNNode) {
        if root.childNode(withName: "htHhsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.hollyhockSpireBee(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.55, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhsDew(on root: SCNNode) {
        if root.childNode(withName: "htHhsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.hollyhockSpireDew(index: i)
            d.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.08, 0.25, p.z + 0.6000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHhsGrass(on root: SCNNode) {
        if root.childNode(withName: "htHhsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.hollyhockSpireGrass(index: i)
            g.position = SCNVector3(p.x + -0.7 + Float(i) * 0.1, 0.47000000000000003, p.z + 0.45000000000000007)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHhsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHhsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.hollyhockSpireButterfly(index: i)
            b.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.2, 0.6100000000000001, p.z + 0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHhsStone(on root: SCNNode) {
        if root.childNode(withName: "htHhsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.hollyhockSpireStone(index: i)
            st.position = SCNVector3(p.x + -0.75 + Float(i) * 0.18, 0.05, p.z + 0.7000000000000001)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHhsSoil(on root: SCNNode) {
        if root.childNode(withName: "htHhsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.hollyhockSpireSoil()
        so.position = SCNVector3(p.x + -0.44999999999999996, 0.03, p.z + 0.6000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addHhsCloth(on root: SCNNode) {
        if root.childNode(withName: "htHhsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.hollyhockSpireCloth()
        c.position = SCNVector3(p.x + -0.44999999999999996, 0.04, p.z + 0.6000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHhsBase(on root: SCNNode) {
        if root.childNode(withName: "htHhsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.hollyhockSpireBase()
        b.position = SCNVector3(p.x + -0.44999999999999996, 0.01, p.z + 0.6000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHhsShadow(on root: SCNNode) {
        if root.childNode(withName: "htHhsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHhsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.hollyhockSpireShadow()
        sh.position = SCNVector3(p.x + -0.44999999999999996, 0.005, p.z + 0.6000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHollyhockSpireMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
