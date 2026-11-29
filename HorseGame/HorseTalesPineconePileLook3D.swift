import SceneKit
import UIKit

/// Soft HT PineconePile accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPineconePileLook3D {

    static func applyAll(on root: SCNNode) {
        addPinBlooms(on: root)
        addPinStems(on: root)
        addPinLeaves(on: root)
        addPinBees(on: root)
        addPinDew(on: root)
        addPinGrass(on: root)
        addPinButterfly(on: root)
        addPinStone(on: root)
        addPinSoil(on: root)
        addPinCloth(on: root)
        addPinBase(on: root)
        addPinShadow(on: root)
        polishPineconePileMaterials(on: root)
    }

    private static func addPinBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPinBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.pineconePileBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.12, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPinStems(on root: SCNNode) {
        if root.childNode(withName: "htPinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.pineconePileStem(index: i)
            s.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.06, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.pineconePileLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.12, 0.08, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPinBees(on root: SCNNode) {
        if root.childNode(withName: "htPinBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.pineconePileBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.24, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPinDew(on root: SCNNode) {
        if root.childNode(withName: "htPinDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.pineconePileDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.09999999999999999, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPinGrass(on root: SCNNode) {
        if root.childNode(withName: "htPinGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.pineconePileGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.1, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPinButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPinButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.pineconePileButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.3, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPinStone(on root: SCNNode) {
        if root.childNode(withName: "htPinStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.pineconePileStone(index: i)
            s.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPinSoil(on root: SCNNode) {
        if root.childNode(withName: "htPinSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.pineconePileSoil()
        s.position = SCNVector3(p.x + 0.75, 0.03, p.z + 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPinCloth(on root: SCNNode) {
        if root.childNode(withName: "htPinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.pineconePileCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPinBase(on root: SCNNode) {
        if root.childNode(withName: "htPinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.pineconePileBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPinShadow(on root: SCNNode) {
        if root.childNode(withName: "htPinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.pineconePileShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPineconePileMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
