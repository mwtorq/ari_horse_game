import SceneKit
import UIKit

/// Soft HT StorybookNook accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStorybookNookLook3D {

    static func applyAll(on root: SCNNode) {
        addStoryShelf(on: root)
        addStoryBooks(on: root)
        addStoryCushion(on: root)
        addStoryLamp(on: root)
        addStoryRug(on: root)
        addStoryPillows(on: root)
        addStoryMug(on: root)
        addStoryFrame(on: root)
        addStoryCandle(on: root)
        addStoryBlanket(on: root)
        addStoryBase(on: root)
        addStoryShadow(on: root)
        polishStorybookNookMaterials(on: root)
    }

    private static func addStoryShelf(on root: SCNNode) {
        if root.childNode(withName: "htStoryShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryShelf"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.storybookNookShelf()
        s.position = SCNVector3(p.x - 0.8, 0.5, p.z - 2.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addStoryBooks(on root: SCNNode) {
        if root.childNode(withName: "htStoryBooks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryBooks"
        let p = WorldCoords3D.place(.house)
        for i in 0..<6 {
            let b = GeometryKit3D.storybookNookBook(index: i)
            b.position = SCNVector3(p.x - 1.2 + Float(i) * 0.15, 0.7, p.z - 2.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addStoryCushion(on root: SCNNode) {
        if root.childNode(withName: "htStoryCushion", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryCushion"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.storybookNookCushion()
        c.position = SCNVector3(p.x - 0.8, 0.1, p.z - 1.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addStoryLamp(on root: SCNNode) {
        if root.childNode(withName: "htStoryLamp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryLamp"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.storybookNookLamp()
        l.position = SCNVector3(p.x - 0.3, 0.55, p.z - 2.0)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addStoryRug(on root: SCNNode) {
        if root.childNode(withName: "htStoryRug", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryRug"
        let p = WorldCoords3D.place(.house)
        let r = GeometryKit3D.storybookNookRug()
        r.position = SCNVector3(p.x - 0.8, 0.02, p.z - 1.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addStoryPillows(on root: SCNNode) {
        if root.childNode(withName: "htStoryPillows", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryPillows"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let p2 = GeometryKit3D.storybookNookPillow(index: i)
            p2.position = SCNVector3(p.x - 1.0 + Float(i) * 0.4, 0.2, p.z - 1.3)
            group.addChildNode(p2)
        }
        root.addChildNode(group)
    }

    private static func addStoryMug(on root: SCNNode) {
        if root.childNode(withName: "htStoryMug", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryMug"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.storybookNookMug()
        m.position = SCNVector3(p.x - 0.4, 0.6, p.z - 1.85)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addStoryFrame(on root: SCNNode) {
        if root.childNode(withName: "htStoryFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryFrame"
        let p = WorldCoords3D.place(.house)
        let f = GeometryKit3D.storybookNookFrame()
        f.position = SCNVector3(p.x - 0.8, 1.2, p.z - 2.15)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addStoryCandle(on root: SCNNode) {
        if root.childNode(withName: "htStoryCandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryCandle"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.storybookNookCandle()
        c.position = SCNVector3(p.x - 1.2, 0.6, p.z - 1.85)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addStoryBlanket(on root: SCNNode) {
        if root.childNode(withName: "htStoryBlanket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryBlanket"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.storybookNookBlanket()
        b.position = SCNVector3(p.x - 0.8, 0.15, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addStoryBase(on root: SCNNode) {
        if root.childNode(withName: "htStoryBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.storybookNookBase()
        b.position = SCNVector3(p.x - 0.8, 0.01, p.z - 1.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addStoryShadow(on root: SCNNode) {
        if root.childNode(withName: "htStoryShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStoryShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.storybookNookShadow()
        sh.position = SCNVector3(p.x - 0.8, 0.005, p.z - 1.7)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishStorybookNookMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
