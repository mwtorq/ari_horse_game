import SceneKit
import UIKit

/// Soft HT rainbarrel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRainBarrelLook3D {

    static func applyAll(on root: SCNNode) {
        addBarrel(on: root)
        addDownspout(on: root)
        addSpigot(on: root)
        addOverflow(on: root)
        addScreen(on: root)
        addWatering(on: root)
        addDiverter(on: root)
        addStand(on: root)
        addSecond(on: root)
        addHose(on: root)
        addGauge(on: root)
        addMosquito(on: root)
        polishRainBarrelMaterials(on: root)


    }
    private static func addBarrel(on root: SCNNode) {
        if root.childNode(withName: "htRainBarrel", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRainBarrel"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.rainBarrel()
        b.position = SCNVector3(p.x + 3.5, 0, p.z + 7.5)
        group.addChildNode(b)
        root.addChildNode(group)


    }
    private static func addDownspout(on root: SCNNode) {
        if root.childNode(withName: "htDownspout", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDownspout"
        let p = WorldCoords3D.place(.barn)
        let d = GeometryKit3D.rainDownspout()
        d.position = SCNVector3(p.x + 3.5, 1.5, p.z + 7.0)
        group.addChildNode(d)
        root.addChildNode(group)


    }
    private static func addSpigot(on root: SCNNode) {
        if root.childNode(withName: "htBarrelSpigot", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelSpigot"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.rainBarrelSpigot()
        s.position = SCNVector3(p.x + 3.9, 0.4, p.z + 7.5)
        group.addChildNode(s)
        root.addChildNode(group)


    }
    private static func addOverflow(on root: SCNNode) {
        if root.childNode(withName: "htOverflow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOverflow"
        let p = WorldCoords3D.place(.barn)
        let o = GeometryKit3D.rainOverflowPipe()
        o.position = SCNVector3(p.x + 3.5, 1.1, p.z + 7.9)
        group.addChildNode(o)
        root.addChildNode(group)


    }
    private static func addScreen(on root: SCNNode) {
        if root.childNode(withName: "htBarrelScreen", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelScreen"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.rainBarrelScreen()
        s.position = SCNVector3(p.x + 3.5, 1.15, p.z + 7.5)
        group.addChildNode(s)
        root.addChildNode(group)


    }
    private static func addWatering(on root: SCNNode) {
        if root.childNode(withName: "htBarrelCan", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelCan"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.flowerWateringCan(index: 1)
        c.position = SCNVector3(p.x + 4.3, 0, p.z + 7.3)
        group.addChildNode(c)
        root.addChildNode(group)


    }
    private static func addDiverter(on root: SCNNode) {
        if root.childNode(withName: "htDiverter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDiverter"
        let p = WorldCoords3D.place(.barn)
        let d = GeometryKit3D.rainDiverter()
        d.position = SCNVector3(p.x + 3.5, 2.0, p.z + 7.0)
        group.addChildNode(d)
        root.addChildNode(group)


    }
    private static func addStand(on root: SCNNode) {
        if root.childNode(withName: "htBarrelStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelStand"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.rainBarrelStand()
        s.position = SCNVector3(p.x + 3.5, 0, p.z + 7.5)
        group.addChildNode(s)
        root.addChildNode(group)


    }
    private static func addSecond(on root: SCNNode) {
        if root.childNode(withName: "htRainBarrel2", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRainBarrel2"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.rainBarrel()
        b.position = SCNVector3(p.x + 4.8, 0, p.z + 7.5)
        group.addChildNode(b)
        root.addChildNode(group)


    }
    private static func addHose(on root: SCNNode) {
        if root.childNode(withName: "htBarrelHose", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarrelHose"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.rainBarrelHose()
        h.position = SCNVector3(p.x + 4.0, 0.3, p.z + 8.0)
        group.addChildNode(h)
        root.addChildNode(group)


    }
    private static func addGauge(on root: SCNNode) {
        if root.childNode(withName: "htWaterGauge", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWaterGauge"
        let p = WorldCoords3D.place(.barn)
        let g = GeometryKit3D.rainWaterGauge()
        g.position = SCNVector3(p.x + 3.2, 0.6, p.z + 7.5)
        group.addChildNode(g)
        root.addChildNode(group)


    }
    private static func addMosquito(on root: SCNNode) {
        if root.childNode(withName: "htMosquitoDunk", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMosquitoDunk"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.rainMosquitoDunk()
        m.position = SCNVector3(p.x + 3.5, 1.05, p.z + 7.5)
        group.addChildNode(m)
        root.addChildNode(group)


    }
    private static func polishRainBarrelMaterials(on root: SCNNode) {
        let names = [
            "htRainBarrel", "htDownspout", "htBarrelSpigot", "htOverflow",
            "htBarrelScreen", "htBarrelCan", "htDiverter", "htBarrelStand",
            "htRainBarrel2", "htBarrelHose", "htWaterGauge", "htMosquitoDunk",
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
