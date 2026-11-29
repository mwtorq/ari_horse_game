import SceneKit
import UIKit

/// Soft HT feedbin accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFeedBinLook3D {

    static func applyAll(on root: SCNNode) {
        addBin(on: root)
        addScoop(on: root)
        addSpill(on: root)
        addSacks(on: root)
        addLabel(on: root)
        addBuckets(on: root)
        addHinges(on: root)
        addCup(on: root)
        addPallet(on: root)
        addCatBowl(on: root)
        addBroom(on: root)
        addShadow(on: root)
        polishFeedBinMaterials(on: root)
    

    }
    private static func addBin(on root: SCNNode) {
        if root.childNode(withName: "htFeedBin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedBin"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.feedBinBody()
        b.position = SCNVector3(p.x + 3.0, 0, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addScoop(on root: SCNNode) {
        if root.childNode(withName: "htFeedScoop", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedScoop"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.feedBinScoop()
        s.position = SCNVector3(p.x + 3.5, 1.05, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addSpill(on root: SCNNode) {
        if root.childNode(withName: "htFeedSpill", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedSpill"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.feedGrainSpill(index: i)
            s.position = SCNVector3(p.x + 3.3 + Float(i) * 0.2, 0, p.z - 1.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addSacks(on root: SCNNode) {
        if root.childNode(withName: "htFeedSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedSacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.feedSack(material: nil)
            s.name = "htFeedSack-\(i)"
            s.position = SCNVector3(p.x + 2.3 + Float(i) * 0.15, 0, p.z - 1.8 - Float(i) * 0.05)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addLabel(on root: SCNNode) {
        if root.childNode(withName: "htFeedLabel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedLabel"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.feedBinLabel()
        l.position = SCNVector3(p.x + 3.0, 0.7, p.z - 1.12)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addBuckets(on root: SCNNode) {
        if root.childNode(withName: "htFeedBuckets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedBuckets"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.feedBucket(index: i)
            b.position = SCNVector3(p.x + 3.6 + Float(i) * 0.35, 0, p.z - 1.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addHinges(on root: SCNNode) {
        if root.childNode(withName: "htFeedHinges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedHinges"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let h = GeometryKit3D.feedBinHinge(index: i)
            h.position = SCNVector3(p.x + 2.7 + Float(i) * 0.6, 1.0, p.z - 1.5)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addCup(on root: SCNNode) {
        if root.childNode(withName: "htFeedCup", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedCup"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.feedMeasureCup()
        c.position = SCNVector3(p.x + 3.4, 1.05, p.z - 1.7)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addPallet(on root: SCNNode) {
        if root.childNode(withName: "htFeedPallet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedPallet"
        let p = WorldCoords3D.place(.barn)
        let p0 = GeometryKit3D.feedBinPallet()
        p0.position = SCNVector3(p.x + 3.0, 0, p.z - 1.5)
        group.addChildNode(p0)
        root.addChildNode(group)
    

    }
    private static func addCatBowl(on root: SCNNode) {
        if root.childNode(withName: "htFeedCatBowl", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedCatBowl"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.feedCatBowl()
        c.position = SCNVector3(p.x + 2.5, 0, p.z - 1.2)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addBroom(on root: SCNNode) {
        if root.childNode(withName: "htFeedBroom", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedBroom"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.feedBinBroom()
        b.position = SCNVector3(p.x + 3.7, 0, p.z - 1.9)
        b.eulerAngles.z = 0.15
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htFeedShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFeedShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.feedBinShadow()
        s.position = SCNVector3(p.x + 3.0, 0.01, p.z - 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishFeedBinMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htFeedBin",
            "htFeedScoop",
            "htFeedSpill",
            "htFeedSacks",
            "htFeedLabel",
            "htFeedBuckets",
            "htFeedHinges",
            "htFeedCup",
            "htFeedPallet",
            "htFeedCatBowl",
            "htFeedBroom",
            "htFeedShadow",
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
