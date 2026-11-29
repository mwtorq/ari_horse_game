import SceneKit
import UIKit

/// Soft HT horseshoe accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHorseShoeLook3D {

    static func applyAll(on root: SCNNode) {
        addShoe(on: root)
        addNails(on: root)
        addRack(on: root)
        addAnvil(on: root)
        addHammer(on: root)
        addLucky(on: root)
        addSparks(on: root)
        addLeather(on: root)
        addBox(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishHorseShoeMaterials(on: root)
    }

    private static func addShoe(on root: SCNNode) {
        if root.childNode(withName: "htShoeMain", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeMain"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.horseShoeBody(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.35, 1.2, p.z - 2.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addNails(on root: SCNNode) {
        if root.childNode(withName: "htShoeNails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeNails"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let n = GeometryKit3D.horseShoeNail(index: i)
            n.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.05, p.z - 1.7)
            group.addChildNode(n)
        }
        root.addChildNode(group)
    }

    private static func addRack(on root: SCNNode) {
        if root.childNode(withName: "htShoeRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeRack"
        let p = WorldCoords3D.place(.barn)
        let r = GeometryKit3D.horseShoeRack()
        r.position = SCNVector3(p.x + 0.85, 0, p.z - 2.0)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addAnvil(on root: SCNNode) {
        if root.childNode(withName: "htShoeAnvil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeAnvil"
        let p = WorldCoords3D.place(.barn)
        let a = GeometryKit3D.horseShoeAnvil()
        a.position = SCNVector3(p.x + 1.5, 0, p.z - 1.8)
        group.addChildNode(a); root.addChildNode(group)
    }

    private static func addHammer(on root: SCNNode) {
        if root.childNode(withName: "htShoeHammer", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeHammer"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.horseShoeHammer()
        h.position = SCNVector3(p.x + 1.7, 0.45, p.z - 1.7)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addLucky(on root: SCNNode) {
        if root.childNode(withName: "htShoeLucky", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeLucky"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.horseShoeLucky()
        l.position = SCNVector3(p.x + 0.85, 1.6, p.z - 2.0)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addSparks(on root: SCNNode) {
        if root.childNode(withName: "htShoeSparks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeSparks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.horseShoeSpark(index: i)
            s.position = SCNVector3(p.x + 1.4 + Float(i) * 0.08, 0.55, p.z - 1.75)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addLeather(on root: SCNNode) {
        if root.childNode(withName: "htShoeLeather", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeLeather"
        let p = WorldCoords3D.place(.barn)
        let leather = GeometryKit3D.horseShoeLeather()
        leather.position = SCNVector3(p.x + 1.2, 0.05, p.z - 1.5)
        group.addChildNode(leather); root.addChildNode(group)
    }

    private static func addBox(on root: SCNNode) {
        if root.childNode(withName: "htShoeBox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeBox"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.horseShoeBox()
        b.position = SCNVector3(p.x + 0.3, 0, p.z - 1.6)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htShoePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoePath"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.horseShoePath(index: i)
            s.position = SCNVector3(p.x + 0.4 + Float(i) * 0.4, 0, p.z - 1.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htShoeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.horseShoeBase()
        b.position = SCNVector3(p.x + 0.85, 0, p.z - 1.8)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htShoeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShoeShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.horseShoeShadow()
        s.position = SCNVector3(p.x + 0.85, 0.01, p.z - 1.8)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishHorseShoeMaterials(on root: SCNNode) {
        let prefixes = ["htShoe"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.55 }
                mat.metalness.contents = 0.4
            }
        }
    }
}
