import SceneKit
import UIKit

/// Soft HT PlayhouseExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPlayhouseExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addPlayWalls(on: root)
        addPlayRoof(on: root)
        addPlayDoor(on: root)
        addPlayWindow(on: root)
        addPlayChimney(on: root)
        addPlaySteps(on: root)
        addPlayMailbox(on: root)
        addPlayFlowers(on: root)
        addPlayToy(on: root)
        addPlayFlag(on: root)
        addPlayBase(on: root)
        addPlayShadow(on: root)
        polishPlayhouseExpandMaterials(on: root)
    }

    private static func addPlayWalls(on root: SCNNode) {
        if root.childNode(withName: "htPlayWalls", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayWalls"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let w = GeometryKit3D.playhouseWall(index: i)
            let a = Float(i) * (.pi / 2)
            w.position = SCNVector3(p.x - 2.5 + cos(a) * 0.5, 0.45, p.z + 0.5 + sin(a) * 0.5)
            w.eulerAngles.y = a
            group.addChildNode(w)
        }
        root.addChildNode(group)
    }

    private static func addPlayRoof(on root: SCNNode) {
        if root.childNode(withName: "htPlayRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayRoof"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.playhouseRoof()
        r.position = SCNVector3(p.x - 2.5, 1.05, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addPlayDoor(on root: SCNNode) {
        if root.childNode(withName: "htPlayDoor", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayDoor"
        let p = WorldCoords3D.place(.lawn)
        let d = GeometryKit3D.playhouseDoor()
        d.position = SCNVector3(p.x - 2.5, 0.3, p.z + 1.05)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addPlayWindow(on root: SCNNode) {
        if root.childNode(withName: "htPlayWindow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayWindow"
        let p = WorldCoords3D.place(.lawn)
        let w = GeometryKit3D.playhouseWindow()
        w.position = SCNVector3(p.x - 2.0, 0.55, p.z + 0.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addPlayChimney(on root: SCNNode) {
        if root.childNode(withName: "htPlayChimney", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayChimney"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.playhouseChimney()
        c.position = SCNVector3(p.x - 2.2, 1.25, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPlaySteps(on root: SCNNode) {
        if root.childNode(withName: "htPlaySteps", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlaySteps"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.playhouseSteps()
        s.position = SCNVector3(p.x - 2.5, 0.05, p.z + 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addPlayMailbox(on root: SCNNode) {
        if root.childNode(withName: "htPlayMailbox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayMailbox"
        let p = WorldCoords3D.place(.lawn)
        let m = GeometryKit3D.playhouseMailbox()
        m.position = SCNVector3(p.x - 3.1, 0.4, p.z + 0.8)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addPlayFlowers(on root: SCNNode) {
        if root.childNode(withName: "htPlayFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayFlowers"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let f = GeometryKit3D.playhouseFlower(index: i)
            f.position = SCNVector3(p.x - 2.9 + Float(i) * 0.15, 0.08, p.z + 1.1)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPlayToy(on root: SCNNode) {
        if root.childNode(withName: "htPlayToy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayToy"
        let p = WorldCoords3D.place(.lawn)
        let t = GeometryKit3D.playhouseToy()
        t.position = SCNVector3(p.x - 2.0, 0.08, p.z + 1.0)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addPlayFlag(on root: SCNNode) {
        if root.childNode(withName: "htPlayFlag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayFlag"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.playhouseFlag()
        f.position = SCNVector3(p.x - 2.5, 1.35, p.z + 0.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addPlayBase(on root: SCNNode) {
        if root.childNode(withName: "htPlayBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.playhouseBase()
        b.position = SCNVector3(p.x - 2.5, 0.02, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPlayShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlayShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlayShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.playhouseShadow()
        sh.position = SCNVector3(p.x - 2.5, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishPlayhouseExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
