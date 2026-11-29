import SceneKit
import UIKit

/// Soft HT roundpen accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRoundPenLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addRails(on: root)
        addGate(on: root)
        addCenter(on: root)
        addCones(on: root)
        addDust(on: root)
        addBucket(on: root)
        addMount(on: root)
        addFlags(on: root)
        addPath(on: root)
        addLatch(on: root)
        addShadow(on: root)
        polishRoundPenMaterials(on: root)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htRoundPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundPosts"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<12 {
            let post = GeometryKit3D.roundPenPost(index: i)
            let ang = Float(i) * (.pi / 6)
            post.position = SCNVector3(p.x - 6.0 + cos(ang) * 4.0, 0, p.z - 4.0 + sin(ang) * 4.0)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    

    }
    private static func addRails(on root: SCNNode) {
        if root.childNode(withName: "htRoundRails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundRails"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<12 {
            let rail = GeometryKit3D.roundPenRail(index: i)
            let ang = Float(i) * (.pi / 6) + .pi / 12
            rail.position = SCNVector3(p.x - 6.0 + cos(ang) * 4.0, 0, p.z - 4.0 + sin(ang) * 4.0)
            rail.eulerAngles.y = -ang
            group.addChildNode(rail)
        }
        root.addChildNode(group)
    

    }
    private static func addGate(on root: SCNNode) {
        if root.childNode(withName: "htRoundGate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundGate"
        let p = WorldCoords3D.place(.pasture)
        let g = GeometryKit3D.roundPenGate()
        g.position = SCNVector3(p.x - 6.0, 0, p.z)
        group.addChildNode(g)
        root.addChildNode(group)
    

    }
    private static func addCenter(on root: SCNNode) {
        if root.childNode(withName: "htRoundCenter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundCenter"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.roundPenCenter()
        c.position = SCNVector3(p.x - 6.0, 0, p.z - 4.0)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addCones(on root: SCNNode) {
        if root.childNode(withName: "htRoundCones", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundCones"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let c = GeometryKit3D.roundPenCone(index: i)
            let ang = Float(i) * (.pi / 2)
            c.position = SCNVector3(p.x - 6.0 + cos(ang) * 2.0, 0, p.z - 4.0 + sin(ang) * 2.0)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addDust(on root: SCNNode) {
        if root.childNode(withName: "htRoundDust", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundDust"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let d = GeometryKit3D.roundPenDust(index: i)
            let ang = Float(i) * 2.1
            d.position = SCNVector3(p.x - 6.0 + cos(ang) * 1.5, 0.05, p.z - 4.0 + sin(ang) * 1.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    

    }
    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htRoundBucket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundBucket"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.roundPenBucket()
        b.position = SCNVector3(p.x - 3.5, 0, p.z - 4.0)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addMount(on root: SCNNode) {
        if root.childNode(withName: "htRoundMount", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundMount"
        let p = WorldCoords3D.place(.pasture)
        let m = GeometryKit3D.roundPenMount()
        m.position = SCNVector3(p.x - 6.0, 0, p.z - 0.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addFlags(on root: SCNNode) {
        if root.childNode(withName: "htRoundFlags", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundFlags"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let f = GeometryKit3D.roundPenFlag(index: i)
            f.position = SCNVector3(p.x - 6.0 + (i == 0 ? -4.0 : 4.0), 1.2, p.z - 4.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htRoundPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundPath"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.roundPenPath(index: i)
            s.position = SCNVector3(p.x - 6.0, 0, p.z + 0.5 + Float(i) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    

    }
    private static func addLatch(on root: SCNNode) {
        if root.childNode(withName: "htRoundLatch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundLatch"
        let p = WorldCoords3D.place(.pasture)
        let l = GeometryKit3D.roundPenLatch()
        l.position = SCNVector3(p.x - 5.2, 0.7, p.z)
        group.addChildNode(l)
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htRoundShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRoundShadow"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.roundPenShadow()
        s.position = SCNVector3(p.x - 6.0, 0.01, p.z - 4.0)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishRoundPenMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htRoundPosts",
            "htRoundRails",
            "htRoundGate",
            "htRoundCenter",
            "htRoundCones",
            "htRoundDust",
            "htRoundBucket",
            "htRoundMount",
            "htRoundFlags",
            "htRoundPath",
            "htRoundLatch",
            "htRoundShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
