import SceneKit
import UIKit

/// Soft HT WisteriaArch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWisteriaArchLook3D {

    static func applyAll(on root: SCNNode) {
        addWisBlooms(on: root)
        addWisStems(on: root)
        addWisLeaves(on: root)
        addWisBees(on: root)
        addWisDew(on: root)
        addWisGrass(on: root)
        addWisButterfly(on: root)
        addWisStone(on: root)
        addWisSoil(on: root)
        addWisCloth(on: root)
        addWisBase(on: root)
        addWisShadow(on: root)
        polishWisteriaArchMaterials(on: root)
    }

    private static func addWisBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWisBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.wisteriaArchBloom(index: i)
            b.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.25, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWisStems(on root: SCNNode) {
        if root.childNode(withName: "htWisStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.wisteriaArchStem(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.12, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addWisLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWisLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.wisteriaArchLeaf(index: i)
            l.position = SCNVector3(p.x + 0.25 + Float(i) * 0.12, 0.08, p.z + 0.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWisBees(on root: SCNNode) {
        if root.childNode(withName: "htWisBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.wisteriaArchBee(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.4, p.z + 1.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWisDew(on root: SCNNode) {
        if root.childNode(withName: "htWisDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.wisteriaArchDew(index: i)
            d.position = SCNVector3(p.x + 0.35 + Float(i) * 0.08, 0.2, p.z + 1.05)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWisGrass(on root: SCNNode) {
        if root.childNode(withName: "htWisGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.wisteriaArchGrass(index: i)
            g.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.1, 0.1, p.z + 0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWisButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWisButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.wisteriaArchButterfly(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.2, 0.45, p.z + 1.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWisStone(on root: SCNNode) {
        if root.childNode(withName: "htWisStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.wisteriaArchStone(index: i)
            s.position = SCNVector3(p.x + 0.15 + Float(i) * 0.18, 0.05, p.z + 1.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addWisSoil(on root: SCNNode) {
        if root.childNode(withName: "htWisSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.wisteriaArchSoil()
        s.position = SCNVector3(p.x + 0.44999999999999996, 0.03, p.z + 1.05)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addWisCloth(on root: SCNNode) {
        if root.childNode(withName: "htWisCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.wisteriaArchCloth()
        c.position = SCNVector3(p.x + 0.44999999999999996, 0.04, p.z + 1.05)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWisBase(on root: SCNNode) {
        if root.childNode(withName: "htWisBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.wisteriaArchBase()
        b.position = SCNVector3(p.x + 0.44999999999999996, 0.01, p.z + 1.05)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWisShadow(on root: SCNNode) {
        if root.childNode(withName: "htWisShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWisShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.wisteriaArchShadow()
        sh.position = SCNVector3(p.x + 0.44999999999999996, 0.005, p.z + 1.05)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWisteriaArchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
