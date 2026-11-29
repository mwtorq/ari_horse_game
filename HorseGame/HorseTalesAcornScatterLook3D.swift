import SceneKit
import UIKit

/// Soft HT AcornScatter accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAcornScatterLook3D {

    static func applyAll(on root: SCNNode) {
        addAcoBlooms(on: root)
        addAcoStems(on: root)
        addAcoLeaves(on: root)
        addAcoBees(on: root)
        addAcoDew(on: root)
        addAcoGrass(on: root)
        addAcoButterfly(on: root)
        addAcoStone(on: root)
        addAcoSoil(on: root)
        addAcoCloth(on: root)
        addAcoBase(on: root)
        addAcoShadow(on: root)
        polishAcornScatterMaterials(on: root)
    }

    private static func addAcoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAcoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.acornScatterBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.08, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcoStems(on root: SCNNode) {
        if root.childNode(withName: "htAcoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.acornScatterStem(index: i)
            s.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.04, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addAcoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAcoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.acornScatterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.1, p.z + -0.65)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAcoBees(on root: SCNNode) {
        if root.childNode(withName: "htAcoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.acornScatterBee(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.12, 0.22999999999999998, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcoDew(on root: SCNNode) {
        if root.childNode(withName: "htAcoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.acornScatterDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.06, p.z + -0.5499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAcoGrass(on root: SCNNode) {
        if root.childNode(withName: "htAcoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.acornScatterGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.1, p.z + -0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAcoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAcoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.acornScatterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.28, p.z + -0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcoStone(on root: SCNNode) {
        if root.childNode(withName: "htAcoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.acornScatterStone(index: i)
            s.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + -0.44999999999999996)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addAcoSoil(on root: SCNNode) {
        if root.childNode(withName: "htAcoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoSoil"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.acornScatterSoil()
        s.position = SCNVector3(p.x + -0.15, 0.03, p.z + -0.5499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addAcoCloth(on root: SCNNode) {
        if root.childNode(withName: "htAcoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.acornScatterCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + -0.5499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addAcoBase(on root: SCNNode) {
        if root.childNode(withName: "htAcoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.acornScatterBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + -0.5499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addAcoShadow(on root: SCNNode) {
        if root.childNode(withName: "htAcoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcoShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.acornScatterShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + -0.5499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishAcornScatterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
