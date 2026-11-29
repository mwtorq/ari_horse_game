import SceneKit
import UIKit

/// Soft HT MarshmallowRoast accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMarshmallowRoastLook3D {

    static func applyAll(on root: SCNNode) {
        addMarshFire(on: root)
        addMarshLogs(on: root)
        addMarshSticks(on: root)
        addMarshMallows(on: root)
        addMarshRing(on: root)
        addMarshBag(on: root)
        addMarshChoc(on: root)
        addMarshCrackers(on: root)
        addMarshBench(on: root)
        addMarshLantern(on: root)
        addMarshBase(on: root)
        addMarshShadow(on: root)
        polishMarshmallowRoastMaterials(on: root)
    }

    private static func addMarshFire(on root: SCNNode) {
        if root.childNode(withName: "htMarshFire", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshFire"
        let p = WorldCoords3D.place(.forest)
        let f = GeometryKit3D.marshmallowRoastFire()
        f.position = SCNVector3(p.x - 1.5, 0.35, p.z + 2.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addMarshLogs(on root: SCNNode) {
        if root.childNode(withName: "htMarshLogs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshLogs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let log = GeometryKit3D.marshmallowRoastLog(index: i)
            log.position = SCNVector3(p.x - 1.5, 0.1, p.z + 2.5)
            log.eulerAngles.y = Float(i) * 0.8
            group.addChildNode(log)
        }
        root.addChildNode(group)
    }

    private static func addMarshSticks(on root: SCNNode) {
        if root.childNode(withName: "htMarshSticks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshSticks"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.marshmallowRoastStick(index: i)
            let a = Float(i) * 2.0 + 0.4
            s.position = SCNVector3(p.x - 1.5 + cos(a) * 0.7, 0.5, p.z + 2.5 + sin(a) * 0.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addMarshMallows(on root: SCNNode) {
        if root.childNode(withName: "htMarshMallows", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshMallows"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let m = GeometryKit3D.marshmallowRoastMallow(index: i)
            let a = Float(i) * 2.0 + 0.4
            m.position = SCNVector3(p.x - 1.5 + cos(a) * 0.35, 0.75, p.z + 2.5 + sin(a) * 0.35)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addMarshRing(on root: SCNNode) {
        if root.childNode(withName: "htMarshRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshRing"
        let p = WorldCoords3D.place(.forest)
        let r = GeometryKit3D.marshmallowRoastRing()
        r.position = SCNVector3(p.x - 1.5, 0, p.z + 2.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addMarshBag(on root: SCNNode) {
        if root.childNode(withName: "htMarshBag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshBag"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.marshmallowRoastBag()
        b.position = SCNVector3(p.x - 0.8, 0.08, p.z + 2.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMarshChoc(on root: SCNNode) {
        if root.childNode(withName: "htMarshChoc", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshChoc"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.marshmallowRoastChocolate()
        c.position = SCNVector3(p.x - 0.8, 0.16, p.z + 2.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addMarshCrackers(on root: SCNNode) {
        if root.childNode(withName: "htMarshCrackers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshCrackers"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let c = GeometryKit3D.marshmallowRoastCracker(index: i)
            c.position = SCNVector3(p.x - 0.9 + Float(i) * 0.1, 0.18, p.z + 2.45)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addMarshBench(on root: SCNNode) {
        if root.childNode(withName: "htMarshBench", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshBench"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.marshmallowRoastBench()
        b.position = SCNVector3(p.x - 1.5, 0, p.z + 3.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMarshLantern(on root: SCNNode) {
        if root.childNode(withName: "htMarshLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshLantern"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.marshmallowRoastLantern()
        l.position = SCNVector3(p.x - 2.2, 0.5, p.z + 2.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addMarshBase(on root: SCNNode) {
        if root.childNode(withName: "htMarshBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.marshmallowRoastBase()
        b.position = SCNVector3(p.x - 1.5, 0.01, p.z + 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMarshShadow(on root: SCNNode) {
        if root.childNode(withName: "htMarshShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMarshShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.marshmallowRoastShadow()
        sh.position = SCNVector3(p.x - 1.5, 0.005, p.z + 2.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishMarshmallowRoastMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
