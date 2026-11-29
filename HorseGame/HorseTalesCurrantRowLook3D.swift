import SceneKit
import UIKit

/// Soft HT CurrantRow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCurrantRowLook3D {

    static func applyAll(on root: SCNNode) {
        addCurBlooms(on: root)
        addCurStems(on: root)
        addCurLeaves(on: root)
        addCurBees(on: root)
        addCurDew(on: root)
        addCurGrass(on: root)
        addCurButterfly(on: root)
        addCurStone(on: root)
        addCurSoil(on: root)
        addCurCloth(on: root)
        addCurBase(on: root)
        addCurShadow(on: root)
        polishCurrantRowMaterials(on: root)
    }

    private static func addCurBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCurBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.currantRowBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.22, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCurStems(on root: SCNNode) {
        if root.childNode(withName: "htCurStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.currantRowStem(index: i)
            s.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.11, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCurLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCurLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.currantRowLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.08, p.z + -0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCurBees(on root: SCNNode) {
        if root.childNode(withName: "htCurBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.currantRowBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.33999999999999997, p.z + -0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCurDew(on root: SCNNode) {
        if root.childNode(withName: "htCurDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.currantRowDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.2, p.z + -0.6499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCurGrass(on root: SCNNode) {
        if root.childNode(withName: "htCurGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.currantRowGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.1, p.z + -0.7999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCurButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCurButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.currantRowButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.4, p.z + -0.5499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCurStone(on root: SCNNode) {
        if root.childNode(withName: "htCurStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.currantRowStone(index: i)
            s.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.5499999999999999)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCurSoil(on root: SCNNode) {
        if root.childNode(withName: "htCurSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.currantRowSoil()
        s.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.6499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCurCloth(on root: SCNNode) {
        if root.childNode(withName: "htCurCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.currantRowCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.6499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCurBase(on root: SCNNode) {
        if root.childNode(withName: "htCurBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.currantRowBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.6499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCurShadow(on root: SCNNode) {
        if root.childNode(withName: "htCurShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCurShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.currantRowShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.6499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCurrantRowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
