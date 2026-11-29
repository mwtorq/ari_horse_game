import SceneKit
import UIKit

/// Soft HT flagpole accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFlagPoleLook3D {

    static func applyAll(on root: SCNNode) {
        addShaft(on: root)
        addFlag(on: root)
        addBall(on: root)
        addBase(on: root)
        addRope(on: root)
        addCleat(on: root)
        addPennants(on: root)
        addShadow(on: root)
        addRings(on: root)
        addBeds(on: root)
        addBench(on: root)
        addPath(on: root)
        polishFlagPoleMaterials(on: root)
    }

    private static func addShaft(on root: SCNNode) {
        if root.childNode(withName: "htFlagPoleShaft", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagPoleShaft"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.flagPoleShaft()
        s.position = SCNVector3(p.x + 1.5, 0, p.z - 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addFlag(on root: SCNNode) {
        if root.childNode(withName: "htFlagCloth", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagCloth"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.flagCloth(index: 0)
        f.position = SCNVector3(p.x + 2.1, 4.4, p.z - 3.0)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addBall(on root: SCNNode) {
        if root.childNode(withName: "htFlagBall", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagBall"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.flagPoleBall()
        b.position = SCNVector3(p.x + 1.5, 5.05, p.z - 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htFlagBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.flagPoleBase()
        b.position = SCNVector3(p.x + 1.5, 0, p.z - 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addRope(on root: SCNNode) {
        if root.childNode(withName: "htFlagRope", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagRope"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.flagRope()
        r.position = SCNVector3(p.x + 1.58, 0.2, p.z - 3.0)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addCleat(on root: SCNNode) {
        if root.childNode(withName: "htFlagCleat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagCleat"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.flagCleat()
        c.position = SCNVector3(p.x + 1.65, 1.2, p.z - 3.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPennants(on root: SCNNode) {
        if root.childNode(withName: "htFlagPennants", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagPennants"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let pn = GeometryKit3D.flagPennant(index: i)
            pn.position = SCNVector3(p.x + 1.5, 3.2 - Float(i) * 0.35, p.z - 2.7)
            group.addChildNode(pn)
        }
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htFlagShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagShadow"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.flagShadowDisc()
        s.position = SCNVector3(p.x + 1.5, 0.01, p.z - 3.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addRings(on root: SCNNode) {
        if root.childNode(withName: "htFlagRings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagRings"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let r = GeometryKit3D.flagRingHardware()
            r.position = SCNVector3(p.x + 1.55, 4.2 - Float(i) * 0.25, p.z - 3.0)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addBeds(on root: SCNNode) {
        if root.childNode(withName: "htFlagBeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagBeds"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let bed = GeometryKit3D.flagFlowerBed(index: i)
            let ang = Float(i) * (.pi / 2)
            bed.position = SCNVector3(p.x + 1.5 + cos(ang) * 0.7, 0, p.z - 3.0 + sin(ang) * 0.7)
            group.addChildNode(bed)
        }
        root.addChildNode(group)
    }

    private static func addBench(on root: SCNNode) {
        if root.childNode(withName: "htFlagBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagBench"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.flagBench()
        b.position = SCNVector3(p.x + 2.8, 0, p.z - 3.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htFlagPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFlagPath"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let s = GeometryKit3D.flagPathStone(index: i)
            s.position = SCNVector3(p.x + 1.5, 0, p.z - 2.2 + Float(i) * 0.45)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func polishFlagPoleMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htFlagPoleShaft",
            "htFlagCloth",
            "htFlagBall",
            "htFlagBase",
            "htFlagRope",
            "htFlagCleat",
            "htFlagPennants",
            "htFlagShadow",
            "htFlagRings",
            "htFlagBeds",
            "htFlagBench",
            "htFlagPath",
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
