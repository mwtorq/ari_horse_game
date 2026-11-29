import SceneKit
import UIKit

/// Soft HT CanoeRack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCanoeRackLook3D {

    static func applyAll(on root: SCNNode) {
        addCanoeFrame(on: root)
        addCanoeHulls(on: root)
        addCanoeBraces(on: root)
        addCanoePaddles(on: root)
        addCanoeRope(on: root)
        addCanoeCrate(on: root)
        addCanoeVest(on: root)
        addCanoeSign(on: root)
        addCanoeBucket(on: root)
        addCanoeLantern(on: root)
        addCanoeBase(on: root)
        addCanoeShadow(on: root)
        polishCanoeRackMaterials(on: root)
    }

    private static func addCanoeFrame(on root: SCNNode) {
        if root.childNode(withName: "htCanoeFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeFrame"
        let p = WorldCoords3D.place(.beach)
        let f = GeometryKit3D.canoeRackFrame()
        f.position = SCNVector3(p.x - 2.5, 0.7, p.z + 0.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCanoeHulls(on root: SCNNode) {
        if root.childNode(withName: "htCanoeHulls", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeHulls"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let h = GeometryKit3D.canoeRackHull(index: i)
            h.position = SCNVector3(p.x - 2.5, 0.5 + Float(i) * 0.5, p.z + 0.5)
            h.eulerAngles.z = 0.05
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addCanoeBraces(on root: SCNNode) {
        if root.childNode(withName: "htCanoeBraces", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeBraces"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.canoeRackBrace(index: i)
            b.position = SCNVector3(p.x - 2.5, 0.3 + Float(i) * 0.45, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addCanoePaddles(on root: SCNNode) {
        if root.childNode(withName: "htCanoePaddles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoePaddles"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let pad = GeometryKit3D.canoeRackPaddle(index: i)
            pad.position = SCNVector3(p.x - 1.7, 0.8, p.z + 0.3 + Float(i) * 0.3)
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    }

    private static func addCanoeRope(on root: SCNNode) {
        if root.childNode(withName: "htCanoeRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeRope"
        let p = WorldCoords3D.place(.beach)
        let r = GeometryKit3D.canoeRackRope()
        r.position = SCNVector3(p.x - 1.8, 0.4, p.z + 0.5)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addCanoeCrate(on root: SCNNode) {
        if root.childNode(withName: "htCanoeCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeCrate"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.canoeRackCrate()
        c.position = SCNVector3(p.x - 3.3, 0.15, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCanoeVest(on root: SCNNode) {
        if root.childNode(withName: "htCanoeVest", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeVest"
        let p = WorldCoords3D.place(.beach)
        let v = GeometryKit3D.canoeRackLifeVest()
        v.position = SCNVector3(p.x - 1.9, 0.9, p.z + 0.7)
        group.addChildNode(v)
        root.addChildNode(group)
    }

    private static func addCanoeSign(on root: SCNNode) {
        if root.childNode(withName: "htCanoeSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeSign"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.canoeRackSign()
        s.position = SCNVector3(p.x - 2.5, 1.5, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCanoeBucket(on root: SCNNode) {
        if root.childNode(withName: "htCanoeBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeBucket"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.canoeRackBucket()
        b.position = SCNVector3(p.x - 3.0, 0.12, p.z + 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCanoeLantern(on root: SCNNode) {
        if root.childNode(withName: "htCanoeLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeLantern"
        let p = WorldCoords3D.place(.beach)
        let l = GeometryKit3D.canoeRackLantern()
        l.position = SCNVector3(p.x - 1.7, 1.2, p.z + 0.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addCanoeBase(on root: SCNNode) {
        if root.childNode(withName: "htCanoeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.canoeRackBase()
        b.position = SCNVector3(p.x - 2.5, 0.02, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCanoeShadow(on root: SCNNode) {
        if root.childNode(withName: "htCanoeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCanoeShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.canoeRackShadow()
        sh.position = SCNVector3(p.x - 2.5, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCanoeRackMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
