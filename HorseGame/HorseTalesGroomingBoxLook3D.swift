import SceneKit
import UIKit

/// Soft HT groomingbox accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGroomingBoxLook3D {

    static func applyAll(on root: SCNNode) {
        addBox(on: root)
        addBrushes(on: root)
        addCurry(on: root)
        addPick(on: root)
        addComb(on: root)
        addSponges(on: root)
        addSpray(on: root)
        addTowels(on: root)
        addScissors(on: root)
        addLatch(on: root)
        addHandle(on: root)
        addShadow(on: root)
        polishGroomingBoxMaterials(on: root)
    

    }
    private static func addBox(on root: SCNNode) {
        if root.childNode(withName: "htGroomBox", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomBox"
        let p = WorldCoords3D.place(.washRack)
        let b = GeometryKit3D.groomingBoxBody()
        b.position = SCNVector3(p.x - 1.5, 0, p.z + 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addBrushes(on root: SCNNode) {
        if root.childNode(withName: "htGroomBrushes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomBrushes"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let br = GeometryKit3D.groomingBrush(index: i)
            br.position = SCNVector3(p.x - 1.7 + Float(i) * 0.15, 0.35, p.z + 1.2)
            group.addChildNode(br)
        }
        root.addChildNode(group)
    

    }
    private static func addCurry(on root: SCNNode) {
        if root.childNode(withName: "htGroomCurry", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomCurry"
        let p = WorldCoords3D.place(.washRack)
        let c = GeometryKit3D.groomingCurryComb()
        c.position = SCNVector3(p.x - 1.35, 0.35, p.z + 1.05)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addPick(on root: SCNNode) {
        if root.childNode(withName: "htGroomPick", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomPick"
        let p = WorldCoords3D.place(.washRack)
        let pk = GeometryKit3D.groomingHoofPick()
        pk.position = SCNVector3(p.x - 1.2, 0.35, p.z + 1.25)
        group.addChildNode(pk)
        root.addChildNode(group)
    

    }
    private static func addComb(on root: SCNNode) {
        if root.childNode(withName: "htGroomComb", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomComb"
        let p = WorldCoords3D.place(.washRack)
        let c = GeometryKit3D.groomingManeComb()
        c.position = SCNVector3(p.x - 1.5, 0.35, p.z + 1.35)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addSponges(on root: SCNNode) {
        if root.childNode(withName: "htGroomSponges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomSponges"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let s = GeometryKit3D.groomingSponge(index: i)
            s.position = SCNVector3(p.x - 1.6 + Float(i) * 0.15, 0.02, p.z + 1.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addSpray(on root: SCNNode) {
        if root.childNode(withName: "htGroomSpray", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomSpray"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.groomingSprayBottle()
        s.position = SCNVector3(p.x - 1.9, 0, p.z + 1.4)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addTowels(on root: SCNNode) {
        if root.childNode(withName: "htGroomTowels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomTowels"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let t = GeometryKit3D.groomingTowel(index: i)
            t.position = SCNVector3(p.x - 1.1, Float(i) * 0.05, p.z + 1.0)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    

    }
    private static func addScissors(on root: SCNNode) {
        if root.childNode(withName: "htGroomScissors", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomScissors"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.groomingScissors()
        s.position = SCNVector3(p.x - 1.4, 0.35, p.z + 1.15)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addLatch(on root: SCNNode) {
        if root.childNode(withName: "htGroomLatch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomLatch"
        let p = WorldCoords3D.place(.washRack)
        let l = GeometryKit3D.groomingBoxLatch()
        l.position = SCNVector3(p.x - 1.5, 0.28, p.z + 1.42)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htGroomHandle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomHandle"
        let p = WorldCoords3D.place(.washRack)
        let h = GeometryKit3D.groomingBoxHandle()
        h.position = SCNVector3(p.x - 1.5, 0.38, p.z + 1.2)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htGroomShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGroomShadow"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.groomingBoxShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z + 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishGroomingBoxMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htGroomBox",
            "htGroomBrushes",
            "htGroomCurry",
            "htGroomPick",
            "htGroomComb",
            "htGroomSponges",
            "htGroomSpray",
            "htGroomTowels",
            "htGroomScissors",
            "htGroomLatch",
            "htGroomHandle",
            "htGroomShadow",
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
