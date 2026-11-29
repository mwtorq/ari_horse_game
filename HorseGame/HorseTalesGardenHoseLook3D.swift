import SceneKit
import UIKit

/// Soft HT garden hose accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGardenHoseLook3D {

    static func applyAll(on root: SCNNode) {
        addCoil(on: root)
        addReel(on: root)
        addNozzle(on: root)
        addSpigot(on: root)
        addSpray(on: root)
        addPuddle(on: root)
        addHook(on: root)
        addGloves(on: root)
        addBucket(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishGardenHoseMaterials(on: root)
    }

    private static func addCoil(on root: SCNNode) {
        if root.childNode(withName: "htHoseCoil", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseCoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.gardenHoseCoil()
        c.position = SCNVector3(p.x + 1.2, 0.08, p.z + 1.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addReel(on root: SCNNode) {
        if root.childNode(withName: "htHoseReel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseReel"
        let p = WorldCoords3D.place(.gardenPlots)
        let r = GeometryKit3D.gardenHoseReel()
        r.position = SCNVector3(p.x + 1.8, 0, p.z + 1.0)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addNozzle(on root: SCNNode) {
        if root.childNode(withName: "htHoseNozzle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseNozzle"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.gardenHoseNozzle()
        n.position = SCNVector3(p.x + 0.7, 0.12, p.z + 1.2)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addSpigot(on root: SCNNode) {
        if root.childNode(withName: "htHoseSpigot", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseSpigot"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.gardenHoseSpigot()
        s.position = SCNVector3(p.x + 2.2, 0.4, p.z + 0.8)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSpray(on root: SCNNode) {
        if root.childNode(withName: "htHoseSpray", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseSpray"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let drops = GeometryKit3D.gardenHoseSpray(index: i)
            drops.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.3 + Float(i) * 0.05, p.z + 1.4)
            group.addChildNode(drops)
        }
        root.addChildNode(group)
    }

    private static func addPuddle(on root: SCNNode) {
        if root.childNode(withName: "htHosePuddle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHosePuddle"
        let p = WorldCoords3D.place(.gardenPlots)
        let puddle = GeometryKit3D.gardenHosePuddle()
        puddle.position = SCNVector3(p.x + 0.9, 0.01, p.z + 1.5)
        group.addChildNode(puddle)
        root.addChildNode(group)
    }

    private static func addHook(on root: SCNNode) {
        if root.childNode(withName: "htHoseHook", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseHook"
        let p = WorldCoords3D.place(.gardenPlots)
        let h = GeometryKit3D.gardenHoseHook()
        h.position = SCNVector3(p.x + 2.2, 0.7, p.z + 0.8)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addGloves(on root: SCNNode) {
        if root.childNode(withName: "htHoseGloves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseGloves"
        let p = WorldCoords3D.place(.gardenPlots)
        let g = GeometryKit3D.gardenHoseGloves()
        g.position = SCNVector3(p.x + 1.5, 0.05, p.z + 1.4)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htHoseBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseBucket"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.gardenHoseBucket()
        b.position = SCNVector3(p.x + 0.4, 0, p.z + 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htHosePath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHosePath"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.gardenHosePath(index: i)
            s.position = SCNVector3(p.x + 0.8 + Float(i) * 0.45, 0, p.z + 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htHoseBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.gardenHoseBase()
        b.position = SCNVector3(p.x + 1.2, 0, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htHoseShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoseShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.gardenHoseShadow()
        s.position = SCNVector3(p.x + 1.2, 0.01, p.z + 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishGardenHoseMaterials(on root: SCNNode) {
        let prefixes = ["htHose"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.85 }
                mat.metalness.contents = 0.05
            }
        }
    }
}
