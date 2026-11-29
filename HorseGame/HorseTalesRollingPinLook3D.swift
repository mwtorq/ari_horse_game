import SceneKit
import UIKit

/// Soft HT RollingPin accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRollingPinLook3D {

    static func applyAll(on root: SCNNode) {
        addPinBody(on: root)
        addPinHandles(on: root)
        addPinDough(on: root)
        addPinBoard(on: root)
        addPinFlour(on: root)
        addPinCutter(on: root)
        addPinCloth(on: root)
        addPinScraps(on: root)
        addPinBowl(on: root)
        addPinEgg(on: root)
        addPinBase(on: root)
        addPinShadow(on: root)
        polishRollingPinMaterials(on: root)
    }

    private static func addPinBody(on root: SCNNode) {
        if root.childNode(withName: "htPinBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.rollingPinBody()
        b.position = SCNVector3(p.x - 0.8, 0.18, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPinHandles(on root: SCNNode) {
        if root.childNode(withName: "htPinHandles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinHandles"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let h = GeometryKit3D.rollingPinHandle(index: i)
            h.position = SCNVector3(p.x - 0.8 + Float(i == 0 ? -0.28 : 0.28), 0.18, p.z + 1.0)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addPinDough(on root: SCNNode) {
        if root.childNode(withName: "htPinDough", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinDough"
        let p = WorldCoords3D.place(.house)
        let d = GeometryKit3D.rollingPinDough()
        d.position = SCNVector3(p.x - 0.8, 0.1, p.z + 1.0)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addPinBoard(on root: SCNNode) {
        if root.childNode(withName: "htPinBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinBoard"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.rollingPinBoard()
        b.position = SCNVector3(p.x - 0.8, 0.05, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPinFlour(on root: SCNNode) {
        if root.childNode(withName: "htPinFlour", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinFlour"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let f = GeometryKit3D.rollingPinFlour(index: i)
            f.position = SCNVector3(p.x - 1.0 + Float(i) * 0.12, 0.08, p.z + 0.85)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPinCutter(on root: SCNNode) {
        if root.childNode(withName: "htPinCutter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinCutter"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.rollingPinCutter()
        c.position = SCNVector3(p.x - 0.5, 0.1, p.z + 1.15)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPinCloth(on root: SCNNode) {
        if root.childNode(withName: "htPinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.rollingPinCloth()
        c.position = SCNVector3(p.x - 0.8, 0.08, p.z + 1.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPinScraps(on root: SCNNode) {
        if root.childNode(withName: "htPinScraps", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinScraps"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.rollingPinScrap(index: i)
            s.position = SCNVector3(p.x - 0.55 + Float(i) * 0.08, 0.09, p.z + 0.85)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPinBowl(on root: SCNNode) {
        if root.childNode(withName: "htPinBowl", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinBowl"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.rollingPinBowl()
        b.position = SCNVector3(p.x - 1.15, 0.12, p.z + 1.1)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPinEgg(on root: SCNNode) {
        if root.childNode(withName: "htPinEgg", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinEgg"
        let p = WorldCoords3D.place(.house)
        let e = GeometryKit3D.rollingPinEgg()
        e.position = SCNVector3(p.x - 1.15, 0.2, p.z + 1.1)
        group.addChildNode(e)
        root.addChildNode(group)
    }

    private static func addPinBase(on root: SCNNode) {
        if root.childNode(withName: "htPinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.rollingPinBase()
        b.position = SCNVector3(p.x - 0.8, 0.01, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPinShadow(on root: SCNNode) {
        if root.childNode(withName: "htPinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPinShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.rollingPinShadow()
        sh.position = SCNVector3(p.x - 0.8, 0.005, p.z + 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishRollingPinMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
