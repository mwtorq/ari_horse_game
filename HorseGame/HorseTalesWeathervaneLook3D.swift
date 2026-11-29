import SceneKit
import UIKit

/// Soft HT weathervane accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWeathervaneLook3D {

    static func applyAll(on root: SCNNode) {
        addPole(on: root)
        addArrow(on: root)
        addHorse(on: root)
        addCardinals(on: root)
        addHub(on: root)
        addMount(on: root)
        addGuys(on: root)
        addShadow(on: root)
        addLadder(on: root)
        addBirdRest(on: root)
        addMoss(on: root)
        addFinial(on: root)
        polishWeathervaneMaterials(on: root)
    }

    private static func addPole(on root: SCNNode) {
        if root.childNode(withName: "htWeathervanePole", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervanePole"
        let p = WorldCoords3D.place(.barn)
        let pole = GeometryKit3D.weathervanePole()
        pole.position = SCNVector3(p.x + 3.5, 0, p.z - 2.0)
        group.addChildNode(pole)
        root.addChildNode(group)
    }

    private static func addArrow(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneArrow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneArrow"
        let p = WorldCoords3D.place(.barn)
        let a = GeometryKit3D.weathervaneArrow()
        a.position = SCNVector3(p.x + 3.5, 3.3, p.z - 2.0)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addHorse(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneHorse", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneHorse"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.weathervaneHorseOrnament()
        h.position = SCNVector3(p.x + 3.5, 3.55, p.z - 2.0)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addCardinals(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneCardinals", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneCardinals"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let c = GeometryKit3D.weathervaneN(index: i)
            let ang = Float(i) * (.pi / 2)
            c.position = SCNVector3(p.x + 3.5 + cos(ang) * 0.35, 3.1, p.z - 2.0 + sin(ang) * 0.35)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addHub(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneHub", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneHub"
        let p = WorldCoords3D.place(.barn)
        let h = GeometryKit3D.weathervaneSpinHub()
        h.position = SCNVector3(p.x + 3.5, 3.25, p.z - 2.0)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addMount(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneMount", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneMount"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.weathervaneRoofMount()
        m.position = SCNVector3(p.x + 3.5, 0.05, p.z - 2.0)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addGuys(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneGuys", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneGuys"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let g = GeometryKit3D.weathervaneGuyWire(index: i)
            let ang = Float(i) * 2.1
            g.position = SCNVector3(p.x + 3.5 + cos(ang) * 0.4, 0.2, p.z - 2.0 + sin(ang) * 0.4)
            g.eulerAngles.z = 0.35
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneShadow"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.weathervaneShadowRing()
        s.position = SCNVector3(p.x + 3.5, 0.01, p.z - 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addLadder(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneLadder"
        let p = WorldCoords3D.place(.barn)
        let l = GeometryKit3D.weathervaneLadderClip()
        l.position = SCNVector3(p.x + 3.7, 0.5, p.z - 1.85)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addBirdRest(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneBirdRest", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneBirdRest"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.weathervaneBirdRest()
        b.position = SCNVector3(p.x + 3.65, 2.8, p.z - 2.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneMoss", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneMoss"
        let p = WorldCoords3D.place(.barn)
        let m = GeometryKit3D.weathervaneMossBase()
        m.position = SCNVector3(p.x + 3.5, 0.02, p.z - 2.15)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addFinial(on root: SCNNode) {
        if root.childNode(withName: "htWeathervaneFinial", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeathervaneFinial"
        let p = WorldCoords3D.place(.barn)
        let f = GeometryKit3D.weathervaneFinial()
        f.position = SCNVector3(p.x + 3.5, 3.7, p.z - 2.0)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func polishWeathervaneMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htWeathervanePole",
            "htWeathervaneArrow",
            "htWeathervaneHorse",
            "htWeathervaneCardinals",
            "htWeathervaneHub",
            "htWeathervaneMount",
            "htWeathervaneGuys",
            "htWeathervaneShadow",
            "htWeathervaneLadder",
            "htWeathervaneBirdRest",
            "htWeathervaneMoss",
            "htWeathervaneFinial",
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
