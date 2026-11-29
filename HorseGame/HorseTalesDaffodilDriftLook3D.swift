import SceneKit
import UIKit

/// Soft HT DaffodilDrift accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDaffodilDriftLook3D {

    static func applyAll(on root: SCNNode) {
        addDafBlooms(on: root)
        addDafStems(on: root)
        addDafLeaves(on: root)
        addDafBees(on: root)
        addDafDew(on: root)
        addDafGrass(on: root)
        addDafButterfly(on: root)
        addDafStone(on: root)
        addDafSoil(on: root)
        addDafCloth(on: root)
        addDafBase(on: root)
        addDafShadow(on: root)
        polishDaffodilDriftMaterials(on: root)
    }

    private static func addDafBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDafBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.daffodilDriftBloom(index: i)
            b.position = SCNVector3(p.x + -0.9 + Float(i % 4) * 0.12, 0.2, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDafStems(on root: SCNNode) {
        if root.childNode(withName: "htDafStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.daffodilDriftStem(index: i)
            s.position = SCNVector3(p.x + -0.9 + Float(i % 4) * 0.12, 0.1, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addDafLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDafLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.daffodilDriftLeaf(index: i)
            l.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.12, 0.08, p.z + 0.6499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDafBees(on root: SCNNode) {
        if root.childNode(withName: "htDafBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.daffodilDriftBee(index: i)
            b.position = SCNVector3(p.x + -0.8 + Float(i) * 0.12, 0.35, p.z + 0.7999999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDafDew(on root: SCNNode) {
        if root.childNode(withName: "htDafDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.daffodilDriftDew(index: i)
            d.position = SCNVector3(p.x + -0.85 + Float(i) * 0.08, 0.18, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDafGrass(on root: SCNNode) {
        if root.childNode(withName: "htDafGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.daffodilDriftGrass(index: i)
            g.position = SCNVector3(p.x + -1.0 + Float(i) * 0.1, 0.1, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDafButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDafButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.daffodilDriftButterfly(index: i)
            b.position = SCNVector3(p.x + -0.75 + Float(i) * 0.2, 0.4, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDafStone(on root: SCNNode) {
        if root.childNode(withName: "htDafStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.daffodilDriftStone(index: i)
            s.position = SCNVector3(p.x + -1.05 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addDafSoil(on root: SCNNode) {
        if root.childNode(withName: "htDafSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.daffodilDriftSoil()
        s.position = SCNVector3(p.x + -0.75, 0.03, p.z + 0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addDafCloth(on root: SCNNode) {
        if root.childNode(withName: "htDafCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.daffodilDriftCloth()
        c.position = SCNVector3(p.x + -0.75, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDafBase(on root: SCNNode) {
        if root.childNode(withName: "htDafBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.daffodilDriftBase()
        b.position = SCNVector3(p.x + -0.75, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDafShadow(on root: SCNNode) {
        if root.childNode(withName: "htDafShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDafShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.daffodilDriftShadow()
        sh.position = SCNVector3(p.x + -0.75, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDaffodilDriftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
