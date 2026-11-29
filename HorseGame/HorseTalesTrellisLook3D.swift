import SceneKit
import UIKit

/// Soft HT trellis accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTrellisLook3D {

    static func applyAll(on root: SCNNode) {
        addFrame(on: root)
        addVines(on: root)
        addRoses(on: root)
        addArch(on: root)
        addPlanters(on: root)
        addStake(on: root)
        addTwine(on: root)
        addLadder(on: root)
        addBench(on: root)
        addBird(on: root)
        addMulch(on: root)
        addClippers(on: root)
        polishTrellisMaterials(on: root)
    }

    private static func addFrame(on root: SCNNode) {
        if root.childNode(withName: "htTrellis", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellis"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.gardenTrellis()
        t.position = SCNVector3(p.x + 0.5, 0, p.z - 5.0)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addVines(on root: SCNNode) {
        if root.childNode(withName: "htTrellisVines", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisVines"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let v = GeometryKit3D.trellisVine(index: i)
            v.position = SCNVector3(p.x + 0.2 + Float(i) * 0.35, 0.5, p.z - 5.0)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addRoses(on root: SCNNode) {
        if root.childNode(withName: "htTrellisRoses", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisRoses"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let r = GeometryKit3D.trellisRoseBloom(index: i)
            r.position = SCNVector3(p.x + 0.4 + Float(i) * 0.4, 1.2 + Float(i % 2) * 0.3, p.z - 4.9)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addArch(on root: SCNNode) {
        if root.childNode(withName: "htTrellisArch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisArch"
        let p = WorldCoords3D.place(.frankGarden)
        let a = GeometryKit3D.trellisArchTop()
        a.position = SCNVector3(p.x + 0.5, 2.2, p.z - 5.0)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addPlanters(on root: SCNNode) {
        if root.childNode(withName: "htTrellisPots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisPots"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let pot = GeometryKit3D.trellisBasePlanter(index: i)
            pot.position = SCNVector3(p.x - 0.3 + Float(i) * 1.6, 0, p.z - 5.0)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addStake(on root: SCNNode) {
        if root.childNode(withName: "htTrellisStake", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisStake"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.trellisSupportStake()
        s.position = SCNVector3(p.x + 1.2, 0, p.z - 4.7)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addTwine(on root: SCNNode) {
        if root.childNode(withName: "htTrellisTwine", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisTwine"
        let p = WorldCoords3D.place(.frankGarden)
        let tw = GeometryKit3D.trellisTwineCoil()
        tw.position = SCNVector3(p.x + 1.4, 0, p.z - 5.2)
        group.addChildNode(tw)
        root.addChildNode(group)
    }

    private static func addLadder(on root: SCNNode) {
        if root.childNode(withName: "htTrellisLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisLadder"
        let p = WorldCoords3D.place(.frankGarden)
        let l = GeometryKit3D.extensionLadder()
        l.position = SCNVector3(p.x - 0.5, 0, p.z - 4.5)
        l.eulerAngles.x = -0.1
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addBench(on root: SCNNode) {
        if root.childNode(withName: "htTrellisBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisBench"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.sundialGardenBench()
        b.position = SCNVector3(p.x + 0.5, 0, p.z - 4.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBird(on root: SCNNode) {
        if root.childNode(withName: "htTrellisBird", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisBird"
        let p = WorldCoords3D.place(.frankGarden)
        let bird = GeometryKit3D.sundialAccentBird()
        bird.position = SCNVector3(p.x + 0.8, 2.0, p.z - 5.0)
        group.addChildNode(bird)
        root.addChildNode(group)
    }

    private static func addMulch(on root: SCNNode) {
        if root.childNode(withName: "htTrellisMulch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisMulch"
        let p = WorldCoords3D.place(.frankGarden)
        let m = GeometryKit3D.trellisMulchBed()
        m.position = SCNVector3(p.x + 0.5, 0.02, p.z - 5.0)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addClippers(on root: SCNNode) {
        if root.childNode(withName: "htTrellisClip", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTrellisClip"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.flowerClippers()
        c.position = SCNVector3(p.x + 1.5, 0.5, p.z - 4.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func polishTrellisMaterials(on root: SCNNode) {
        let names = [
            "htTrellis", "htTrellisVines", "htTrellisRoses", "htTrellisArch",
            "htTrellisPots", "htTrellisStake", "htTrellisTwine", "htTrellisLadder",
            "htTrellisBench", "htTrellisBird", "htTrellisMulch", "htTrellisClip",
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
