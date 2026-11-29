import SceneKit
import UIKit

/// Soft HT WishingWellExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWishingWellExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addWishWall(on: root)
        addWishRoof(on: root)
        addWishPosts(on: root)
        addWishBeam(on: root)
        addWishBucket(on: root)
        addWishRope(on: root)
        addWishCrank(on: root)
        addWishCoins(on: root)
        addWishWater(on: root)
        addWishFlowers(on: root)
        addWishBase(on: root)
        addWishShadow(on: root)
        polishWishingWellExpandMaterials(on: root)
    }

    private static func addWishWall(on root: SCNNode) {
        if root.childNode(withName: "htWishWall", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishWall"
        let p = WorldCoords3D.place(.well)
        let w = GeometryKit3D.wishingWellExpandWall()
        w.position = SCNVector3(p.x - 1.0, 0.45, p.z + 0.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addWishRoof(on root: SCNNode) {
        if root.childNode(withName: "htWishRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishRoof"
        let p = WorldCoords3D.place(.well)
        let r = GeometryKit3D.wishingWellExpandRoof()
        r.position = SCNVector3(p.x - 1.0, 1.9, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addWishPosts(on root: SCNNode) {
        if root.childNode(withName: "htWishPosts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishPosts"
        let p = WorldCoords3D.place(.well)
        for i in 0..<2 {
            let post = GeometryKit3D.wishingWellExpandPost(index: i)
            post.position = SCNVector3(p.x - 1.0 + Float(i) * 1.2 - 0.6, 1.1, p.z + 0.5)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    private static func addWishBeam(on root: SCNNode) {
        if root.childNode(withName: "htWishBeam", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishBeam"
        let p = WorldCoords3D.place(.well)
        let b = GeometryKit3D.wishingWellExpandBeam()
        b.position = SCNVector3(p.x - 1.0, 1.7, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWishBucket(on root: SCNNode) {
        if root.childNode(withName: "htWishBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishBucket"
        let p = WorldCoords3D.place(.well)
        let b = GeometryKit3D.wishingWellExpandBucket()
        b.position = SCNVector3(p.x - 1.0, 1.0, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWishRope(on root: SCNNode) {
        if root.childNode(withName: "htWishRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishRope"
        let p = WorldCoords3D.place(.well)
        let r = GeometryKit3D.wishingWellExpandRope()
        r.position = SCNVector3(p.x - 1.0, 1.4, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addWishCrank(on root: SCNNode) {
        if root.childNode(withName: "htWishCrank", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishCrank"
        let p = WorldCoords3D.place(.well)
        let c = GeometryKit3D.wishingWellExpandCrank()
        c.position = SCNVector3(p.x - 0.5, 1.5, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addWishCoins(on root: SCNNode) {
        if root.childNode(withName: "htWishCoins", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishCoins"
        let p = WorldCoords3D.place(.well)
        for i in 0..<4 {
            let c = GeometryKit3D.wishingWellExpandCoin(index: i)
            c.position = SCNVector3(p.x - 1.1 + Float(i) * 0.06, 0.55, p.z + 0.45)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addWishWater(on root: SCNNode) {
        if root.childNode(withName: "htWishWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishWater"
        let p = WorldCoords3D.place(.well)
        let w = GeometryKit3D.wishingWellExpandWater()
        w.position = SCNVector3(p.x - 1.0, 0.5, p.z + 0.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addWishFlowers(on root: SCNNode) {
        if root.childNode(withName: "htWishFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishFlowers"
        let p = WorldCoords3D.place(.well)
        for i in 0..<4 {
            let f = GeometryKit3D.wishingWellExpandFlower(index: i)
            let a = Float(i) * (.pi / 2)
            f.position = SCNVector3(p.x - 1.0 + cos(a) * 0.85, 0.1, p.z + 0.5 + sin(a) * 0.85)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addWishBase(on root: SCNNode) {
        if root.childNode(withName: "htWishBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishBase"
        let p = WorldCoords3D.place(.well)
        let b = GeometryKit3D.wishingWellExpandBase()
        b.position = SCNVector3(p.x - 1.0, 0.04, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWishShadow(on root: SCNNode) {
        if root.childNode(withName: "htWishShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWishShadow"
        let p = WorldCoords3D.place(.well)
        let sh = GeometryKit3D.wishingWellExpandShadow()
        sh.position = SCNVector3(p.x - 1.0, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWishingWellExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
