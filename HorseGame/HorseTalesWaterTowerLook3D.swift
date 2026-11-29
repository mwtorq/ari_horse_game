import SceneKit
import UIKit

/// Soft HT watertower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWaterTowerLook3D {

    static func applyAll(on root: SCNNode) {
        addLegs(on: root)
        addTank(on: root)
        addBraces(on: root)
        addLadder(on: root)
        addPipe(on: root)
        addValve(on: root)
        addPlatform(on: root)
        addPuddle(on: root)
        addBands(on: root)
        addSign(on: root)
        addNest(on: root)
        addShadow(on: root)
        polishWaterTowerMaterials(on: root)
    }

    private static func addLegs(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerLegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerLegs"
        let p = WorldCoords3D.place(.well)
        let legs = GeometryKit3D.waterTowerLegs()
        legs.position = SCNVector3(p.x - 4.0, 0, p.z + 3.5)
        group.addChildNode(legs)
        root.addChildNode(group)
    }

    private static func addTank(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerTank", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerTank"
        let p = WorldCoords3D.place(.well)
        let t = GeometryKit3D.waterTowerTank()
        t.position = SCNVector3(p.x - 4.0, 4.0, p.z + 3.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addBraces(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerBraces", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerBraces"
        let p = WorldCoords3D.place(.well)
        for i in 0..<4 {
            let b = GeometryKit3D.waterTowerCrossBrace(index: i)
            b.position = SCNVector3(p.x - 4.0, Float(i) * 0.8 + 0.8, p.z + 3.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addLadder(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerLadder"
        let p = WorldCoords3D.place(.well)
        let l = GeometryKit3D.waterTowerLadder()
        l.position = SCNVector3(p.x - 4.0, 0, p.z + 3.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addPipe(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerPipe", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerPipe"
        let p = WorldCoords3D.place(.well)
        let pipe = GeometryKit3D.waterTowerPipe()
        pipe.position = SCNVector3(p.x - 3.4, 0, p.z + 3.5)
        group.addChildNode(pipe)
        root.addChildNode(group)
    }

    private static func addValve(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerValve", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerValve"
        let p = WorldCoords3D.place(.well)
        let v = GeometryKit3D.waterTowerValve()
        v.position = SCNVector3(p.x - 3.2, 0.4, p.z + 3.5)
        group.addChildNode(v)
        root.addChildNode(group)
    }

    private static func addPlatform(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerPlatform", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerPlatform"
        let p = WorldCoords3D.place(.well)
        let pl = GeometryKit3D.waterTowerPlatform()
        pl.position = SCNVector3(p.x - 4.0, 3.95, p.z + 3.5)
        group.addChildNode(pl)
        root.addChildNode(group)
    }

    private static func addPuddle(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerPuddle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerPuddle"
        let p = WorldCoords3D.place(.well)
        let puddle = GeometryKit3D.waterTowerDripPuddle()
        puddle.position = SCNVector3(p.x - 3.3, 0.01, p.z + 3.5)
        group.addChildNode(puddle)
        root.addChildNode(group)
    }

    private static func addBands(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerBands", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerBands"
        let p = WorldCoords3D.place(.well)
        for i in 0..<2 {
            let b = GeometryKit3D.waterTowerBand(index: i)
            b.position = SCNVector3(p.x - 4.0, 4.3 + Float(i) * 0.5, p.z + 3.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addSign(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerSign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerSign"
        let p = WorldCoords3D.place(.well)
        let s = GeometryKit3D.waterTowerSign()
        s.position = SCNVector3(p.x - 4.0, 2.2, p.z + 4.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addNest(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerNest", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerNest"
        let p = WorldCoords3D.place(.well)
        let n = GeometryKit3D.waterTowerBirdNest()
        n.position = SCNVector3(p.x - 3.4, 3.7, p.z + 4.2)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWaterTowerShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterTowerShadow"
        let p = WorldCoords3D.place(.well)
        let s = GeometryKit3D.weathervaneShadowRing()
        s.position = SCNVector3(p.x - 4.0, 0.01, p.z + 3.5)
        s.scale = SCNVector3(2.5, 1, 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishWaterTowerMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htWaterTowerLegs",
            "htWaterTowerTank",
            "htWaterTowerBraces",
            "htWaterTowerLadder",
            "htWaterTowerPipe",
            "htWaterTowerValve",
            "htWaterTowerPlatform",
            "htWaterTowerPuddle",
            "htWaterTowerBands",
            "htWaterTowerSign",
            "htWaterTowerNest",
            "htWaterTowerShadow",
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
