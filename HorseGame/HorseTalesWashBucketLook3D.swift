import SceneKit
import UIKit

/// Soft HT washbucket accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWashBucketLook3D {

    static func applyAll(on root: SCNNode) {
        addBuckets(on: root)
        addHandles(on: root)
        addSponges(on: root)
        addSoap(on: root)
        addHose(on: root)
        addNozzle(on: root)
        addDrain(on: root)
        addPuddles(on: root)
        addTowels(on: root)
        addBrushes(on: root)
        addMat(on: root)
        addShadow(on: root)
        polishWashBucketMaterials(on: root)
    

    }
    private static func addBuckets(on root: SCNNode) {
        if root.childNode(withName: "htWashBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashBuckets"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let b = GeometryKit3D.washBucketBody(index: i)
            b.position = SCNVector3(p.x - 0.5 + Float(i) * 0.5, 0, p.z + 1.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addHandles(on root: SCNNode) {
        if root.childNode(withName: "htWashHandles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashHandles"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let h = GeometryKit3D.washBucketHandle(index: i)
            h.position = SCNVector3(p.x - 0.5 + Float(i) * 0.5, 0, p.z + 1.5)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addSponges(on root: SCNNode) {
        if root.childNode(withName: "htWashSponges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashSponges"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let s = GeometryKit3D.washSponge(index: i)
            s.position = SCNVector3(p.x - 0.6 + Float(i) * 0.2, 0.02, p.z + 1.8)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addSoap(on root: SCNNode) {
        if root.childNode(withName: "htWashSoap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashSoap"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.washSoapBottle()
        s.position = SCNVector3(p.x + 1.0, 0, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addHose(on root: SCNNode) {
        if root.childNode(withName: "htWashHose", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashHose"
        let p = WorldCoords3D.place(.washRack)
        let h = GeometryKit3D.washHose()
        h.position = SCNVector3(p.x + 0.5, 0, p.z + 1.9)
        group.addChildNode(h)
        root.addChildNode(group)
    

    }
    private static func addNozzle(on root: SCNNode) {
        if root.childNode(withName: "htWashNozzle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashNozzle"
        let p = WorldCoords3D.place(.washRack)
        let n = GeometryKit3D.washNozzle()
        n.position = SCNVector3(p.x + 1.2, 0.05, p.z + 1.9)
        group.addChildNode(n)
        root.addChildNode(group)
    

    }
    private static func addDrain(on root: SCNNode) {
        if root.childNode(withName: "htWashDrain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashDrain"
        let p = WorldCoords3D.place(.washRack)
        let d = GeometryKit3D.washDrainGrate()
        d.position = SCNVector3(p.x, 0.01, p.z + 1.2)
        group.addChildNode(d)
        root.addChildNode(group)
    

    }
    private static func addPuddles(on root: SCNNode) {
        if root.childNode(withName: "htWashPuddles", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashPuddles"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<3 {
            let p0 = GeometryKit3D.washPuddle(index: i)
            p0.position = SCNVector3(p.x - 0.4 + Float(i) * 0.4, 0.01, p.z + 1.1)
            group.addChildNode(p0)
        }
        root.addChildNode(group)
    

    }
    private static func addTowels(on root: SCNNode) {
        if root.childNode(withName: "htWashTowels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashTowels"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let t = GeometryKit3D.washTowel(index: i)
            t.position = SCNVector3(p.x + 1.2, Float(i) * 0.05, p.z + 1.7)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    

    }
    private static func addBrushes(on root: SCNNode) {
        if root.childNode(withName: "htWashBrushes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashBrushes"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let b = GeometryKit3D.washBrush(index: i)
            b.position = SCNVector3(p.x - 0.8 + Float(i) * 0.2, 0, p.z + 1.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htWashMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashMat"
        let p = WorldCoords3D.place(.washRack)
        let m = GeometryKit3D.washMat()
        m.position = SCNVector3(p.x, 0, p.z + 1.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWashShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashShadow"
        let p = WorldCoords3D.place(.washRack)
        let s = GeometryKit3D.washBucketShadow()
        s.position = SCNVector3(p.x, 0.01, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishWashBucketMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htWashBuckets",
            "htWashHandles",
            "htWashSponges",
            "htWashSoap",
            "htWashHose",
            "htWashNozzle",
            "htWashDrain",
            "htWashPuddles",
            "htWashTowels",
            "htWashBrushes",
            "htWashMat",
            "htWashShadow",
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
