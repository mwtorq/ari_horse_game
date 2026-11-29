import SceneKit
import UIKit

/// Soft HT FireflyNest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFireflyNestLook3D {

    static func applyAll(on root: SCNNode) {
        addFinBlooms(on: root)
        addFinStems(on: root)
        addFinLeaves(on: root)
        addFinBees(on: root)
        addFinDew(on: root)
        addFinGrass(on: root)
        addFinButterfly(on: root)
        addFinStone(on: root)
        addFinSoil(on: root)
        addFinCloth(on: root)
        addFinBase(on: root)
        addFinShadow(on: root)
        polishFireflyNestMaterials(on: root)
    }

    private static func addFinBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFinBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.fireflyNestBloom(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.12, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFinStems(on root: SCNNode) {
        if root.childNode(withName: "htFinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.fireflyNestStem(index: i)
            s.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.05, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addFinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.fireflyNestLeaf(index: i)
            l.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.15, p.z + -0.6000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFinBees(on root: SCNNode) {
        if root.childNode(withName: "htFinBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.fireflyNestBee(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.12, 0.28, p.z + -0.45000000000000007)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFinDew(on root: SCNNode) {
        if root.childNode(withName: "htFinDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.fireflyNestDew(index: i)
            d.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.08, 0.1, p.z + -0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFinGrass(on root: SCNNode) {
        if root.childNode(withName: "htFinGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.fireflyNestGrass(index: i)
            g.position = SCNVector3(p.x + 0.8 + Float(i) * 0.1, 0.13999999999999999, p.z + -0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFinButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFinButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.fireflyNestButterfly(index: i)
            b.position = SCNVector3(p.x + 1.05 + Float(i) * 0.2, 0.34, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFinStone(on root: SCNNode) {
        if root.childNode(withName: "htFinStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.fireflyNestStone(index: i)
            st.position = SCNVector3(p.x + 0.75 + Float(i) * 0.18, 0.05, p.z + -0.4)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFinSoil(on root: SCNNode) {
        if root.childNode(withName: "htFinSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.fireflyNestSoil()
        so.position = SCNVector3(p.x + 1.05, 0.03, p.z + -0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFinCloth(on root: SCNNode) {
        if root.childNode(withName: "htFinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.fireflyNestCloth()
        c.position = SCNVector3(p.x + 1.05, 0.04, p.z + -0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFinBase(on root: SCNNode) {
        if root.childNode(withName: "htFinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.fireflyNestBase()
        b.position = SCNVector3(p.x + 1.05, 0.01, p.z + -0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFinShadow(on root: SCNNode) {
        if root.childNode(withName: "htFinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFinShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.fireflyNestShadow()
        sh.position = SCNVector3(p.x + 1.05, 0.005, p.z + -0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFireflyNestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
