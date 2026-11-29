import SceneKit
import UIKit

/// Soft HT scarecrow expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesScarecrowExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addPost(on: root)
        addTorso(on: root)
        addHat(on: root)
        addArms(on: root)
        addShirt(on: root)
        addPants(on: root)
        addCrows(on: root)
        addPumpkin(on: root)
        addFence(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishScarecrowExpandMaterials(on: root)
    }

    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htScarePost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScarePost"
        let p = WorldCoords3D.place(.gardenPlots)
        let post = GeometryKit3D.scarecrowExpandPost()
        post.position = SCNVector3(p.x + 2.5, 0, p.z - 2.5)
        group.addChildNode(post); root.addChildNode(group)
    }

    private static func addTorso(on root: SCNNode) {
        if root.childNode(withName: "htScareTorso", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareTorso"
        let p = WorldCoords3D.place(.gardenPlots)
        let t = GeometryKit3D.scarecrowExpandTorso()
        t.position = SCNVector3(p.x + 2.5, 1.0, p.z - 2.5)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addHat(on root: SCNNode) {
        if root.childNode(withName: "htScareHat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareHat"
        let p = WorldCoords3D.place(.gardenPlots)
        let h = GeometryKit3D.scarecrowExpandHat()
        h.position = SCNVector3(p.x + 2.5, 1.85, p.z - 2.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addArms(on root: SCNNode) {
        if root.childNode(withName: "htScareArms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareArms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let a = GeometryKit3D.scarecrowExpandArm(index: i)
            a.position = SCNVector3(p.x + 2.5 + (i == 0 ? -0.45 : 0.45), 1.35, p.z - 2.5)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addShirt(on root: SCNNode) {
        if root.childNode(withName: "htScareShirt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareShirt"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.scarecrowExpandShirt()
        s.position = SCNVector3(p.x + 2.5, 1.15, p.z - 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addPants(on root: SCNNode) {
        if root.childNode(withName: "htScarePants", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScarePants"
        let p = WorldCoords3D.place(.gardenPlots)
        let pants = GeometryKit3D.scarecrowExpandPants()
        pants.position = SCNVector3(p.x + 2.5, 0.55, p.z - 2.5)
        group.addChildNode(pants); root.addChildNode(group)
    }

    private static func addCrows(on root: SCNNode) {
        if root.childNode(withName: "htScareCrows", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareCrows"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let c = GeometryKit3D.scarecrowExpandCrow(index: i)
            c.position = SCNVector3(p.x + 2.0 + Float(i) * 0.4, 1.9 + Float(i) * 0.1, p.z - 2.2)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addPumpkin(on root: SCNNode) {
        if root.childNode(withName: "htScarePumpkin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScarePumpkin"
        let p = WorldCoords3D.place(.gardenPlots)
        let pk = GeometryKit3D.scarecrowExpandPumpkin()
        pk.position = SCNVector3(p.x + 2.0, 0, p.z - 2.8)
        group.addChildNode(pk); root.addChildNode(group)
    }

    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htScareFence", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareFence"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let f = GeometryKit3D.scarecrowExpandFence(index: i)
            f.position = SCNVector3(p.x + 1.8 + Float(i) * 0.5, 0, p.z - 3.2)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htScarePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScarePath"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.scarecrowExpandPath(index: i)
            s.position = SCNVector3(p.x + 2.0 + Float(i) * 0.4, 0, p.z - 2.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htScareBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.scarecrowExpandBase()
        b.position = SCNVector3(p.x + 2.5, 0, p.z - 2.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htScareShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScareShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.scarecrowExpandShadow()
        s.position = SCNVector3(p.x + 2.5, 0.01, p.z - 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishScarecrowExpandMaterials(on root: SCNNode) {
        let prefixes = ["htScare"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
