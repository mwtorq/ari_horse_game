import SceneKit
import UIKit

/// Soft HT NasturtiumTrail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesNasturtiumTrailLook3D {

    static func applyAll(on root: SCNNode) {
        addNasBlooms(on: root)
        addNasStems(on: root)
        addNasLeaves(on: root)
        addNasBees(on: root)
        addNasDew(on: root)
        addNasGrass(on: root)
        addNasButterfly(on: root)
        addNasStone(on: root)
        addNasSoil(on: root)
        addNasCloth(on: root)
        addNasBase(on: root)
        addNasShadow(on: root)
        polishNasturtiumTrailMaterials(on: root)
    }

    private static func addNasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.nasturtiumTrailBloom(index: i)
            b.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.2, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNasStems(on root: SCNNode) {
        if root.childNode(withName: "htNasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.nasturtiumTrailStem(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.1, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addNasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.nasturtiumTrailLeaf(index: i)
            l.position = SCNVector3(p.x + 0.25 + Float(i) * 0.12, 0.08, p.z + -0.8500000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNasBees(on root: SCNNode) {
        if root.childNode(withName: "htNasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.nasturtiumTrailBee(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.35, p.z + -0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNasDew(on root: SCNNode) {
        if root.childNode(withName: "htNasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.nasturtiumTrailDew(index: i)
            d.position = SCNVector3(p.x + 0.35 + Float(i) * 0.08, 0.18, p.z + -0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNasGrass(on root: SCNNode) {
        if root.childNode(withName: "htNasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.nasturtiumTrailGrass(index: i)
            g.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.1, 0.1, p.z + -0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.nasturtiumTrailButterfly(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.2, 0.4, p.z + -0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNasStone(on root: SCNNode) {
        if root.childNode(withName: "htNasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.nasturtiumTrailStone(index: i)
            s.position = SCNVector3(p.x + 0.15 + Float(i) * 0.18, 0.05, p.z + -0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addNasSoil(on root: SCNNode) {
        if root.childNode(withName: "htNasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasSoil"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.nasturtiumTrailSoil()
        s.position = SCNVector3(p.x + 0.44999999999999996, 0.03, p.z + -0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addNasCloth(on root: SCNNode) {
        if root.childNode(withName: "htNasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.nasturtiumTrailCloth()
        c.position = SCNVector3(p.x + 0.44999999999999996, 0.04, p.z + -0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addNasBase(on root: SCNNode) {
        if root.childNode(withName: "htNasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.nasturtiumTrailBase()
        b.position = SCNVector3(p.x + 0.44999999999999996, 0.01, p.z + -0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addNasShadow(on root: SCNNode) {
        if root.childNode(withName: "htNasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNasShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.nasturtiumTrailShadow()
        sh.position = SCNVector3(p.x + 0.44999999999999996, 0.005, p.z + -0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishNasturtiumTrailMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
