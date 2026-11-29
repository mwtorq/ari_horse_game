import SceneKit
import UIKit

/// Soft HT CheeseWheel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCheeseWheelLook3D {

    static func applyAll(on root: SCNNode) {
        addCheeseBody(on: root)
        addCheeseWedges(on: root)
        addCheeseRind(on: root)
        addCheeseBoard(on: root)
        addCheeseKnife(on: root)
        addCheeseGrapes(on: root)
        addCheeseCrackers(on: root)
        addCheeseCloth(on: root)
        addCheeseLabel(on: root)
        addCheeseWax(on: root)
        addCheeseBase(on: root)
        addCheeseShadow(on: root)
        polishCheeseWheelMaterials(on: root)
    }

    private static func addCheeseBody(on root: SCNNode) {
        if root.childNode(withName: "htCheeseBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseBody"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.cheeseWheelBody()
        c.position = SCNVector3(p.x + 1.5, 0.15, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCheeseWedges(on root: SCNNode) {
        if root.childNode(withName: "htCheeseWedges", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseWedges"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let w = GeometryKit3D.cheeseWheelWedge(index: i)
            w.position = SCNVector3(p.x + 1.8 + Float(i) * 0.15, 0.12, p.z + 0.4)
            w.eulerAngles.y = Float(i) * 0.4
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addCheeseRind(on root: SCNNode) {
        if root.childNode(withName: "htCheeseRind", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseRind"
        let p = WorldCoords3D.place(.townPlaza)
        let r = GeometryKit3D.cheeseWheelRind()
        r.position = SCNVector3(p.x + 1.5, 0.15, p.z + 0.3)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addCheeseBoard(on root: SCNNode) {
        if root.childNode(withName: "htCheeseBoard", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseBoard"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.cheeseWheelBoard()
        b.position = SCNVector3(p.x + 1.5, 0.05, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCheeseKnife(on root: SCNNode) {
        if root.childNode(withName: "htCheeseKnife", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseKnife"
        let p = WorldCoords3D.place(.townPlaza)
        let k = GeometryKit3D.cheeseWheelKnife()
        k.position = SCNVector3(p.x + 1.3, 0.12, p.z + 0.5)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addCheeseGrapes(on root: SCNNode) {
        if root.childNode(withName: "htCheeseGrapes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseGrapes"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<5 {
            let g = GeometryKit3D.cheeseWheelGrape(index: i)
            g.position = SCNVector3(p.x + 1.25 + Float(i % 3) * 0.05, 0.12 + Float(i / 3) * 0.04, p.z + 0.2)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addCheeseCrackers(on root: SCNNode) {
        if root.childNode(withName: "htCheeseCrackers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseCrackers"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.cheeseWheelCrackers()
        c.position = SCNVector3(p.x + 1.7, 0.1, p.z + 0.15)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCheeseCloth(on root: SCNNode) {
        if root.childNode(withName: "htCheeseCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseCloth"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.cheeseWheelCloth()
        c.position = SCNVector3(p.x + 1.5, 0.08, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCheeseLabel(on root: SCNNode) {
        if root.childNode(withName: "htCheeseLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseLabel"
        let p = WorldCoords3D.place(.townPlaza)
        let lab = GeometryKit3D.cheeseWheelLabel()
        lab.position = SCNVector3(p.x + 1.5, 0.25, p.z + 0.45)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addCheeseWax(on root: SCNNode) {
        if root.childNode(withName: "htCheeseWax", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseWax"
        let p = WorldCoords3D.place(.townPlaza)
        let w = GeometryKit3D.cheeseWheelWax()
        w.position = SCNVector3(p.x + 1.65, 0.25, p.z + 0.3)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addCheeseBase(on root: SCNNode) {
        if root.childNode(withName: "htCheeseBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseBase"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.cheeseWheelBase()
        b.position = SCNVector3(p.x + 1.5, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCheeseShadow(on root: SCNNode) {
        if root.childNode(withName: "htCheeseShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheeseShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let sh = GeometryKit3D.cheeseWheelShadow()
        sh.position = SCNVector3(p.x + 1.5, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCheeseWheelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
