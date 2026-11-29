import SceneKit
import UIKit

/// Soft HT SandCastle accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSandCastleLook3D {

    static func applyAll(on root: SCNNode) {
        addCastleKeep(on: root)
        addCastleTowers(on: root)
        addCastleMoat(on: root)
        addCastleFlag(on: root)
        addCastleShells(on: root)
        addCastleBucket(on: root)
        addCastleShovel(on: root)
        addCastleRamparts(on: root)
        addCastleBridge(on: root)
        addCastleCloth(on: root)
        addCastleBase(on: root)
        addCastleShadow(on: root)
        polishSandCastleMaterials(on: root)
    }

    private static func addCastleKeep(on root: SCNNode) {
        if root.childNode(withName: "htCastleKeep", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleKeep"
        let p = WorldCoords3D.place(.beach)
        let k = GeometryKit3D.sandCastleKeep()
        k.position = SCNVector3(p.x + 0.5, 0.25, p.z + 0.4)
        group.addChildNode(k)
        root.addChildNode(group)
    }

    private static func addCastleTowers(on root: SCNNode) {
        if root.childNode(withName: "htCastleTowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleTowers"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let t = GeometryKit3D.sandCastleTower(index: i)
            let a = Float(i) * 1.57
            t.position = SCNVector3(p.x + 0.5 + cos(a) * 0.25, 0.25, p.z + 0.4 + sin(a) * 0.25)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addCastleMoat(on root: SCNNode) {
        if root.childNode(withName: "htCastleMoat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleMoat"
        let p = WorldCoords3D.place(.beach)
        let m = GeometryKit3D.sandCastleMoat()
        m.position = SCNVector3(p.x + 0.5, 0.04, p.z + 0.4)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addCastleFlag(on root: SCNNode) {
        if root.childNode(withName: "htCastleFlag", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleFlag"
        let p = WorldCoords3D.place(.beach)
        let f = GeometryKit3D.sandCastleFlag()
        f.position = SCNVector3(p.x + 0.5, 0.5, p.z + 0.4)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCastleShells(on root: SCNNode) {
        if root.childNode(withName: "htCastleShells", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleShells"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let s = GeometryKit3D.sandCastleShell(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i) * 0.1, 0.08, p.z + 0.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCastleBucket(on root: SCNNode) {
        if root.childNode(withName: "htCastleBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleBucket"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.sandCastleBucket()
        b.position = SCNVector3(p.x + 0.85, 0.1, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCastleShovel(on root: SCNNode) {
        if root.childNode(withName: "htCastleShovel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleShovel"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.sandCastleShovel()
        s.position = SCNVector3(p.x + 0.9, 0.18, p.z + 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCastleRamparts(on root: SCNNode) {
        if root.childNode(withName: "htCastleRamparts", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleRamparts"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let r = GeometryKit3D.sandCastleRampart(index: i)
            r.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.4, p.z + 0.4)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addCastleBridge(on root: SCNNode) {
        if root.childNode(withName: "htCastleBridge", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleBridge"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.sandCastleBridge()
        b.position = SCNVector3(p.x + 0.5, 0.08, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCastleCloth(on root: SCNNode) {
        if root.childNode(withName: "htCastleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.sandCastleCloth()
        c.position = SCNVector3(p.x + 0.5, 0.04, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCastleBase(on root: SCNNode) {
        if root.childNode(withName: "htCastleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.sandCastleBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCastleShadow(on root: SCNNode) {
        if root.childNode(withName: "htCastleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCastleShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.sandCastleShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishSandCastleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
