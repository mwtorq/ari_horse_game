import SceneKit
import UIKit

/// Soft HT AnchorPost accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAnchorPostLook3D {

    static func applyAll(on root: SCNNode) {
        addAnchorBody(on: root)
        addAnchorFlukes(on: root)
        addAnchorStock(on: root)
        addAnchorPost(on: root)
        addAnchorChains(on: root)
        addAnchorRope(on: root)
        addAnchorBuoy(on: root)
        addAnchorBarnacles(on: root)
        addAnchorPlaque(on: root)
        addAnchorCloth(on: root)
        addAnchorBase(on: root)
        addAnchorShadow(on: root)
        polishAnchorPostMaterials(on: root)
    }

    private static func addAnchorBody(on root: SCNNode) {
        if root.childNode(withName: "htAnchorBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorBody"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.anchorPostBody()
        b.position = SCNVector3(p.x - 1.1, 0.35, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAnchorFlukes(on root: SCNNode) {
        if root.childNode(withName: "htAnchorFlukes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorFlukes"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let f = GeometryKit3D.anchorPostFluke(index: i)
            f.position = SCNVector3(p.x - 1.1, 0.15, p.z - 0.3)
            f.eulerAngles.y = Float(i) * 3.14
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addAnchorStock(on root: SCNNode) {
        if root.childNode(withName: "htAnchorStock", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorStock"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.anchorPostStock()
        s.position = SCNVector3(p.x - 1.1, 0.5, p.z - 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addAnchorPost(on root: SCNNode) {
        if root.childNode(withName: "htAnchorPost", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorPost"
        let p = WorldCoords3D.place(.beach)
        let p2 = GeometryKit3D.anchorPostPost()
        p2.position = SCNVector3(p.x - 0.85, 0.4, p.z - 0.3)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addAnchorChains(on root: SCNNode) {
        if root.childNode(withName: "htAnchorChains", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorChains"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let c = GeometryKit3D.anchorPostChain(index: i)
            c.position = SCNVector3(p.x - 1.0, 0.55 - Float(i) * 0.06, p.z - 0.25)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addAnchorRope(on root: SCNNode) {
        if root.childNode(withName: "htAnchorRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorRope"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.anchorPostRope()
        r.position = SCNVector3(p.x - 0.95, 0.5, p.z - 0.2)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addAnchorBuoy(on root: SCNNode) {
        if root.childNode(withName: "htAnchorBuoy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorBuoy"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.anchorPostBuoy()
        b.position = SCNVector3(p.x - 1.25, 0.15, p.z - 0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAnchorBarnacles(on root: SCNNode) {
        if root.childNode(withName: "htAnchorBarnacles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorBarnacles"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let b = GeometryKit3D.anchorPostBarnacle(index: i)
            b.position = SCNVector3(p.x - 1.15 + Float(i) * 0.04, 0.25, p.z - 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addAnchorPlaque(on root: SCNNode) {
        if root.childNode(withName: "htAnchorPlaque", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorPlaque"
        let p = WorldCoords3D.place(.beach)
        let lab = GeometryKit3D.anchorPostPlaque()
        lab.position = SCNVector3(p.x - 0.85, 0.7, p.z - 0.2)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addAnchorCloth(on root: SCNNode) {
        if root.childNode(withName: "htAnchorCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.anchorPostCloth()
        c.position = SCNVector3(p.x - 1.0, 0.04, p.z - 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addAnchorBase(on root: SCNNode) {
        if root.childNode(withName: "htAnchorBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.anchorPostBase()
        b.position = SCNVector3(p.x - 1.0, 0.01, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAnchorShadow(on root: SCNNode) {
        if root.childNode(withName: "htAnchorShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnchorShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.anchorPostShadow()
        sh.position = SCNVector3(p.x - 1.0, 0.005, p.z - 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishAnchorPostMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
