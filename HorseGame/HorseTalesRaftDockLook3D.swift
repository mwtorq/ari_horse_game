import SceneKit
import UIKit

/// Soft HT RaftDock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRaftDockLook3D {

    static func applyAll(on root: SCNNode) {
        addRaftDeck(on: root)
        addRaftLogs(on: root)
        addRaftRope(on: root)
        addRaftPaddle(on: root)
        addRaftCrate(on: root)
        addRaftBarrel(on: root)
        addRaftPosts(on: root)
        addRaftLantern(on: root)
        addRaftLifeRing(on: root)
        addRaftWater(on: root)
        addRaftBase(on: root)
        addRaftShadow(on: root)
        polishRaftDockMaterials(on: root)
    }

    private static func addRaftDeck(on root: SCNNode) {
        if root.childNode(withName: "htRaftDeck", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftDeck"
        let p = WorldCoords3D.place(.beach)
        let d = GeometryKit3D.raftDockDeck()
        d.position = SCNVector3(p.x - 1.5, 0.15, p.z + 2.0)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addRaftLogs(on root: SCNNode) {
        if root.childNode(withName: "htRaftLogs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftLogs"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let l = GeometryKit3D.raftDockLog(index: i)
            l.position = SCNVector3(p.x - 1.5, 0.05, p.z + 1.3 + Float(i) * 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addRaftRope(on root: SCNNode) {
        if root.childNode(withName: "htRaftRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftRope"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.raftDockRope()
        r.position = SCNVector3(p.x - 0.8, 0.25, p.z + 1.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addRaftPaddle(on root: SCNNode) {
        if root.childNode(withName: "htRaftPaddle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftPaddle"
        let p = WorldCoords3D.place(.beach)
        let pad = GeometryKit3D.raftDockPaddle()
        pad.position = SCNVector3(p.x - 0.9, 0.4, p.z + 2.2)
        group.addChildNode(pad)
        root.addChildNode(group)
    }

    private static func addRaftCrate(on root: SCNNode) {
        if root.childNode(withName: "htRaftCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftCrate"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.raftDockCrate()
        c.position = SCNVector3(p.x - 1.8, 0.3, p.z + 1.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addRaftBarrel(on root: SCNNode) {
        if root.childNode(withName: "htRaftBarrel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftBarrel"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.raftDockBarrel()
        b.position = SCNVector3(p.x - 1.2, 0.35, p.z + 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addRaftPosts(on root: SCNNode) {
        if root.childNode(withName: "htRaftPosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftPosts"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let post = GeometryKit3D.raftDockPost(index: i)
            post.position = SCNVector3(p.x - 0.6, 0.2, p.z + 1.2 + Float(i) * 1.5)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addRaftLantern(on root: SCNNode) {
        if root.childNode(withName: "htRaftLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftLantern"
        let p = WorldCoords3D.place(.beach)
        let l = GeometryKit3D.raftDockLantern()
        l.position = SCNVector3(p.x - 0.6, 0.7, p.z + 1.2)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addRaftLifeRing(on root: SCNNode) {
        if root.childNode(withName: "htRaftLifeRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftLifeRing"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.raftDockLifeRing()
        r.position = SCNVector3(p.x - 2.1, 0.35, p.z + 2.3)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addRaftWater(on root: SCNNode) {
        if root.childNode(withName: "htRaftWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftWater"
        let p = WorldCoords3D.place(.beach)
        let w = GeometryKit3D.raftDockWater()
        w.position = SCNVector3(p.x - 1.5, -0.1, p.z + 2.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addRaftBase(on root: SCNNode) {
        if root.childNode(withName: "htRaftBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.raftDockBase()
        b.position = SCNVector3(p.x - 1.5, 0.02, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addRaftShadow(on root: SCNNode) {
        if root.childNode(withName: "htRaftShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaftShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.raftDockShadow()
        sh.position = SCNVector3(p.x - 1.5, 0.005, p.z + 2.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishRaftDockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
