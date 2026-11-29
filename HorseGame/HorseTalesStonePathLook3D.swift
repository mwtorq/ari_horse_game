import SceneKit
import UIKit

/// Soft HT StonePath accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStonePathLook3D {

    static func applyAll(on root: SCNNode) {
        addPathSlabs(on: root)
        addPathMoss(on: root)
        addPathPebbles(on: root)
        addPathGrass(on: root)
        addPathEdges(on: root)
        addPathFlowers(on: root)
        addPathLantern(on: root)
        addPathBench(on: root)
        addPathLeaves(on: root)
        addPathCloth(on: root)
        addPathBase(on: root)
        addPathShadow(on: root)
        polishStonePathMaterials(on: root)
    }

    private static func addPathSlabs(on root: SCNNode) {
        if root.childNode(withName: "htPathSlabs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathSlabs"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let s = GeometryKit3D.stonePathSlab(index: i)
            s.position = SCNVector3(p.x - 0.3 + Float(i) * 0.35, 0.04, p.z + 0.2 + Float(i % 2) * 0.08)
            s.eulerAngles.y = Float(i) * 0.1
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPathMoss(on root: SCNNode) {
        if root.childNode(withName: "htPathMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathMoss"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let m = GeometryKit3D.stonePathMoss(index: i)
            m.position = SCNVector3(p.x - 0.2 + Float(i) * 0.3, 0.07, p.z + 0.15)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addPathPebbles(on root: SCNNode) {
        if root.childNode(withName: "htPathPebbles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathPebbles"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let pe = GeometryKit3D.stonePathPebble(index: i)
            pe.position = SCNVector3(p.x - 0.25 + Float(i) * 0.25, 0.05, p.z + 0.35)
            group.addChildNode(pe)
        }
        root.addChildNode(group)
    }

    private static func addPathGrass(on root: SCNNode) {
        if root.childNode(withName: "htPathGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.stonePathGrass(index: i)
            g.position = SCNVector3(p.x - 0.35 + Float(i) * 0.3, 0.12, p.z + 0.05)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addPathEdges(on root: SCNNode) {
        if root.childNode(withName: "htPathEdges", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathEdges"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let e = GeometryKit3D.stonePathEdge(index: i)
            e.position = SCNVector3(p.x - 0.4 + Float(i) * 0.4, 0.06, p.z + 0.45)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addPathFlowers(on root: SCNNode) {
        if root.childNode(withName: "htPathFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathFlowers"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let f = GeometryKit3D.stonePathFlower(index: i)
            f.position = SCNVector3(p.x - 0.15 + Float(i) * 0.3, 0.1, p.z + 0.0)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPathLantern(on root: SCNNode) {
        if root.childNode(withName: "htPathLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathLantern"
        let p = WorldCoords3D.place(.lawn)
        let l = GeometryKit3D.stonePathLantern()
        l.position = SCNVector3(p.x + 1.5, 0.25, p.z + 0.3)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addPathBench(on root: SCNNode) {
        if root.childNode(withName: "htPathBench", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathBench"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.stonePathBench()
        b.position = SCNVector3(p.x + 0.8, 0.15, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPathLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPathLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let l = GeometryKit3D.stonePathLeaf(index: i)
            l.position = SCNVector3(p.x + Float(i) * 0.25, 0.06, p.z + 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addPathCloth(on root: SCNNode) {
        if root.childNode(withName: "htPathCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.stonePathCloth()
        c.position = SCNVector3(p.x + 0.5, 0.03, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addPathBase(on root: SCNNode) {
        if root.childNode(withName: "htPathBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.stonePathBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addPathShadow(on root: SCNNode) {
        if root.childNode(withName: "htPathShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPathShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.stonePathShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishStonePathMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
