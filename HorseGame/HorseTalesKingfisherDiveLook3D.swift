import SceneKit
import UIKit

/// Soft HT KingfisherDive accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesKingfisherDiveLook3D {

    static func applyAll(on root: SCNNode) {
        addKfdBlooms(on: root)
        addKfdStems(on: root)
        addKfdLeaves(on: root)
        addKfdBees(on: root)
        addKfdDew(on: root)
        addKfdGrass(on: root)
        addKfdButterfly(on: root)
        addKfdStone(on: root)
        addKfdSoil(on: root)
        addKfdCloth(on: root)
        addKfdBase(on: root)
        addKfdShadow(on: root)
        polishKingfisherDiveMaterials(on: root)
    }

    private static func addKfdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKfdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.kingfisherDiveBloom(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.35, p.z + -0.65 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKfdStems(on root: SCNNode) {
        if root.childNode(withName: "htKfdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.kingfisherDiveStem(index: i)
            st.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.16, p.z + -0.65 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKfdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKfdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.kingfisherDiveLeaf(index: i)
            l.position = SCNVector3(p.x + -0.65 + Float(i) * 0.12, 0.38, p.z + -0.7000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKfdBees(on root: SCNNode) {
        if root.childNode(withName: "htKfdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.kingfisherDiveBee(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.45, p.z + -0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKfdDew(on root: SCNNode) {
        if root.childNode(withName: "htKfdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.kingfisherDiveDew(index: i)
            d.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.08, 0.2, p.z + -0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKfdGrass(on root: SCNNode) {
        if root.childNode(withName: "htKfdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.kingfisherDiveGrass(index: i)
            g.position = SCNVector3(p.x + -0.7 + Float(i) * 0.1, 0.37, p.z + -0.75)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKfdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKfdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.kingfisherDiveButterfly(index: i)
            b.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.2, 0.51, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKfdStone(on root: SCNNode) {
        if root.childNode(withName: "htKfdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.kingfisherDiveStone(index: i)
            st.position = SCNVector3(p.x + -0.75 + Float(i) * 0.18, 0.05, p.z + -0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKfdSoil(on root: SCNNode) {
        if root.childNode(withName: "htKfdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.kingfisherDiveSoil()
        so.position = SCNVector3(p.x + -0.44999999999999996, 0.03, p.z + -0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addKfdCloth(on root: SCNNode) {
        if root.childNode(withName: "htKfdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.kingfisherDiveCloth()
        c.position = SCNVector3(p.x + -0.44999999999999996, 0.04, p.z + -0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addKfdBase(on root: SCNNode) {
        if root.childNode(withName: "htKfdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.kingfisherDiveBase()
        b.position = SCNVector3(p.x + -0.44999999999999996, 0.01, p.z + -0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addKfdShadow(on root: SCNNode) {
        if root.childNode(withName: "htKfdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfdShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.kingfisherDiveShadow()
        sh.position = SCNVector3(p.x + -0.44999999999999996, 0.005, p.z + -0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishKingfisherDiveMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
