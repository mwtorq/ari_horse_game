import SceneKit
import UIKit

/// Soft HT gatearch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGateArchLook3D {

    static func applyAll(on root: SCNNode) {
        addArch(on: root)
        addGate(on: root)
        addHinges(on: root)
        addLatch(on: root)
        addClimbing(on: root)
        addLanterns(on: root)
        addThreshold(on: root)
        addPosts(on: root)
        addWreath(on: root)
        addPath(on: root)
        addPlanters(on: root)
        addBell(on: root)
        polishGateArchMaterials(on: root)
    }

    private static func addArch(on root: SCNNode) {
        if root.childNode(withName: "htGateArch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGateArch"
        let p = WorldCoords3D.place(.house)
        let a = GeometryKit3D.gardenGateArch()
        a.position = SCNVector3(p.x + 2.0, 0, p.z + 5.0)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addGate(on root: SCNNode) {
        if root.childNode(withName: "htArchGate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchGate"
        let p = WorldCoords3D.place(.house)
        let g = GeometryKit3D.gardenArchGate()
        g.position = SCNVector3(p.x + 2.0, 0, p.z + 5.0)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addHinges(on root: SCNNode) {
        if root.childNode(withName: "htGateHinges", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGateHinges"
        let p = WorldCoords3D.place(.house)
        let h = GeometryKit3D.gateHingeSet()
        h.position = SCNVector3(p.x + 1.5, 0.8, p.z + 5.0)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addLatch(on root: SCNNode) {
        if root.childNode(withName: "htGateLatch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGateLatch"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.gateLatch()
        l.position = SCNVector3(p.x + 2.4, 0.9, p.z + 5.05)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addClimbing(on root: SCNNode) {
        if root.childNode(withName: "htArchClimb", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchClimb"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let v = GeometryKit3D.trellisVine(index: i)
            v.position = SCNVector3(p.x + 1.6 + Float(i) * 0.3, 0.8, p.z + 4.95)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addLanterns(on root: SCNNode) {
        if root.childNode(withName: "htArchLanterns", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchLanterns"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let lan = GeometryKit3D.picnicLantern()
            lan.position = SCNVector3(p.x + 1.3 + Float(i) * 1.4, 2.0, p.z + 5.0)
            group.addChildNode(lan)
        }
        root.addChildNode(group)
    }

    private static func addThreshold(on root: SCNNode) {
        if root.childNode(withName: "htArchThresh", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchThresh"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.gateThresholdStone()
        t.position = SCNVector3(p.x + 2.0, 0.02, p.z + 5.0)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htArchPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchPosts"
        let p = WorldCoords3D.place(.house)
        let posts = GeometryKit3D.gateArchPosts()
        posts.position = SCNVector3(p.x + 2.0, 0, p.z + 5.0)
        group.addChildNode(posts)
        root.addChildNode(group)
    }

    private static func addWreath(on root: SCNNode) {
        if root.childNode(withName: "htArchWreath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchWreath"
        let p = WorldCoords3D.place(.house)
        let w = GeometryKit3D.gateSeasonWreath()
        w.position = SCNVector3(p.x + 2.0, 1.8, p.z + 5.1)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htArchPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchPath"
        let p = WorldCoords3D.place(.house)
        let path = GeometryKit3D.gateApproachPath()
        path.position = SCNVector3(p.x + 2.0, 0.02, p.z + 4.2)
        group.addChildNode(path)
        root.addChildNode(group)
    }

    private static func addPlanters(on root: SCNNode) {
        if root.childNode(withName: "htArchPots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchPots"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let pot = GeometryKit3D.trellisBasePlanter(index: i)
            pot.position = SCNVector3(p.x + 1.0 + Float(i) * 2.0, 0, p.z + 4.7)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addBell(on root: SCNNode) {
        if root.childNode(withName: "htArchBell", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArchBell"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.gatePullBell()
        b.position = SCNVector3(p.x + 2.6, 1.5, p.z + 5.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func polishGateArchMaterials(on root: SCNNode) {
        let names = [
            "htGateArch", "htArchGate", "htGateHinges", "htGateLatch",
            "htArchClimb", "htArchLanterns", "htArchThresh", "htArchPosts",
            "htArchWreath", "htArchPath", "htArchPots", "htArchBell",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.9)
                    mat.metalness.contents = NSNumber(value: 0.04)
                }
            }
        }
    }
}
