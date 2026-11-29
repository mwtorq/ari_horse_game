import SceneKit
import UIKit

/// Soft HT pumpkinpatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPumpkinPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addVines(on: root)
        addPumpkins(on: root)
        addHay(on: root)
        addWagon(on: root)
        addScare(on: root)
        addLeaves(on: root)
        addGourds(on: root)
        addFence(on: root)
        addSign(on: root)
        addCorn(on: root)
        addCrate(on: root)
        addShadow(on: root)
        polishPumpkinPatchMaterials(on: root)
    }

    private static func addVines(on root: SCNNode) {
        if root.childNode(withName: "htPumpVines", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpVines"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let v = GeometryKit3D.pumpkinVine(index: i)
            v.position = SCNVector3(p.x - 2.0 + Float(i) * 1.0, 0, p.z + 2.0)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addPumpkins(on root: SCNNode) {
        if root.childNode(withName: "htPumpkins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpkins"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let pk = GeometryKit3D.pumpkinFruit(index: i)
            pk.position = SCNVector3(p.x - 1.8 + Float(i) * 0.9, 0, p.z + 2.2 + Float(i % 2) * 0.4)
            group.addChildNode(pk)
        }
        root.addChildNode(group)
    }

    private static func addHay(on root: SCNNode) {
        if root.childNode(withName: "htPumpHay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpHay"
        let p = WorldCoords3D.place(.wildMeadow)
        let h = GeometryKit3D.pumpkinHayBale()
        h.position = SCNVector3(p.x + 2.5, 0, p.z + 2.0)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addWagon(on root: SCNNode) {
        if root.childNode(withName: "htPumpWagon", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpWagon"
        let p = WorldCoords3D.place(.wildMeadow)
        let w = GeometryKit3D.pumpkinWagon()
        w.position = SCNVector3(p.x + 3.5, 0, p.z + 2.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addScare(on root: SCNNode) {
        if root.childNode(withName: "htPumpScare", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpScare"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.pumpkinScarecrowMini()
        s.position = SCNVector3(p.x - 0.5, 0, p.z + 3.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPumpLeaves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let l = GeometryKit3D.pumpkinLeafPile(index: i)
            l.position = SCNVector3(p.x - 2.5 + Float(i) * 1.5, 0, p.z + 1.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addGourds(on root: SCNNode) {
        if root.childNode(withName: "htPumpGourds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpGourds"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let g = GeometryKit3D.pumpkinGourd(index: i)
            g.position = SCNVector3(p.x + 2.3 + Float(i) * 0.25, 0.35, p.z + 2.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htPumpFence", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpFence"
        let p = WorldCoords3D.place(.wildMeadow)
        let f = GeometryKit3D.pumpkinFence()
        f.position = SCNVector3(p.x + 0.5, 0, p.z + 1.2)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htPumpSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpSign"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.pumpkinSign()
        s.position = SCNVector3(p.x - 3.0, 0, p.z + 1.8)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCorn(on root: SCNNode) {
        if root.childNode(withName: "htPumpCorn", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpCorn"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let c = GeometryKit3D.pumpkinCornStalk(index: i)
            c.position = SCNVector3(p.x - 3.5 + Float(i) * 0.4, 0, p.z + 3.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCrate(on root: SCNNode) {
        if root.childNode(withName: "htPumpCrate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpCrate"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.pumpkinCrate()
        c.position = SCNVector3(p.x + 3.2, 0, p.z + 1.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htPumpShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPumpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.flagShadowDisc()
        s.position = SCNVector3(p.x + 0.5, 0.01, p.z + 2.2)
        s.scale = SCNVector3(3.0, 1, 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishPumpkinPatchMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htPumpVines",
            "htPumpkins",
            "htPumpHay",
            "htPumpWagon",
            "htPumpScare",
            "htPumpLeaves",
            "htPumpGourds",
            "htPumpFence",
            "htPumpSign",
            "htPumpCorn",
            "htPumpCrate",
            "htPumpShadow",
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
