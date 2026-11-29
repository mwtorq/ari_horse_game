import SceneKit
import UIKit

/// Soft HT postbox accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPostboxLook3D {

    static func applyAll(on root: SCNNode) {
        addBox(on: root)
        addFlag(on: root)
        addSlot(on: root)
        addPost(on: root)
        addLetters(on: root)
        addDoor(on: root)
        addNumber(on: root)
        addBird(on: root)
        addFlowers(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishPostboxMaterials(on: root)
    }

    private static func addBox(on root: SCNNode) {
        if root.childNode(withName: "htPostBox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostBox"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.postboxBody()
        b.position = SCNVector3(p.x - 1.2, 0.9, p.z + 2.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addFlag(on root: SCNNode) {
        if root.childNode(withName: "htPostFlag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostFlag"
        let p = WorldCoords3D.place(.house)
        let f = GeometryKit3D.postboxFlag()
        f.position = SCNVector3(p.x - 0.95, 1.1, p.z + 2.5)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addSlot(on root: SCNNode) {
        if root.childNode(withName: "htPostSlot", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostSlot"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.postboxSlot()
        s.position = SCNVector3(p.x - 1.2, 1.05, p.z + 2.65)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htPostPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostPole"
        let p = WorldCoords3D.place(.house)
        let pole = GeometryKit3D.postboxPole()
        pole.position = SCNVector3(p.x - 1.2, 0, p.z + 2.5)
        group.addChildNode(pole); root.addChildNode(group)
    }

    private static func addLetters(on root: SCNNode) {
        if root.childNode(withName: "htPostLetters", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostLetters"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let l = GeometryKit3D.postboxLetter(index: i)
            l.position = SCNVector3(p.x - 1.5 + Float(i) * 0.12, 0.05, p.z + 2.7)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addDoor(on root: SCNNode) {
        if root.childNode(withName: "htPostDoor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostDoor"
        let p = WorldCoords3D.place(.house)
        let d = GeometryKit3D.postboxDoor()
        d.position = SCNVector3(p.x - 1.2, 0.85, p.z + 2.65)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addNumber(on root: SCNNode) {
        if root.childNode(withName: "htPostNumber", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostNumber"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.postboxNumber()
        n.position = SCNVector3(p.x - 1.2, 1.2, p.z + 2.65)
        group.addChildNode(n); root.addChildNode(group)
    }

    private static func addBird(on root: SCNNode) {
        if root.childNode(withName: "htPostBird", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostBird"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.postboxBird()
        b.position = SCNVector3(p.x - 1.2, 1.45, p.z + 2.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htPostFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostFlowers"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let f = GeometryKit3D.postboxFlower(index: i)
            f.position = SCNVector3(p.x - 1.5 + Float(i) * 0.25, 0, p.z + 2.3)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htPostPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostPath"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.postboxPath(index: i)
            s.position = SCNVector3(p.x - 1.5 + Float(i) * 0.4, 0, p.z + 2.9)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htPostBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.postboxBase()
        b.position = SCNVector3(p.x - 1.2, 0, p.z + 2.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htPostShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPostShadow"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.postboxShadow()
        s.position = SCNVector3(p.x - 1.2, 0.01, p.z + 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishPostboxMaterials(on root: SCNNode) {
        let prefixes = ["htPost"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.75 }
                mat.metalness.contents = 0.15
            }
        }
    }
}
