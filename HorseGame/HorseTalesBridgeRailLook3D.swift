import SceneKit
import UIKit

/// Soft HT bridgerail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBridgeRailLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addBars(on: root)
        addDeck(on: root)
        addPlanks(on: root)
        addBolts(on: root)
        addCaps(on: root)
        addMoss(on: root)
        addLantern(on: root)
        addWater(on: root)
        addFlowers(on: root)
        addPiers(on: root)
        addShadow(on: root)
        polishBridgeRailMaterials(on: root)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htBridgePosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgePosts"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let post = GeometryKit3D.bridgeRailPost(index: i)
            let side: Float = i < 3 ? -0.7 : 0.7
            post.position = SCNVector3(p.x - 3.0 + Float(i % 3) * 1.5, 0, p.z + 2.0 + side)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    

    }
    private static func addBars(on root: SCNNode) {
        if root.childNode(withName: "htBridgeBars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeBars"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let bar = GeometryKit3D.bridgeRailBar(index: i)
            let side: Float = i < 2 ? -0.7 : 0.7
            bar.position = SCNVector3(p.x - 2.25 + Float(i % 2) * 1.5, 0, p.z + 2.0 + side)
            group.addChildNode(bar)
        }
        root.addChildNode(group)
    

    }
    private static func addDeck(on root: SCNNode) {
        if root.childNode(withName: "htBridgeDeck", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeDeck"
        let p = WorldCoords3D.place(.forest)
        let d = GeometryKit3D.bridgeRailDeck()
        d.position = SCNVector3(p.x - 1.5, 0, p.z + 2.0)
        group.addChildNode(d)
        root.addChildNode(group)
    

    }
    private static func addPlanks(on root: SCNNode) {
        if root.childNode(withName: "htBridgePlanks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgePlanks"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let pl = GeometryKit3D.bridgeRailPlank(index: i)
            pl.position = SCNVector3(p.x - 3.2 + Float(i) * 0.45, 0.08, p.z + 2.0)
            group.addChildNode(pl)
        }
        root.addChildNode(group)
    

    }
    private static func addBolts(on root: SCNNode) {
        if root.childNode(withName: "htBridgeBolts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeBolts"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let b = GeometryKit3D.bridgeRailBolt(index: i)
            b.position = SCNVector3(p.x - 3.0 + Float(i) * 0.8, 0.7, p.z + 1.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    

    }
    private static func addCaps(on root: SCNNode) {
        if root.childNode(withName: "htBridgeCaps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeCaps"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let c = GeometryKit3D.bridgeRailCap(index: i)
            let side: Float = i < 3 ? -0.7 : 0.7
            c.position = SCNVector3(p.x - 3.0 + Float(i % 3) * 1.5, 1.0, p.z + 2.0 + side)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htBridgeMoss", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let m = GeometryKit3D.bridgeRailMoss(index: i)
            m.position = SCNVector3(p.x - 2.5 + Float(i) * 1.0, 0.1, p.z + 2.6)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    

    }
    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htBridgeLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeLantern"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.bridgeRailLantern()
        l.position = SCNVector3(p.x - 1.5, 1.0, p.z + 1.3)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addWater(on root: SCNNode) {
        if root.childNode(withName: "htBridgeWater", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeWater"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let w = GeometryKit3D.bridgeRailWater(index: i)
            w.position = SCNVector3(p.x - 2.0 + Float(i) * 0.8, 0.01, p.z + 3.2)
            group.addChildNode(w)
        }
        root.addChildNode(group)
    

    }
    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htBridgeFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeFlowers"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.bridgeRailFlower(index: i)
            f.position = SCNVector3(p.x - 3.5 + Float(i) * 0.3, 0, p.z + 1.4)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addPiers(on root: SCNNode) {
        if root.childNode(withName: "htBridgePiers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgePiers"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let pier = GeometryKit3D.bridgeRailEndPier()
            pier.position = SCNVector3(p.x - 3.5 + Float(i) * 4.0, 0, p.z + 2.0)
            group.addChildNode(pier)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htBridgeRailShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBridgeRailShadow"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.bridgeRailShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z + 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishBridgeRailMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htBridgePosts",
            "htBridgeBars",
            "htBridgeDeck",
            "htBridgePlanks",
            "htBridgeBolts",
            "htBridgeCaps",
            "htBridgeMoss",
            "htBridgeLantern",
            "htBridgeWater",
            "htBridgeFlowers",
            "htBridgePiers",
            "htBridgeRailShadow",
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
