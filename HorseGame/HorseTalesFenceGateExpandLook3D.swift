import SceneKit
import UIKit

/// Soft HT fence gate expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFenceGateExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addGate(on: root)
        addHinge(on: root)
        addLatch(on: root)
        addRails(on: root)
        addArch(on: root)
        addSign(on: root)
        addFlowers(on: root)
        addLatchRope(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishFenceGateExpandMaterials(on: root)
    }

    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htGatePosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGatePosts"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let post = GeometryKit3D.fenceGateExpandPost(index: i)
            post.position = SCNVector3(p.x - 1.0 + Float(i) * 2.2, 0, p.z + 3.0)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addGate(on root: SCNNode) {
        if root.childNode(withName: "htGateDoor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateDoor"
        let p = WorldCoords3D.place(.pasture)
        let g = GeometryKit3D.fenceGateExpandDoor()
        g.position = SCNVector3(p.x + 0.1, 0, p.z + 3.0)
        g.eulerAngles.y = 0.35
        group.addChildNode(g); root.addChildNode(group)
    }

    private static func addHinge(on root: SCNNode) {
        if root.childNode(withName: "htGateHinge", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateHinge"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let h = GeometryKit3D.fenceGateExpandHinge(index: i)
            h.position = SCNVector3(p.x - 1.0, 0.4 + Float(i) * 0.6, p.z + 3.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addLatch(on root: SCNNode) {
        if root.childNode(withName: "htGateLatch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateLatch"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.fenceGateExpandLatch()
        l.position = SCNVector3(p.x + 1.0, 0.7, p.z + 3.0)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addRails(on root: SCNNode) {
        if root.childNode(withName: "htGateRails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateRails"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let r = GeometryKit3D.fenceGateExpandRail(index: i)
            r.position = SCNVector3(p.x + 0.1, 0.35 + Float(i) * 0.35, p.z + 3.0)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addArch(on root: SCNNode) {
        if root.childNode(withName: "htGateArch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateArch"
        let p = WorldCoords3D.place(.pasture)
        let a = GeometryKit3D.fenceGateExpandArch()
        a.position = SCNVector3(p.x + 0.1, 1.4, p.z + 3.0)
        group.addChildNode(a); root.addChildNode(group)
    }

    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htGateSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateSign"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.fenceGateExpandSign()
        s.position = SCNVector3(p.x + 0.1, 1.55, p.z + 3.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htGateFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateFlowers"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let f = GeometryKit3D.fenceGateExpandFlower(index: i)
            f.position = SCNVector3(p.x - 0.8 + Float(i) * 0.5, 0, p.z + 2.7)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addLatchRope(on root: SCNNode) {
        if root.childNode(withName: "htGateRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateRope"
        let p = WorldCoords3D.place(.pasture)
        let r = GeometryKit3D.fenceGateExpandRope()
        r.position = SCNVector3(p.x + 1.05, 0.7, p.z + 3.0)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htGatePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGatePath"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.fenceGateExpandPath(index: i)
            s.position = SCNVector3(p.x - 0.3 + Float(i) * 0.4, 0, p.z + 3.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htGateBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.fenceGateExpandBase()
        b.position = SCNVector3(p.x + 0.1, 0, p.z + 3.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htGateShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGateShadow"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.fenceGateExpandShadow()
        s.position = SCNVector3(p.x + 0.1, 0.01, p.z + 3.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishFenceGateExpandMaterials(on root: SCNNode) {
        let prefixes = ["htGate"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.05
            }
        }
    }
}
