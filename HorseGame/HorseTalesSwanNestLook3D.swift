import SceneKit
import UIKit

/// Soft HT SwanNest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSwanNestLook3D {

    static func applyAll(on root: SCNNode) {
        addSwnBlooms(on: root)
        addSwnStems(on: root)
        addSwnLeaves(on: root)
        addSwnBees(on: root)
        addSwnDew(on: root)
        addSwnGrass(on: root)
        addSwnButterfly(on: root)
        addSwnStone(on: root)
        addSwnSoil(on: root)
        addSwnCloth(on: root)
        addSwnBase(on: root)
        addSwnShadow(on: root)
        polishSwanNestMaterials(on: root)
    }

    private static func addSwnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.swanNestBloom(index: i)
            b.position = SCNVector3(p.x + 0.95 + Float(i % 4) * 0.12, 0.1, p.z + 0.15 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwnStems(on root: SCNNode) {
        if root.childNode(withName: "htSwnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.swanNestStem(index: i)
            st.position = SCNVector3(p.x + 0.95 + Float(i % 4) * 0.12, 0.05, p.z + 0.15 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.swanNestLeaf(index: i)
            l.position = SCNVector3(p.x + 0.8999999999999999 + Float(i) * 0.12, 0.13, p.z + 0.09999999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwnBees(on root: SCNNode) {
        if root.childNode(withName: "htSwnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.swanNestBee(index: i)
            b.position = SCNVector3(p.x + 1.05 + Float(i) * 0.12, 0.2, p.z + 0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwnDew(on root: SCNNode) {
        if root.childNode(withName: "htSwnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.swanNestDew(index: i)
            d.position = SCNVector3(p.x + 1.0 + Float(i) * 0.08, 0.06, p.z + 0.2)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.swanNestGrass(index: i)
            g.position = SCNVector3(p.x + 0.85 + Float(i) * 0.1, 0.12000000000000001, p.z + 0.04999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.swanNestButterfly(index: i)
            b.position = SCNVector3(p.x + 1.0999999999999999 + Float(i) * 0.2, 0.26, p.z + 0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwnStone(on root: SCNNode) {
        if root.childNode(withName: "htSwnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.swanNestStone(index: i)
            st.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.18, 0.05, p.z + 0.3)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.swanNestSoil()
        so.position = SCNVector3(p.x + 1.0999999999999999, 0.03, p.z + 0.2)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSwnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.swanNestCloth()
        c.position = SCNVector3(p.x + 1.0999999999999999, 0.04, p.z + 0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSwnBase(on root: SCNNode) {
        if root.childNode(withName: "htSwnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.swanNestBase()
        b.position = SCNVector3(p.x + 1.0999999999999999, 0.01, p.z + 0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSwnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwnShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.swanNestShadow()
        sh.position = SCNVector3(p.x + 1.0999999999999999, 0.005, p.z + 0.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSwanNestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
