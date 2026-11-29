import SceneKit
import UIKit

/// Soft HT MixingBowl accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMixingBowlLook3D {

    static func applyAll(on root: SCNNode) {
        addMixBody(on: root)
        addMixSpatula(on: root)
        addMixContents(on: root)
        addMixMeasure(on: root)
        addMixSifter(on: root)
        addMixTray(on: root)
        addMixCloth(on: root)
        addMixSpices(on: root)
        addMixLadle(on: root)
        addMixCrumbs(on: root)
        addMixBase(on: root)
        addMixShadow(on: root)
        polishMixingBowlMaterials(on: root)
    }

    private static func addMixBody(on root: SCNNode) {
        if root.childNode(withName: "htMixBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.mixingBowlBody()
        b.position = SCNVector3(p.x - 1.3, 0.16, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMixSpatula(on root: SCNNode) {
        if root.childNode(withName: "htMixSpatula", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixSpatula"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.mixingBowlSpatula()
        s.position = SCNVector3(p.x - 1.2, 0.25, p.z - 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addMixContents(on root: SCNNode) {
        if root.childNode(withName: "htMixContents", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixContents"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.mixingBowlMix()
        m.position = SCNVector3(p.x - 1.3, 0.12, p.z - 0.4)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addMixMeasure(on root: SCNNode) {
        if root.childNode(withName: "htMixMeasure", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixMeasure"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.mixingBowlMeasure()
        m.position = SCNVector3(p.x - 1.05, 0.1, p.z - 0.3)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addMixSifter(on root: SCNNode) {
        if root.childNode(withName: "htMixSifter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixSifter"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.mixingBowlSifter()
        s.position = SCNVector3(p.x - 1.55, 0.12, p.z - 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addMixTray(on root: SCNNode) {
        if root.childNode(withName: "htMixTray", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixTray"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.mixingBowlTray()
        t.position = SCNVector3(p.x - 1.3, 0.04, p.z - 0.4)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addMixCloth(on root: SCNNode) {
        if root.childNode(withName: "htMixCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.mixingBowlCloth()
        c.position = SCNVector3(p.x - 1.3, 0.07, p.z - 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addMixSpices(on root: SCNNode) {
        if root.childNode(withName: "htMixSpices", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixSpices"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.mixingBowlSpice(index: i)
            s.position = SCNVector3(p.x - 1.55 + Float(i) * 0.12, 0.1, p.z - 0.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addMixLadle(on root: SCNNode) {
        if root.childNode(withName: "htMixLadle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixLadle"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.mixingBowlLadle()
        l.position = SCNVector3(p.x - 1.1, 0.18, p.z - 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addMixCrumbs(on root: SCNNode) {
        if root.childNode(withName: "htMixCrumbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixCrumbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let c = GeometryKit3D.mixingBowlCrumb(index: i)
            c.position = SCNVector3(p.x - 1.4 + Float(i) * 0.06, 0.08, p.z - 0.25)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addMixBase(on root: SCNNode) {
        if root.childNode(withName: "htMixBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.mixingBowlBase()
        b.position = SCNVector3(p.x - 1.3, 0.01, p.z - 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addMixShadow(on root: SCNNode) {
        if root.childNode(withName: "htMixShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMixShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.mixingBowlShadow()
        sh.position = SCNVector3(p.x - 1.3, 0.005, p.z - 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishMixingBowlMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
