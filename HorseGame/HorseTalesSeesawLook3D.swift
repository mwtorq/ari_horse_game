import SceneKit
import UIKit

/// Soft HT Seesaw accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSeesawLook3D {

    static func applyAll(on root: SCNNode) {
        addSeesawPlank(on: root)
        addSeesawFulcrum(on: root)
        addSeesawHandles(on: root)
        addSeesawSeats(on: root)
        addSeesawFeet(on: root)
        addSeesawBolt(on: root)
        addSeesawGrass(on: root)
        addSeesawToy(on: root)
        addSeesawSign(on: root)
        addSeesawPost(on: root)
        addSeesawBase(on: root)
        addSeesawShadow(on: root)
        polishSeesawMaterials(on: root)
    }

    private static func addSeesawPlank(on root: SCNNode) {
        if root.childNode(withName: "htSeesawPlank", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawPlank"
        let p = WorldCoords3D.place(.lawn)
        let plank = GeometryKit3D.seesawPlank()
        plank.position = SCNVector3(p.x + 2.0, 0.45, p.z + 1.5)
        plank.eulerAngles.z = -0.15
        group.addChildNode(plank)
        root.addChildNode(group)
    }

    private static func addSeesawFulcrum(on root: SCNNode) {
        if root.childNode(withName: "htSeesawFulcrum", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawFulcrum"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.seesawFulcrum()
        f.position = SCNVector3(p.x + 2.0, 0.18, p.z + 1.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addSeesawHandles(on root: SCNNode) {
        if root.childNode(withName: "htSeesawHandles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawHandles"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let h = GeometryKit3D.seesawHandle(index: i)
            h.position = SCNVector3(p.x + 2.0 + Float(i) * 1.6 - 0.8, 0.55, p.z + 1.5)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addSeesawSeats(on root: SCNNode) {
        if root.childNode(withName: "htSeesawSeats", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawSeats"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let s = GeometryKit3D.seesawSeat(index: i)
            s.position = SCNVector3(p.x + 2.0 + Float(i) * 1.8 - 0.9, 0.5, p.z + 1.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addSeesawFeet(on root: SCNNode) {
        if root.childNode(withName: "htSeesawFeet", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawFeet"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let f = GeometryKit3D.seesawFoot(index: i)
            f.position = SCNVector3(p.x + 2.0 + Float(i) * 0.3 - 0.15, 0.03, p.z + 1.5)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addSeesawBolt(on root: SCNNode) {
        if root.childNode(withName: "htSeesawBolt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawBolt"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.seesawBolt()
        b.position = SCNVector3(p.x + 2.0, 0.4, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSeesawGrass(on root: SCNNode) {
        if root.childNode(withName: "htSeesawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawGrass"
        let p = WorldCoords3D.place(.lawn)
        let g = GeometryKit3D.seesawGrass()
        g.position = SCNVector3(p.x + 2.0, 0.01, p.z + 1.5)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addSeesawToy(on root: SCNNode) {
        if root.childNode(withName: "htSeesawToy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawToy"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.seesawToy()
        t.position = SCNVector3(p.x + 2.6, 0.08, p.z + 1.7)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addSeesawSign(on root: SCNNode) {
        if root.childNode(withName: "htSeesawSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawSign"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.seesawSign()
        s.position = SCNVector3(p.x + 1.3, 0.7, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSeesawPost(on root: SCNNode) {
        if root.childNode(withName: "htSeesawPost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawPost"
        let p = WorldCoords3D.place(.lawn)
        let post = GeometryKit3D.seesawPost()
        post.position = SCNVector3(p.x + 1.3, 0.35, p.z + 1.5)
        group.addChildNode(post)
        root.addChildNode(group)
    }

    private static func addSeesawBase(on root: SCNNode) {
        if root.childNode(withName: "htSeesawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.seesawBase()
        b.position = SCNVector3(p.x + 2.0, 0.005, p.z + 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSeesawShadow(on root: SCNNode) {
        if root.childNode(withName: "htSeesawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSeesawShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.seesawShadow()
        sh.position = SCNVector3(p.x + 2.0, 0.002, p.z + 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishSeesawMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
