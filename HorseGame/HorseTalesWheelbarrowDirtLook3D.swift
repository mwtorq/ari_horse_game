import SceneKit
import UIKit

/// Soft HT WheelbarrowDirt accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWheelbarrowDirtLook3D {

    static func applyAll(on root: SCNNode) {
        addWbBed(on: root)
        addWbWheel(on: root)
        addWbHandles(on: root)
        addWbPile(on: root)
        addWbClods(on: root)
        addWbLegs(on: root)
        addWbShovel(on: root)
        addWbGlove(on: root)
        addWbAxle(on: root)
        addWbCloth(on: root)
        addWbBase(on: root)
        addWbShadow(on: root)
        polishWheelbarrowDirtMaterials(on: root)
    }

    private static func addWbBed(on root: SCNNode) {
        if root.childNode(withName: "htWbBed", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbBed"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.wheelbarrowDirtBed()
        b.position = SCNVector3(p.x - 1.0, 0.25, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWbWheel(on root: SCNNode) {
        if root.childNode(withName: "htWbWheel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbWheel"
        let p = WorldCoords3D.place(.gardenPlots)
        let w = GeometryKit3D.wheelbarrowDirtWheel()
        w.position = SCNVector3(p.x - 0.75, 0.14, p.z - 0.3)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addWbHandles(on root: SCNNode) {
        if root.childNode(withName: "htWbHandles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbHandles"
        let p = WorldCoords3D.place(.gardenPlots)
        let h = GeometryKit3D.wheelbarrowDirtHandles()
        h.position = SCNVector3(p.x - 1.25, 0.35, p.z - 0.3)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addWbPile(on root: SCNNode) {
        if root.childNode(withName: "htWbPile", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbPile"
        let p = WorldCoords3D.place(.gardenPlots)
        let pile = GeometryKit3D.wheelbarrowDirtPile()
        pile.position = SCNVector3(p.x - 1.0, 0.4, p.z - 0.3)
        group.addChildNode(pile)
        root.addChildNode(group)
    }

    private static func addWbClods(on root: SCNNode) {
        if root.childNode(withName: "htWbClods", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbClods"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let c = GeometryKit3D.wheelbarrowDirtClod(index: i)
            c.position = SCNVector3(p.x - 1.15 + Float(i) * 0.1, 0.08, p.z - 0.2)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addWbLegs(on root: SCNNode) {
        if root.childNode(withName: "htWbLegs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbLegs"
        let p = WorldCoords3D.place(.gardenPlots)
        let legs = GeometryKit3D.wheelbarrowDirtLegs()
        legs.position = SCNVector3(p.x - 1.15, 0.15, p.z - 0.3)
        group.addChildNode(legs)
        root.addChildNode(group)
    }

    private static func addWbShovel(on root: SCNNode) {
        if root.childNode(withName: "htWbShovel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbShovel"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.wheelbarrowDirtShovel()
        s.position = SCNVector3(p.x - 0.85, 0.25, p.z - 0.15)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addWbGlove(on root: SCNNode) {
        if root.childNode(withName: "htWbGlove", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbGlove"
        let p = WorldCoords3D.place(.gardenPlots)
        let g = GeometryKit3D.wheelbarrowDirtGlove()
        g.position = SCNVector3(p.x - 1.2, 0.1, p.z - 0.15)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addWbAxle(on root: SCNNode) {
        if root.childNode(withName: "htWbAxle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbAxle"
        let p = WorldCoords3D.place(.gardenPlots)
        let a = GeometryKit3D.wheelbarrowDirtAxle()
        a.position = SCNVector3(p.x - 0.75, 0.14, p.z - 0.3)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addWbCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.wheelbarrowDirtCloth()
        c.position = SCNVector3(p.x - 1.0, 0.06, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addWbBase(on root: SCNNode) {
        if root.childNode(withName: "htWbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.wheelbarrowDirtBase()
        b.position = SCNVector3(p.x - 1.0, 0.01, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWbShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.wheelbarrowDirtShadow()
        sh.position = SCNVector3(p.x - 1.0, 0.005, p.z - 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWheelbarrowDirtMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
