import SceneKit
import UIKit

/// Soft HT forest lantern accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesForestLanternLook3D {

    static func applyAll(on root: SCNNode) {
        addPost(on: root)
        addCage(on: root)
        addFlame(on: root)
        addGlass(on: root)
        addHook(on: root)
        addMoss(on: root)
        addMushrooms(on: root)
        addLeaves(on: root)
        addPath(on: root)
        addBase(on: root)
        addGlow(on: root)
        addShadow(on: root)
        polishForestLanternMaterials(on: root)
    }

    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htLanternPost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternPost"
        let p = WorldCoords3D.place(.forest)
        let post = GeometryKit3D.forestLanternPost()
        post.position = SCNVector3(p.x - 1.5, 0, p.z + 2.5)
        group.addChildNode(post); root.addChildNode(group)
    }

    private static func addCage(on root: SCNNode) {
        if root.childNode(withName: "htLanternCage", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternCage"
        let p = WorldCoords3D.place(.forest)
        let cage = GeometryKit3D.forestLanternCage()
        cage.position = SCNVector3(p.x - 1.5, 1.6, p.z + 2.5)
        group.addChildNode(cage); root.addChildNode(group)
    }

    private static func addFlame(on root: SCNNode) {
        if root.childNode(withName: "htLanternFlame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternFlame"
        let p = WorldCoords3D.place(.forest)
        let flame = GeometryKit3D.forestLanternFlame()
        flame.position = SCNVector3(p.x - 1.5, 1.65, p.z + 2.5)
        group.addChildNode(flame); root.addChildNode(group)
    }

    private static func addGlass(on root: SCNNode) {
        if root.childNode(withName: "htLanternGlass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternGlass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let g = GeometryKit3D.forestLanternGlass(index: i)
            g.position = SCNVector3(p.x - 1.5, 1.6, p.z + 2.5)
            g.eulerAngles.y = Float(i) * (.pi / 2)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addHook(on root: SCNNode) {
        if root.childNode(withName: "htLanternHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternHook"
        let p = WorldCoords3D.place(.forest)
        let h = GeometryKit3D.forestLanternHook()
        h.position = SCNVector3(p.x - 1.5, 1.95, p.z + 2.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htLanternMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let m = GeometryKit3D.forestLanternMoss(index: i)
            m.position = SCNVector3(p.x - 1.7 + Float(i) * 0.2, 0.02, p.z + 2.3)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addMushrooms(on root: SCNNode) {
        if root.childNode(withName: "htLanternMush", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternMush"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let m = GeometryKit3D.forestLanternMushroom(index: i)
            m.position = SCNVector3(p.x - 1.9 + Float(i) * 0.25, 0, p.z + 2.7)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLanternLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let l = GeometryKit3D.forestLanternLeaf(index: i)
            l.position = SCNVector3(p.x - 1.8 + Float(i) * 0.2, 0.02, p.z + 2.1)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htLanternPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternPath"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.forestLanternPath(index: i)
            s.position = SCNVector3(p.x - 2.0 + Float(i) * 0.45, 0, p.z + 2.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htLanternBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.forestLanternBase()
        b.position = SCNVector3(p.x - 1.5, 0, p.z + 2.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addGlow(on root: SCNNode) {
        if root.childNode(withName: "htLanternGlow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternGlow"
        let p = WorldCoords3D.place(.forest)
        let g = GeometryKit3D.forestLanternGlow()
        g.position = SCNVector3(p.x - 1.5, 1.65, p.z + 2.5)
        group.addChildNode(g); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htLanternShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLanternShadow"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.forestLanternShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z + 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishForestLanternMaterials(on root: SCNNode) {
        let prefixes = ["htLantern"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.88 }
                mat.metalness.contents = 0.03
            }
        }
    }
}
