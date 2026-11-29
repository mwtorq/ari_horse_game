import SceneKit
import UIKit

/// Soft HT TreeHouseExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTreeHouseExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addTreeCabin(on: root)
        addTreeRoof(on: root)
        addTreeLadder(on: root)
        addTreePlatform(on: root)
        addTreeRails(on: root)
        addTreeWindow(on: root)
        addTreeRope(on: root)
        addTreeTrunk(on: root)
        addTreeCanopy(on: root)
        addTreeLantern(on: root)
        addTreeBase(on: root)
        addTreeShadow(on: root)
        polishTreeHouseExpandMaterials(on: root)
    }

    private static func addTreeCabin(on root: SCNNode) {
        if root.childNode(withName: "htTreeCabin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeCabin"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.treeHouseCabin()
        c.position = SCNVector3(p.x - 2.0, 2.2, p.z + 1.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTreeRoof(on root: SCNNode) {
        if root.childNode(withName: "htTreeRoof", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeRoof"
        let p = WorldCoords3D.place(.forest)
        let r = GeometryKit3D.treeHouseRoof()
        r.position = SCNVector3(p.x - 2.0, 2.85, p.z + 1.0)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addTreeLadder(on root: SCNNode) {
        if root.childNode(withName: "htTreeLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeLadder"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.treeHouseLadder()
        l.position = SCNVector3(p.x - 1.3, 1.0, p.z + 1.5)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addTreePlatform(on root: SCNNode) {
        if root.childNode(withName: "htTreePlatform", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreePlatform"
        let p = WorldCoords3D.place(.forest)
        let p2 = GeometryKit3D.treeHousePlatform()
        p2.position = SCNVector3(p.x - 2.0, 1.7, p.z + 1.0)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addTreeRails(on root: SCNNode) {
        if root.childNode(withName: "htTreeRails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeRails"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let r = GeometryKit3D.treeHouseRail(index: i)
            r.position = SCNVector3(p.x - 2.0, 1.95, p.z + 0.4 + Float(i) * 0.4)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addTreeWindow(on root: SCNNode) {
        if root.childNode(withName: "htTreeWindow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeWindow"
        let p = WorldCoords3D.place(.forest)
        let w = GeometryKit3D.treeHouseWindow()
        w.position = SCNVector3(p.x - 1.3, 2.3, p.z + 1.0)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addTreeRope(on root: SCNNode) {
        if root.childNode(withName: "htTreeRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeRope"
        let p = WorldCoords3D.place(.forest)
        let r = GeometryKit3D.treeHouseRope()
        r.position = SCNVector3(p.x - 2.5, 1.5, p.z + 1.4)
        group.addChildNode(r)
        root.addChildNode(group)
    }

    private static func addTreeTrunk(on root: SCNNode) {
        if root.childNode(withName: "htTreeTrunk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeTrunk"
        let p = WorldCoords3D.place(.forest)
        let t = GeometryKit3D.treeHouseTrunk()
        t.position = SCNVector3(p.x - 2.0, 1.25, p.z + 1.0)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addTreeCanopy(on root: SCNNode) {
        if root.childNode(withName: "htTreeCanopy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeCanopy"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let l = GeometryKit3D.treeHouseLeaf(index: i)
            let a = Float(i) * (.pi / 2)
            l.position = SCNVector3(p.x - 2.0 + cos(a) * 0.5, 3.3, p.z + 1.0 + sin(a) * 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addTreeLantern(on root: SCNNode) {
        if root.childNode(withName: "htTreeLantern", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeLantern"
        let p = WorldCoords3D.place(.forest)
        let l = GeometryKit3D.treeHouseLantern()
        l.position = SCNVector3(p.x - 1.5, 2.0, p.z + 1.4)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addTreeBase(on root: SCNNode) {
        if root.childNode(withName: "htTreeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.treeHouseBase()
        b.position = SCNVector3(p.x - 2.0, 0.02, p.z + 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTreeShadow(on root: SCNNode) {
        if root.childNode(withName: "htTreeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTreeShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.treeHouseShadow()
        sh.position = SCNVector3(p.x - 2.0, 0.005, p.z + 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishTreeHouseExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
