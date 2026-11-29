import SceneKit
import UIKit

/// Soft HT SkilletRack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSkilletRackLook3D {

    static func applyAll(on root: SCNNode) {
        addSkilletBody(on: root)
        addSkilletHandle(on: root)
        addSkilletHooks(on: root)
        addSkilletRail(on: root)
        addSkilletExtras(on: root)
        addSkilletLadle(on: root)
        addSkilletSpatula(on: root)
        addSkilletPegs(on: root)
        addSkilletBoard(on: root)
        addSkilletCloth(on: root)
        addSkilletBase(on: root)
        addSkilletShadow(on: root)
        polishSkilletRackMaterials(on: root)
    }

    private static func addSkilletBody(on root: SCNNode) {
        if root.childNode(withName: "htSkilletBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.skilletRackBody()
        b.position = SCNVector3(p.x - 1.2, 0.55, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSkilletHandle(on root: SCNNode) {
        if root.childNode(withName: "htSkilletHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletHandle"
        let p = WorldCoords3D.place(.house)
        let h = GeometryKit3D.skilletRackHandle()
        h.position = SCNVector3(p.x - 0.95, 0.55, p.z - 0.3)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addSkilletHooks(on root: SCNNode) {
        if root.childNode(withName: "htSkilletHooks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletHooks"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let h = GeometryKit3D.skilletRackHook(index: i)
            h.position = SCNVector3(p.x - 1.4 + Float(i) * 0.2, 0.7, p.z - 0.3)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addSkilletRail(on root: SCNNode) {
        if root.childNode(withName: "htSkilletRail", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletRail"
        let p = WorldCoords3D.place(.house)
        let r = GeometryKit3D.skilletRackRail()
        r.position = SCNVector3(p.x - 1.2, 0.7, p.z - 0.3)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addSkilletExtras(on root: SCNNode) {
        if root.childNode(withName: "htSkilletExtras", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletExtras"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let e = GeometryKit3D.skilletRackExtra(index: i)
            e.position = SCNVector3(p.x - 1.45 + Float(i) * 0.35, 0.5, p.z - 0.2)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addSkilletLadle(on root: SCNNode) {
        if root.childNode(withName: "htSkilletLadle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletLadle"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.skilletRackLadle()
        l.position = SCNVector3(p.x - 1.0, 0.45, p.z - 0.2)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addSkilletSpatula(on root: SCNNode) {
        if root.childNode(withName: "htSkilletSpatula", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletSpatula"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.skilletRackSpatula()
        s.position = SCNVector3(p.x - 1.35, 0.4, p.z - 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSkilletPegs(on root: SCNNode) {
        if root.childNode(withName: "htSkilletPegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletPegs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let peg = GeometryKit3D.skilletRackPeg(index: i)
            peg.position = SCNVector3(p.x - 1.4 + Float(i) * 0.2, 0.7, p.z - 0.25)
            group.addChildNode(peg)
        }
        root.addChildNode(group)
    }

    private static func addSkilletBoard(on root: SCNNode) {
        if root.childNode(withName: "htSkilletBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletBoard"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.skilletRackBoard()
        b.position = SCNVector3(p.x - 1.2, 0.75, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSkilletCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkilletCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.skilletRackCloth()
        c.position = SCNVector3(p.x - 1.2, 0.08, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addSkilletBase(on root: SCNNode) {
        if root.childNode(withName: "htSkilletBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.skilletRackBase()
        b.position = SCNVector3(p.x - 1.2, 0.01, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSkilletShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkilletShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkilletShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.skilletRackShadow()
        sh.position = SCNVector3(p.x - 1.2, 0.005, p.z - 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishSkilletRackMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
