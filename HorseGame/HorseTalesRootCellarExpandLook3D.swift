import SceneKit
import UIKit

/// Soft HT root cellar expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRootCellarExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addDoor(on: root)
        addSteps(on: root)
        addShelves(on: root)
        addJars(on: root)
        addBarrels(on: root)
        addLantern(on: root)
        addPotato(on: root)
        addOnion(on: root)
        addVent(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishRootCellarExpandMaterials(on: root)
    }

    private static func addDoor(on root: SCNNode) {
        if root.childNode(withName: "htCellarDoor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarDoor"
        let p = WorldCoords3D.place(.barn)
        let d = GeometryKit3D.rootCellarExpandDoor()
        d.position = SCNVector3(p.x - 1.5, 0, p.z - 3.0)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addSteps(on root: SCNNode) {
        if root.childNode(withName: "htCellarSteps", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarSteps"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let s = GeometryKit3D.rootCellarExpandStep(index: i)
            s.position = SCNVector3(p.x - 1.5, Float(i) * -0.15, p.z - 2.7 + Float(i) * 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addShelves(on root: SCNNode) {
        if root.childNode(withName: "htCellarShelves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarShelves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.rootCellarExpandShelf(index: i)
            s.position = SCNVector3(p.x - 2.0, 0.3 + Float(i) * 0.35, p.z - 3.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addJars(on root: SCNNode) {
        if root.childNode(withName: "htCellarJars", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarJars"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let j = GeometryKit3D.rootCellarExpandJar(index: i)
            j.position = SCNVector3(p.x - 2.2 + Float(i) * 0.15, 0.4, p.z - 3.2)
            group.addChildNode(j)
        }
        root.addChildNode(group)
    }

    private static func addBarrels(on root: SCNNode) {
        if root.childNode(withName: "htCellarBarrels", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarBarrels"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.rootCellarExpandBarrel(index: i)
            b.position = SCNVector3(p.x - 1.0 + Float(i) * 0.45, 0, p.z - 3.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htCellarLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarLantern"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.rootCellarExpandLantern()
        l.position = SCNVector3(p.x - 1.5, 1.2, p.z - 3.0)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addPotato(on root: SCNNode) {
        if root.childNode(withName: "htCellarPotato", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarPotato"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let pot = GeometryKit3D.rootCellarExpandPotato(index: i)
            pot.position = SCNVector3(p.x - 1.8 + Float(i) * 0.12, 0.05, p.z - 2.8)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addOnion(on root: SCNNode) {
        if root.childNode(withName: "htCellarOnion", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarOnion"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let o = GeometryKit3D.rootCellarExpandOnion(index: i)
            o.position = SCNVector3(p.x - 1.3 + Float(i) * 0.1, 0.05, p.z - 2.8)
            group.addChildNode(o)
        }
        root.addChildNode(group)
    }

    private static func addVent(on root: SCNNode) {
        if root.childNode(withName: "htCellarVent", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarVent"
        let p = WorldCoords3D.place(.barn)
        let v = GeometryKit3D.rootCellarExpandVent()
        v.position = SCNVector3(p.x - 1.5, 1.5, p.z - 3.0)
        group.addChildNode(v); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htCellarPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarPath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.rootCellarExpandPath(index: i)
            s.position = SCNVector3(p.x - 1.8 + Float(i) * 0.4, 0, p.z - 2.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htCellarBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.rootCellarExpandBase()
        b.position = SCNVector3(p.x - 1.5, 0, p.z - 3.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htCellarShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCellarShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.rootCellarExpandShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z - 3.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishRootCellarExpandMaterials(on root: SCNNode) {
        let prefixes = ["htCellar"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.92 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
