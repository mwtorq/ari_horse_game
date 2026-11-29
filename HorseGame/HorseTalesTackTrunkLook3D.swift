import SceneKit
import UIKit

/// Soft HT tacktrunk accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTackTrunkLook3D {

    static func applyAll(on root: SCNNode) {
        addTrunk(on: root)
        addLatch(on: root)
        addHandles(on: root)
        addBlankets(on: root)
        addBridles(on: root)
        addBoots(on: root)
        addHelmet(on: root)
        addGroom(on: root)
        addSoap(on: root)
        addTag(on: root)
        addRugs(on: root)
        addShadow(on: root)
        polishTackTrunkMaterials(on: root)
    

    }
    private static func addTrunk(on root: SCNNode) {
        if root.childNode(withName: "htTackTrunk", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackTrunk"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.tackTrunkBody()
        t.position = SCNVector3(p.x - 2.5, 0, p.z + 2.0)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addLatch(on root: SCNNode) {
        if root.childNode(withName: "htTackLatch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackLatch"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.tackTrunkLatch()
        l.position = SCNVector3(p.x - 2.5, 0.45, p.z + 2.32)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addHandles(on root: SCNNode) {
        if root.childNode(withName: "htTackHandles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackHandles"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let h = GeometryKit3D.tackTrunkHandle(index: i)
            h.position = SCNVector3(p.x - 2.5 + (i == 0 ? -0.55 : 0.55), 0.35, p.z + 2.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addBlankets(on root: SCNNode) {
        if root.childNode(withName: "htTackBlankets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackBlankets"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.tackBlanketRoll(index: i)
            b.position = SCNVector3(p.x - 2.5, 0.7 + Float(i) * 0.12, p.z + 2.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addBridles(on root: SCNNode) {
        if root.childNode(withName: "htTackBridles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackBridles"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.tackBridleHook(index: i)
            b.position = SCNVector3(p.x - 1.8, 0.8 + Float(i) * 0.25, p.z + 2.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addBoots(on root: SCNNode) {
        if root.childNode(withName: "htTackBoots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackBoots"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.tackBootPair()
        b.position = SCNVector3(p.x - 3.1, 0, p.z + 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addHelmet(on root: SCNNode) {
        if root.childNode(withName: "htTackHelmet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackHelmet"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.tackHelmet()
        h.position = SCNVector3(p.x - 2.2, 0.65, p.z + 2.0)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addGroom(on root: SCNNode) {
        if root.childNode(withName: "htTackGroom", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackGroom"
        let p = WorldCoords3D.place(.barn)
        let g = GeometryKit3D.tackGroomingBox()
        g.position = SCNVector3(p.x - 3.0, 0, p.z + 2.4)
        group.addChildNode(g)
        root.addChildNode(group)
    

    }
    private static func addSoap(on root: SCNNode) {
        if root.childNode(withName: "htTackSoap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackSoap"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.tackSaddleSoap()
        s.position = SCNVector3(p.x - 2.9, 0.25, p.z + 2.4)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addTag(on root: SCNNode) {
        if root.childNode(withName: "htTackTag", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackTag"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.tackNameTag()
        t.position = SCNVector3(p.x - 2.5, 0.55, p.z + 2.32)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addRugs(on root: SCNNode) {
        if root.childNode(withName: "htTackRugs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackRugs"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let r = GeometryKit3D.tackRugFold(index: i)
            r.position = SCNVector3(p.x - 2.0 - Float(i) * 0.1, Float(i) * 0.08, p.z + 1.6)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htTackShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTackShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.tackTrunkShadow()
        s.position = SCNVector3(p.x - 2.5, 0.01, p.z + 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishTackTrunkMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htTackTrunk",
            "htTackLatch",
            "htTackHandles",
            "htTackBlankets",
            "htTackBridles",
            "htTackBoots",
            "htTackHelmet",
            "htTackGroom",
            "htTackSoap",
            "htTackTag",
            "htTackRugs",
            "htTackShadow",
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
