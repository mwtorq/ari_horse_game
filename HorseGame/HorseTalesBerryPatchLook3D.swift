import SceneKit
import UIKit

/// Soft HT berrypatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBerryPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addBushes(on: root)
        addTrellis(on: root)
        addBasket(on: root)
        addNet(on: root)
        addLadder(on: root)
        addPath(on: root)
        addScare(on: root)
        addMulch(on: root)
        addSign(on: root)
        addCrate(on: root)
        addIrrig(on: root)
        addShadow(on: root)
        polishBerryPatchMaterials(on: root)
    }

    private static func addBushes(on root: SCNNode) {
        if root.childNode(withName: "htBerryBushes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryBushes"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let b = GeometryKit3D.berryBush(index: i)
            b.position = SCNVector3(p.x + 2.0 + Float(i % 2) * 1.2, 0, p.z - 2.0 - Float(i / 2) * 1.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addTrellis(on root: SCNNode) {
        if root.childNode(withName: "htBerryTrellis", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryTrellis"
        let p = WorldCoords3D.place(.orchard)
        let t = GeometryKit3D.berryTrellis()
        t.position = SCNVector3(p.x + 3.5, 0, p.z - 2.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addBasket(on root: SCNNode) {
        if root.childNode(withName: "htBerryBasket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryBasket"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.berryBasket()
        b.position = SCNVector3(p.x + 2.5, 0, p.z - 1.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addNet(on root: SCNNode) {
        if root.childNode(withName: "htBerryNet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryNet"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.berryNetting()
        n.position = SCNVector3(p.x + 2.6, 0, p.z - 2.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addLadder(on root: SCNNode) {
        if root.childNode(withName: "htBerryLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryLadder"
        let p = WorldCoords3D.place(.orchard)
        let l = GeometryKit3D.berryLadder()
        l.position = SCNVector3(p.x + 4.2, 0, p.z - 2.0)
        l.eulerAngles.x = -0.2
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htBerryPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryPath"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let s = GeometryKit3D.berryPath(index: i)
            s.position = SCNVector3(p.x + 1.5 + Float(i) * 0.45, 0, p.z - 1.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addScare(on root: SCNNode) {
        if root.childNode(withName: "htBerryScare", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryScare"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.berryBirdScare()
        s.position = SCNVector3(p.x + 3.0, 1.2, p.z - 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addMulch(on root: SCNNode) {
        if root.childNode(withName: "htBerryMulch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryMulch"
        let p = WorldCoords3D.place(.orchard)
        let m = GeometryKit3D.berryMulchRing()
        m.position = SCNVector3(p.x + 2.0, 0, p.z - 2.0)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htBerrySign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerrySign"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.berrySign()
        s.position = SCNVector3(p.x + 1.2, 0, p.z - 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCrate(on root: SCNNode) {
        if root.childNode(withName: "htBerryCrate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryCrate"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.berryCrate()
        c.position = SCNVector3(p.x + 3.8, 0, p.z - 1.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addIrrig(on root: SCNNode) {
        if root.childNode(withName: "htBerryIrrig", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryIrrig"
        let p = WorldCoords3D.place(.orchard)
        let i = GeometryKit3D.berryIrrigation()
        i.position = SCNVector3(p.x + 2.5, 0, p.z - 3.0)
        group.addChildNode(i)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htBerryShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBerryShadow"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.flagShadowDisc()
        s.position = SCNVector3(p.x + 2.6, 0.01, p.z - 2.3)
        s.scale = SCNVector3(2.0, 1, 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishBerryPatchMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htBerryBushes",
            "htBerryTrellis",
            "htBerryBasket",
            "htBerryNet",
            "htBerryLadder",
            "htBerryPath",
            "htBerryScare",
            "htBerryMulch",
            "htBerrySign",
            "htBerryCrate",
            "htBerryIrrig",
            "htBerryShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
