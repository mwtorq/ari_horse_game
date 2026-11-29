import SceneKit
import UIKit

/// Soft HT arenagate accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesArenaGateLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addBar(on: root)
        addLatch(on: root)
        addHinges(on: root)
        addSign(on: root)
        addFlowers(on: root)
        addCones(on: root)
        addPath(on: root)
        addChain(on: root)
        addFlags(on: root)
        addMat(on: root)
        addShadow(on: root)
        polishArenaGateMaterials(on: root)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htArenaGatePosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGatePosts"
        let p = WorldCoords3D.place(.jumpArena)
        let posts = GeometryKit3D.arenaGatePosts()
        posts.position = SCNVector3(p.x - 4.0, 0, p.z + 3.0)
        group.addChildNode(posts)
        root.addChildNode(group)
    

    }
    private static func addBar(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateBar", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateBar"
        let p = WorldCoords3D.place(.jumpArena)
        let bar = GeometryKit3D.arenaGateBar()
        bar.position = SCNVector3(p.x - 4.0, 0, p.z + 3.0)
        group.addChildNode(bar)
        root.addChildNode(group)
    

    }
    private static func addLatch(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateLatch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateLatch"
        let p = WorldCoords3D.place(.jumpArena)
        let l = GeometryKit3D.arenaGateLatch()
        l.position = SCNVector3(p.x - 4.0, 1.0, p.z + 3.1)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addHinges(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateHinges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateHinges"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<3 {
            let h = GeometryKit3D.arenaGateHinge(index: i)
            h.position = SCNVector3(p.x - 5.0, 0.4 + Float(i) * 0.4, p.z + 3.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    

    }
    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateSign"
        let p = WorldCoords3D.place(.jumpArena)
        let s = GeometryKit3D.arenaGateSign()
        s.position = SCNVector3(p.x - 4.0, 1.4, p.z + 3.1)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateFlowers"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let f = GeometryKit3D.arenaGateFlower(index: i)
            f.position = SCNVector3(p.x - 5.2 + Float(i) * 2.4, 0, p.z + 3.3)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addCones(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateCones"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let c = GeometryKit3D.arenaGateCone(index: i)
            c.position = SCNVector3(p.x - 4.5 + Float(i) * 1.0, 0, p.z + 3.5)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htArenaGatePath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGatePath"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<4 {
            let s = GeometryKit3D.arenaGatePath(index: i)
            s.position = SCNVector3(p.x - 4.0, 0, p.z + 3.8 + Float(i) * 0.45)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addChain(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateChain", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateChain"
        let p = WorldCoords3D.place(.jumpArena)
        let c = GeometryKit3D.arenaGateChain()
        c.position = SCNVector3(p.x - 4.0, 0.6, p.z + 3.1)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addFlags(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateFlags"
        let p = WorldCoords3D.place(.jumpArena)
        for i in 0..<2 {
            let f = GeometryKit3D.arenaGateFlag(index: i)
            f.position = SCNVector3(p.x - 5.0 + Float(i) * 2.0, 1.6, p.z + 3.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateMat"
        let p = WorldCoords3D.place(.jumpArena)
        let m = GeometryKit3D.arenaGateMat()
        m.position = SCNVector3(p.x - 4.0, 0, p.z + 3.0)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htArenaGateShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaGateShadow"
        let p = WorldCoords3D.place(.jumpArena)
        let s = GeometryKit3D.arenaGateShadow()
        s.position = SCNVector3(p.x - 4.0, 0.01, p.z + 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishArenaGateMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htArenaGatePosts",
            "htArenaGateBar",
            "htArenaGateLatch",
            "htArenaGateHinges",
            "htArenaGateSign",
            "htArenaGateFlowers",
            "htArenaGateCones",
            "htArenaGatePath",
            "htArenaGateChain",
            "htArenaGateFlags",
            "htArenaGateMat",
            "htArenaGateShadow",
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
