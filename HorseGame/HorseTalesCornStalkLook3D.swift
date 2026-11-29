import SceneKit
import UIKit

/// Soft HT CornStalk accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCornStalkLook3D {

    static func applyAll(on root: SCNNode) {
        addCornStems(on: root)
        addCornLeaves(on: root)
        addCornEars(on: root)
        addCornHusks(on: root)
        addCornTassel(on: root)
        addCornScare(on: root)
        addCornFence(on: root)
        addCornCrate(on: root)
        addCornSoil(on: root)
        addCornSign(on: root)
        addCornBase(on: root)
        addCornShadow(on: root)
        polishCornStalkMaterials(on: root)
    }

    private static func addCornStems(on root: SCNNode) {
        if root.childNode(withName: "htCornStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.cornStalkStem(index: i)
            s.position = SCNVector3(p.x + Float(i % 4) * 0.35 - 0.5, 0.7, p.z + 1.0 + Float(i / 4) * 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCornLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCornLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<10 {
            let l = GeometryKit3D.cornStalkLeaf(index: i)
            l.position = SCNVector3(p.x + Float(i % 5) * 0.3 - 0.6, 0.8, p.z + 1.0 + Float(i / 5) * 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addCornEars(on root: SCNNode) {
        if root.childNode(withName: "htCornEars", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornEars"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<6 {
            let e = GeometryKit3D.cornStalkEar(index: i)
            e.position = SCNVector3(p.x + Float(i % 3) * 0.4 - 0.4, 0.9, p.z + 1.05 + Float(i / 3) * 0.35)
            e.eulerAngles.z = 0.3
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addCornHusks(on root: SCNNode) {
        if root.childNode(withName: "htCornHusks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornHusks"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let h = GeometryKit3D.cornStalkHusk(index: i)
            h.position = SCNVector3(p.x + Float(i) * 0.35 - 0.5, 0.95, p.z + 1.1)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addCornTassel(on root: SCNNode) {
        if root.childNode(withName: "htCornTassel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornTassel"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let t = GeometryKit3D.cornStalkTassel()
            t.position = SCNVector3(p.x + Float(i) * 0.35 - 0.5, 1.5, p.z + 1.0)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addCornScare(on root: SCNNode) {
        if root.childNode(withName: "htCornScare", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornScare"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.cornStalkScare()
        s.position = SCNVector3(p.x + 1.0, 0.75, p.z + 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCornFence(on root: SCNNode) {
        if root.childNode(withName: "htCornFence", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornFence"
        let p = WorldCoords3D.place(.gardenPlots)
        let f = GeometryKit3D.cornStalkFence()
        f.position = SCNVector3(p.x, 0.4, p.z + 0.6)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCornCrate(on root: SCNNode) {
        if root.childNode(withName: "htCornCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornCrate"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.cornStalkCrate()
        c.position = SCNVector3(p.x - 0.8, 0.15, p.z + 0.8)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCornSoil(on root: SCNNode) {
        if root.childNode(withName: "htCornSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.cornStalkSoil()
        s.position = SCNVector3(p.x, 0.03, p.z + 1.1)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCornSign(on root: SCNNode) {
        if root.childNode(withName: "htCornSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornSign"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.cornStalkSign()
        s.position = SCNVector3(p.x + 1.0, 1.4, p.z + 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCornBase(on root: SCNNode) {
        if root.childNode(withName: "htCornBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.cornStalkBase()
        b.position = SCNVector3(p.x, 0.01, p.z + 1.1)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCornShadow(on root: SCNNode) {
        if root.childNode(withName: "htCornShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCornShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.cornStalkShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z + 1.1)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCornStalkMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
