import SceneKit
import UIKit

/// Soft HT wheelbarrow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWheelbarrowLook3D {

    static func applyAll(on root: SCNNode) {
        addBasin(on: root)
        addWheel(on: root)
        addHandles(on: root)
        addLegs(on: root)
        addDirt(on: root)
        addHay(on: root)
        addRake(on: root)
        addBucket(on: root)
        addGloves(on: root)
        addMud(on: root)
        addBlock(on: root)
        addShadow(on: root)
        polishWheelbarrowMaterials(on: root)
    }

    private static func addBasin(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowBasin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowBasin"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.wheelbarrowBasin()
        b.position = SCNVector3(p.x + 1.2, 0, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWheel(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowWheel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowWheel"
        let p = WorldCoords3D.place(.frankGarden)
        let w = GeometryKit3D.wheelbarrowWheel()
        w.position = SCNVector3(p.x + 1.7, 0.22, p.z + 1.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addHandles(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowHandles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowHandles"
        let p = WorldCoords3D.place(.frankGarden)
        let h = GeometryKit3D.wheelbarrowHandles()
        h.position = SCNVector3(p.x + 1.2, 0, p.z + 1.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addLegs(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowLegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowLegs"
        let p = WorldCoords3D.place(.frankGarden)
        let l = GeometryKit3D.wheelbarrowLegs()
        l.position = SCNVector3(p.x + 1.2, 0, p.z + 1.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addDirt(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowDirt", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowDirt"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let d = GeometryKit3D.wheelbarrowDirtLoad(index: i)
            d.position = SCNVector3(p.x + 1.2 + Float(i) * 0.15 - 0.15, 0.55, p.z + 1.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addHay(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowHay", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowHay"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let h = GeometryKit3D.wheelbarrowHayTuft(index: i)
            h.position = SCNVector3(p.x + 1.05 + Float(i) * 0.2, 0.58, p.z + 1.35)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addRake(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowRake", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowRake"
        let p = WorldCoords3D.place(.frankGarden)
        let r = GeometryKit3D.wheelbarrowRake()
        r.position = SCNVector3(p.x + 0.6, 0, p.z + 1.8)
        r.eulerAngles.z = 0.3
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowBucket"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.wheelbarrowBucket()
        b.position = SCNVector3(p.x + 0.9, 0, p.z + 2.1)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addGloves(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowGloves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowGloves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let g = GeometryKit3D.wheelbarrowGlove(index: i)
            g.position = SCNVector3(p.x + 0.75 + Float(i) * 0.15, 0.02, p.z + 1.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addMud(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowMud", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowMud"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let m = GeometryKit3D.wheelbarrowMudTrail(index: i)
            m.position = SCNVector3(p.x + 1.9 + Float(i) * 0.25, 0.01, p.z + 1.5)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addBlock(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowBlock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowBlock"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.wheelbarrowStandBlock()
        b.position = SCNVector3(p.x + 0.85, 0, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWheelbarrowShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWheelbarrowShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.flagShadowDisc()
        s.position = SCNVector3(p.x + 1.2, 0.01, p.z + 1.5)
        s.scale = SCNVector3(1.4, 1, 0.9)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishWheelbarrowMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htWheelbarrowBasin",
            "htWheelbarrowWheel",
            "htWheelbarrowHandles",
            "htWheelbarrowLegs",
            "htWheelbarrowDirt",
            "htWheelbarrowHay",
            "htWheelbarrowRake",
            "htWheelbarrowBucket",
            "htWheelbarrowGloves",
            "htWheelbarrowMud",
            "htWheelbarrowBlock",
            "htWheelbarrowShadow",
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
