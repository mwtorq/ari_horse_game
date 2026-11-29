import SceneKit
import UIKit

/// Soft HT GardenTrowel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGardenTrowelLook3D {

    static func applyAll(on root: SCNNode) {
        addTrowelBlade(on: root)
        addTrowelHandle(on: root)
        addTrowelDirt(on: root)
        addTrowelFork(on: root)
        addTrowelGlove(on: root)
        addTrowelBucket(on: root)
        addTrowelSeedlings(on: root)
        addTrowelMat(on: root)
        addTrowelStones(on: root)
        addTrowelRake(on: root)
        addTrowelBase(on: root)
        addTrowelShadow(on: root)
        polishGardenTrowelMaterials(on: root)
    }

    private static func addTrowelBlade(on root: SCNNode) {
        if root.childNode(withName: "htTrowelBlade", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelBlade"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.gardenTrowelBlade()
        b.position = SCNVector3(p.x - 0.5, 0.1, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTrowelHandle(on root: SCNNode) {
        if root.childNode(withName: "htTrowelHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelHandle"
        let p = WorldCoords3D.place(.gardenPlots)
        let h = GeometryKit3D.gardenTrowelHandle()
        h.position = SCNVector3(p.x - 0.55, 0.15, p.z + 0.4)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addTrowelDirt(on root: SCNNode) {
        if root.childNode(withName: "htTrowelDirt", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelDirt"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.gardenTrowelDirt(index: i)
            d.position = SCNVector3(p.x - 0.6 + Float(i) * 0.08, 0.06, p.z + 0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addTrowelFork(on root: SCNNode) {
        if root.childNode(withName: "htTrowelFork", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelFork"
        let p = WorldCoords3D.place(.gardenPlots)
        let f = GeometryKit3D.gardenTrowelFork()
        f.position = SCNVector3(p.x - 0.35, 0.15, p.z + 0.35)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addTrowelGlove(on root: SCNNode) {
        if root.childNode(withName: "htTrowelGlove", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelGlove"
        let p = WorldCoords3D.place(.gardenPlots)
        let g = GeometryKit3D.gardenTrowelGlove()
        g.position = SCNVector3(p.x - 0.7, 0.08, p.z + 0.4)
        group.addChildNode(g)
        root.addChildNode(group)
    }

    private static func addTrowelBucket(on root: SCNNode) {
        if root.childNode(withName: "htTrowelBucket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelBucket"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.gardenTrowelBucket()
        b.position = SCNVector3(p.x - 0.25, 0.12, p.z + 0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTrowelSeedlings(on root: SCNNode) {
        if root.childNode(withName: "htTrowelSeedlings", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelSeedlings"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.gardenTrowelSeedling(index: i)
            s.position = SCNVector3(p.x - 0.3 + Float(i) * 0.08, 0.22, p.z + 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addTrowelMat(on root: SCNNode) {
        if root.childNode(withName: "htTrowelMat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelMat"
        let p = WorldCoords3D.place(.gardenPlots)
        let m = GeometryKit3D.gardenTrowelMat()
        m.position = SCNVector3(p.x - 0.5, 0.04, p.z + 0.3)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addTrowelStones(on root: SCNNode) {
        if root.childNode(withName: "htTrowelStones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelStones"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.gardenTrowelStone(index: i)
            s.position = SCNVector3(p.x - 0.7 + Float(i) * 0.1, 0.06, p.z + 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addTrowelRake(on root: SCNNode) {
        if root.childNode(withName: "htTrowelRake", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelRake"
        let p = WorldCoords3D.place(.gardenPlots)
        let r = GeometryKit3D.gardenTrowelRake()
        r.position = SCNVector3(p.x - 0.15, 0.25, p.z + 0.4)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addTrowelBase(on root: SCNNode) {
        if root.childNode(withName: "htTrowelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.gardenTrowelBase()
        b.position = SCNVector3(p.x - 0.5, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTrowelShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrowelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrowelShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.gardenTrowelShadow()
        sh.position = SCNVector3(p.x - 0.5, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishGardenTrowelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
