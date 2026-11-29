import SceneKit
import UIKit

/// Soft HT farmstand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFarmStandLook3D {

    static func applyAll(on root: SCNNode) {
        addShell(on: root)
        addAwning(on: root)
        addCrates(on: root)
        addScale(on: root)
        addChalk(on: root)
        addTin(on: root)
        addJars(on: root)
        addStool(on: root)
        addBaskets(on: root)
        addLantern(on: root)
        addPath(on: root)
        addShadow(on: root)
        polishFarmStandMaterials(on: root)
    }

    private static func addShell(on root: SCNNode) {
        if root.childNode(withName: "htFarmStandShell", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmStandShell"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.farmStandShell()
        s.position = SCNVector3(p.x - 3.0, 0, p.z + 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addAwning(on root: SCNNode) {
        if root.childNode(withName: "htFarmAwning", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmAwning"
        let p = WorldCoords3D.place(.townPlaza)
        let a = GeometryKit3D.farmStandAwning()
        a.position = SCNVector3(p.x - 3.0, 1.6, p.z + 2.5)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addCrates(on root: SCNNode) {
        if root.childNode(withName: "htFarmCrates", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmCrates"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let c = GeometryKit3D.farmProduceCrate(index: i)
            c.position = SCNVector3(p.x - 3.7 + Float(i) * 0.5, 0.9, p.z + 2.2)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addScale(on root: SCNNode) {
        if root.childNode(withName: "htFarmScale", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmScale"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.farmStandScale()
        s.position = SCNVector3(p.x - 2.2, 0.9, p.z + 2.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addChalk(on root: SCNNode) {
        if root.childNode(withName: "htFarmChalk", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmChalk"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.farmPriceChalk()
        c.position = SCNVector3(p.x - 3.0, 1.3, p.z + 1.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTin(on root: SCNNode) {
        if root.childNode(withName: "htFarmTin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmTin"
        let p = WorldCoords3D.place(.townPlaza)
        let t = GeometryKit3D.farmCashTin()
        t.position = SCNVector3(p.x - 2.5, 0.95, p.z + 2.15)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addJars(on root: SCNNode) {
        if root.childNode(withName: "htFarmJars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmJars"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let j = GeometryKit3D.farmFlowerJar(index: i)
            j.position = SCNVector3(p.x - 3.5 + Float(i) * 0.25, 0.9, p.z + 1.8)
            group.addChildNode(j)
        }
        root.addChildNode(group)
    }

    private static func addStool(on root: SCNNode) {
        if root.childNode(withName: "htFarmStool", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmStool"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.farmStool()
        s.position = SCNVector3(p.x - 3.8, 0, p.z + 2.8)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addBaskets(on root: SCNNode) {
        if root.childNode(withName: "htFarmBaskets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmBaskets"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.farmBasketStack()
        b.position = SCNVector3(p.x - 1.8, 0, p.z + 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htFarmLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmLantern"
        let p = WorldCoords3D.place(.townPlaza)
        let l = GeometryKit3D.farmLantern()
        l.position = SCNVector3(p.x - 2.0, 0.9, p.z + 1.7)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htFarmPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmPath"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let s = GeometryKit3D.farmPathStone(index: i)
            s.position = SCNVector3(p.x - 3.0, 0, p.z + 3.0 + Float(i) * 0.45)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htFarmShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarmShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.flagShadowDisc()
        s.position = SCNVector3(p.x - 3.0, 0.01, p.z + 2.0)
        s.scale = SCNVector3(2.5, 1, 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishFarmStandMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htFarmStandShell",
            "htFarmAwning",
            "htFarmCrates",
            "htFarmScale",
            "htFarmChalk",
            "htFarmTin",
            "htFarmJars",
            "htFarmStool",
            "htFarmBaskets",
            "htFarmLantern",
            "htFarmPath",
            "htFarmShadow",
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
