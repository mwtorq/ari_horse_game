import SceneKit
import UIKit

/// Soft HT Sandbox accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSandboxLook3D {

    static func applyAll(on root: SCNNode) {
        addSandboxFrame(on: root)
        addSandboxSand(on: root)
        addSandboxBucket(on: root)
        addSandboxShovel(on: root)
        addSandboxCastle(on: root)
        addSandboxToys(on: root)
        addSandboxRake(on: root)
        addSandboxSieve(on: root)
        addSandboxBench(on: root)
        addSandboxUmbrella(on: root)
        addSandboxBase(on: root)
        addSandboxShadow(on: root)
        polishSandboxMaterials(on: root)
    }

    private static func addSandboxFrame(on root: SCNNode) {
        if root.childNode(withName: "htSandboxFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxFrame"
        let p = WorldCoords3D.place(.lawn)
        let f = GeometryKit3D.sandboxFrame()
        f.position = SCNVector3(p.x - 1.5, 0.12, p.z + 2.5)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addSandboxSand(on root: SCNNode) {
        if root.childNode(withName: "htSandboxSand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxSand"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.sandboxSand()
        s.position = SCNVector3(p.x - 1.5, 0.18, p.z + 2.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSandboxBucket(on root: SCNNode) {
        if root.childNode(withName: "htSandboxBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxBucket"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.sandboxBucket()
        b.position = SCNVector3(p.x - 1.0, 0.3, p.z + 2.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSandboxShovel(on root: SCNNode) {
        if root.childNode(withName: "htSandboxShovel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxShovel"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.sandboxShovel()
        s.position = SCNVector3(p.x - 1.2, 0.25, p.z + 2.7)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSandboxCastle(on root: SCNNode) {
        if root.childNode(withName: "htSandboxCastle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxCastle"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.sandboxCastle()
        c.position = SCNVector3(p.x - 1.7, 0.3, p.z + 2.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addSandboxToys(on root: SCNNode) {
        if root.childNode(withName: "htSandboxToys", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxToys"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let t = GeometryKit3D.sandboxToy(index: i)
            t.position = SCNVector3(p.x - 2.0 + Float(i) * 0.2, 0.25, p.z + 2.8)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addSandboxRake(on root: SCNNode) {
        if root.childNode(withName: "htSandboxRake", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxRake"
        let p = WorldCoords3D.place(.lawn)
        let r = GeometryKit3D.sandboxRake()
        r.position = SCNVector3(p.x - 0.9, 0.22, p.z + 2.6)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addSandboxSieve(on root: SCNNode) {
        if root.childNode(withName: "htSandboxSieve", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxSieve"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.sandboxSieve()
        s.position = SCNVector3(p.x - 1.4, 0.28, p.z + 2.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSandboxBench(on root: SCNNode) {
        if root.childNode(withName: "htSandboxBench", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxBench"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.sandboxBench()
        b.position = SCNVector3(p.x - 1.5, 0.35, p.z + 3.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSandboxUmbrella(on root: SCNNode) {
        if root.childNode(withName: "htSandboxUmbrella", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxUmbrella"
        let p = WorldCoords3D.place(.lawn)
        let u = GeometryKit3D.sandboxUmbrella()
        u.position = SCNVector3(p.x - 2.3, 0.9, p.z + 2.5)
        group.addChildNode(u)
        root.addChildNode(group)
    }

    private static func addSandboxBase(on root: SCNNode) {
        if root.childNode(withName: "htSandboxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.sandboxBase()
        b.position = SCNVector3(p.x - 1.5, 0.01, p.z + 2.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addSandboxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSandboxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSandboxShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.sandboxShadow()
        sh.position = SCNVector3(p.x - 1.5, 0.005, p.z + 2.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishSandboxMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
