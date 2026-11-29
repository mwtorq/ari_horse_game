import SceneKit
import UIKit

/// Soft HT FlowerBoxExpand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFlowerBoxExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addFlowerBox(on: root)
        addFlowerSoil(on: root)
        addFlowerBlooms(on: root)
        addFlowerStems(on: root)
        addFlowerLeaves(on: root)
        addFlowerTrellis(on: root)
        addFlowerVines(on: root)
        addFlowerCan(on: root)
        addFlowerLabel(on: root)
        addFlowerBee(on: root)
        addFlowerBase(on: root)
        addFlowerShadow(on: root)
        polishFlowerBoxExpandMaterials(on: root)
    }

    private static func addFlowerBox(on root: SCNNode) {
        if root.childNode(withName: "htFlowerBox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerBox"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.flowerBoxExpandBox()
        b.position = SCNVector3(p.x + 1.0, 0.2, p.z - 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addFlowerSoil(on root: SCNNode) {
        if root.childNode(withName: "htFlowerSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.flowerBoxExpandSoil()
        s.position = SCNVector3(p.x + 1.0, 0.4, p.z - 0.8)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addFlowerBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFlowerBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<7 {
            let f = GeometryKit3D.flowerBoxExpandBloom(index: i)
            f.position = SCNVector3(p.x + 0.5 + Float(i) * 0.16, 0.6, p.z - 0.8)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addFlowerStems(on root: SCNNode) {
        if root.childNode(withName: "htFlowerStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<7 {
            let s = GeometryKit3D.flowerBoxExpandStem(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i) * 0.16, 0.5, p.z - 0.8)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addFlowerLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFlowerLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.flowerBoxExpandLeaf(index: i)
            l.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.48, p.z - 0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addFlowerTrellis(on root: SCNNode) {
        if root.childNode(withName: "htFlowerTrellis", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerTrellis"
        let p = WorldCoords3D.place(.frankGarden)
        let t = GeometryKit3D.flowerBoxExpandTrellis()
        t.position = SCNVector3(p.x + 1.0, 0.7, p.z - 1.05)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addFlowerVines(on root: SCNNode) {
        if root.childNode(withName: "htFlowerVines", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerVines"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let v = GeometryKit3D.flowerBoxExpandVine(index: i)
            v.position = SCNVector3(p.x + 0.6 + Float(i) * 0.25, 0.9, p.z - 1.0)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addFlowerCan(on root: SCNNode) {
        if root.childNode(withName: "htFlowerCan", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerCan"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.flowerBoxExpandCan()
        c.position = SCNVector3(p.x + 1.9, 0.12, p.z - 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addFlowerLabel(on root: SCNNode) {
        if root.childNode(withName: "htFlowerLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerLabel"
        let p = WorldCoords3D.place(.frankGarden)
        let lab = GeometryKit3D.flowerBoxExpandLabel()
        lab.position = SCNVector3(p.x + 1.7, 0.35, p.z - 0.8)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addFlowerBee(on root: SCNNode) {
        if root.childNode(withName: "htFlowerBee", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerBee"
        let p = WorldCoords3D.place(.frankGarden)
        let bee = GeometryKit3D.flowerBoxExpandBee()
        bee.position = SCNVector3(p.x + 1.0, 0.75, p.z - 0.7)
        group.addChildNode(bee)
        root.addChildNode(group)
    }

    private static func addFlowerBase(on root: SCNNode) {
        if root.childNode(withName: "htFlowerBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.flowerBoxExpandBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z - 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addFlowerShadow(on root: SCNNode) {
        if root.childNode(withName: "htFlowerShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlowerShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.flowerBoxExpandShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z - 0.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishFlowerBoxExpandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
