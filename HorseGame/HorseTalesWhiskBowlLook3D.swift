import SceneKit
import UIKit

/// Soft HT WhiskBowl accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWhiskBowlLook3D {

    static func applyAll(on root: SCNNode) {
        addWhiskBody(on: root)
        addWhiskTool(on: root)
        addWhiskBatter(on: root)
        addWhiskSpoon(on: root)
        addWhiskEggs(on: root)
        addWhiskCloth(on: root)
        addWhiskShelf(on: root)
        addWhiskDrips(on: root)
        addWhiskSugar(on: root)
        addWhiskVanilla(on: root)
        addWhiskBase(on: root)
        addWhiskShadow(on: root)
        polishWhiskBowlMaterials(on: root)
    }

    private static func addWhiskBody(on root: SCNNode) {
        if root.childNode(withName: "htWhiskBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.whiskBowlBody()
        b.position = SCNVector3(p.x + 0.5, 0.15, p.z - 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWhiskTool(on root: SCNNode) {
        if root.childNode(withName: "htWhiskTool", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskTool"
        let p = WorldCoords3D.place(.house)
        let w = GeometryKit3D.whiskBowlWhisk()
        w.position = SCNVector3(p.x + 0.55, 0.25, p.z - 0.55)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addWhiskBatter(on root: SCNNode) {
        if root.childNode(withName: "htWhiskBatter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskBatter"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.whiskBowlBatter()
        b.position = SCNVector3(p.x + 0.5, 0.12, p.z - 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWhiskSpoon(on root: SCNNode) {
        if root.childNode(withName: "htWhiskSpoon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskSpoon"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.whiskBowlSpoon()
        s.position = SCNVector3(p.x + 0.7, 0.2, p.z - 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addWhiskEggs(on root: SCNNode) {
        if root.childNode(withName: "htWhiskEggs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskEggs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let e = GeometryKit3D.whiskBowlEgg(index: i)
            e.position = SCNVector3(p.x + 0.3 + Float(i) * 0.08, 0.1, p.z - 0.45)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addWhiskCloth(on root: SCNNode) {
        if root.childNode(withName: "htWhiskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.whiskBowlCloth()
        c.position = SCNVector3(p.x + 0.5, 0.06, p.z - 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addWhiskShelf(on root: SCNNode) {
        if root.childNode(withName: "htWhiskShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskShelf"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.whiskBowlShelf()
        s.position = SCNVector3(p.x + 0.5, 0.04, p.z - 0.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addWhiskDrips(on root: SCNNode) {
        if root.childNode(withName: "htWhiskDrips", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskDrips"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let d = GeometryKit3D.whiskBowlDrip(index: i)
            d.position = SCNVector3(p.x + 0.65, 0.1 + Float(i) * 0.05, p.z - 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addWhiskSugar(on root: SCNNode) {
        if root.childNode(withName: "htWhiskSugar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskSugar"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.whiskBowlSugar()
        s.position = SCNVector3(p.x + 0.25, 0.1, p.z - 0.7)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addWhiskVanilla(on root: SCNNode) {
        if root.childNode(withName: "htWhiskVanilla", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskVanilla"
        let p = WorldCoords3D.place(.house)
        let v = GeometryKit3D.whiskBowlVanilla()
        v.position = SCNVector3(p.x + 0.75, 0.12, p.z - 0.7)
        group.addChildNode(v)
        root.addChildNode(group)
    }

    private static func addWhiskBase(on root: SCNNode) {
        if root.childNode(withName: "htWhiskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.whiskBowlBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z - 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWhiskShadow(on root: SCNNode) {
        if root.childNode(withName: "htWhiskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWhiskShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.whiskBowlShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z - 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWhiskBowlMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
