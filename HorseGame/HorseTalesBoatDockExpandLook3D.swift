import SceneKit
import UIKit

/// Soft HT BoatDockExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBoatDockExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addDockPlanks(on: root)
        addDockPilings(on: root)
        addDockCleat(on: root)
        addDockRope(on: root)
        addDockLadder(on: root)
        addDockCrate(on: root)
        addDockBarrel(on: root)
        addDockLamp(on: root)
        addDockSkiff(on: root)
        addDockOar(on: root)
        addDockBase(on: root)
        addDockShadow(on: root)
        polishBoatDockExpandMaterials(on: root)
    }

    private static func addDockPlanks(on root: SCNNode) {
        if root.childNode(withName: "htDockPlanks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockPlanks"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let pl = GeometryKit3D.boatDockPlank(index: i)
            pl.position = SCNVector3(p.x + Float(i) * 0.38 - 0.7, 0.2, p.z + 1.5)
            group.addChildNode(pl)
        }
        root.addChildNode(group)
    }

    private static func addDockPilings(on root: SCNNode) {
        if root.childNode(withName: "htDockPilings", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockPilings"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let pil = GeometryKit3D.boatDockPiling(index: i)
            pil.position = SCNVector3(p.x + Float(i % 2) * 1.4 - 0.7, 0.0, p.z + 1.5 + Float(i / 2) * 1.2)
            group.addChildNode(pil)
        }
        root.addChildNode(group)
    }

    private static func addDockCleat(on root: SCNNode) {
        if root.childNode(withName: "htDockCleat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockCleat"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.boatDockCleat()
        c.position = SCNVector3(p.x + 0.3, 0.26, p.z + 1.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addDockRope(on root: SCNNode) {
        if root.childNode(withName: "htDockRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockRope"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.boatDockRope()
        r.position = SCNVector3(p.x + 0.35, 0.3, p.z + 1.3)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addDockLadder(on root: SCNNode) {
        if root.childNode(withName: "htDockLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockLadder"
        let p = WorldCoords3D.place(.beach)
        let l = GeometryKit3D.boatDockLadder()
        l.position = SCNVector3(p.x + 1.0, 0.1, p.z + 2.2)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addDockCrate(on root: SCNNode) {
        if root.childNode(withName: "htDockCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockCrate"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.boatDockCrate()
        c.position = SCNVector3(p.x - 0.4, 0.28, p.z + 1.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addDockBarrel(on root: SCNNode) {
        if root.childNode(withName: "htDockBarrel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockBarrel"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.boatDockBarrel()
        b.position = SCNVector3(p.x + 0.8, 0.3, p.z + 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addDockLamp(on root: SCNNode) {
        if root.childNode(withName: "htDockLamp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockLamp"
        let p = WorldCoords3D.place(.beach)
        let lamp = GeometryKit3D.boatDockLamp()
        lamp.position = SCNVector3(p.x - 0.8, 0.35, p.z + 1.6)
        group.addChildNode(lamp)
        root.addChildNode(group)
    }

    private static func addDockSkiff(on root: SCNNode) {
        if root.childNode(withName: "htDockSkiff", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockSkiff"
        let p = WorldCoords3D.place(.beach)
        let sk = GeometryKit3D.boatDockSkiff()
        sk.position = SCNVector3(p.x + 0.2, -0.05, p.z + 2.8)
        group.addChildNode(sk)
        root.addChildNode(group)
    }

    private static func addDockOar(on root: SCNNode) {
        if root.childNode(withName: "htDockOar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockOar"
        let p = WorldCoords3D.place(.beach)
        let o = GeometryKit3D.boatDockOar()
        o.position = SCNVector3(p.x + 0.5, 0.25, p.z + 2.6)
        group.addChildNode(o)
        root.addChildNode(group)
    }

    private static func addDockBase(on root: SCNNode) {
        if root.childNode(withName: "htDockBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.boatDockBase()
        b.position = SCNVector3(p.x, 0.01, p.z + 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addDockShadow(on root: SCNNode) {
        if root.childNode(withName: "htDockShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDockShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.boatDockShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z + 1.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishBoatDockExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
