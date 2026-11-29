import SceneKit
import UIKit

/// Soft HT sign post accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSignPostLook3D {

    static func applyAll(on root: SCNNode) {
        addPost(on: root)
        addArms(on: root)
        addPlaques(on: root)
        addArrow(on: root)
        addFlowers(on: root)
        addBaseRing(on: root)
        addBird(on: root)
        addIvy(on: root)
        addLantern(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishSignPostMaterials(on: root)
    }

    private static func addPost(on root: SCNNode) {
        if root.childNode(withName: "htSignPost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignPost"
        let p = WorldCoords3D.place(.townPlaza)
        let post = GeometryKit3D.signPostPole()
        post.position = SCNVector3(p.x - 1.5, 0, p.z + 1.5)
        group.addChildNode(post); root.addChildNode(group)
    }

    private static func addArms(on root: SCNNode) {
        if root.childNode(withName: "htSignArms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignArms"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let a = GeometryKit3D.signPostArm(index: i)
            a.position = SCNVector3(p.x - 1.5, 1.2 + Float(i) * 0.25, p.z + 1.5)
            a.eulerAngles.y = Float(i) * 0.9
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addPlaques(on root: SCNNode) {
        if root.childNode(withName: "htSignPlaques", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignPlaques"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let pl = GeometryKit3D.signPostPlaque(index: i)
            pl.position = SCNVector3(p.x - 1.5, 1.2 + Float(i) * 0.25, p.z + 1.5)
            pl.eulerAngles.y = Float(i) * 0.9
            group.addChildNode(pl)
        }
        root.addChildNode(group)
    }

    private static func addArrow(on root: SCNNode) {
        if root.childNode(withName: "htSignArrow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignArrow"
        let p = WorldCoords3D.place(.townPlaza)
        let a = GeometryKit3D.signPostArrow()
        a.position = SCNVector3(p.x - 1.5, 2.0, p.z + 1.5)
        group.addChildNode(a); root.addChildNode(group)
    }

    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htSignFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignFlowers"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let f = GeometryKit3D.signPostFlower(index: i)
            f.position = SCNVector3(p.x - 1.8 + Float(i) * 0.2, 0, p.z + 1.3)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addBaseRing(on root: SCNNode) {
        if root.childNode(withName: "htSignRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignRing"
        let p = WorldCoords3D.place(.townPlaza)
        let r = GeometryKit3D.signPostRing()
        r.position = SCNVector3(p.x - 1.5, 0.05, p.z + 1.5)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addBird(on root: SCNNode) {
        if root.childNode(withName: "htSignBird", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignBird"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.signPostBird()
        b.position = SCNVector3(p.x - 1.5, 2.15, p.z + 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addIvy(on root: SCNNode) {
        if root.childNode(withName: "htSignIvy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignIvy"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let ivy = GeometryKit3D.signPostIvy(index: i)
            ivy.position = SCNVector3(p.x - 1.55, 0.3 + Float(i) * 0.3, p.z + 1.55)
            group.addChildNode(ivy)
        }
        root.addChildNode(group)
    }

    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htSignLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignLantern"
        let p = WorldCoords3D.place(.townPlaza)
        let l = GeometryKit3D.signPostLantern()
        l.position = SCNVector3(p.x - 1.2, 1.0, p.z + 1.5)
        group.addChildNode(l); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htSignPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignPath"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<3 {
            let s = GeometryKit3D.signPostPath(index: i)
            s.position = SCNVector3(p.x - 1.8 + Float(i) * 0.4, 0, p.z + 1.9)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htSignBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignBase"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.signPostBase()
        b.position = SCNVector3(p.x - 1.5, 0, p.z + 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htSignShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSignShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.signPostShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z + 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishSignPostMaterials(on root: SCNNode) {
        let prefixes = ["htSign"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.88 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
