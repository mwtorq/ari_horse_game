import SceneKit
import UIKit

/// Soft HT SoftCreminiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreminiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrgBlooms(on: root)
        addCrgStems(on: root)
        addCrgLeaves(on: root)
        addCrgBees(on: root)
        addCrgDew(on: root)
        addCrgGrass(on: root)
        addCrgButterfly(on: root)
        addCrgStone(on: root)
        addCrgSoil(on: root)
        addCrgCloth(on: root)
        addCrgBase(on: root)
        addCrgShadow(on: root)
        polishSoftCreminiCrestMaterials(on: root)
    }

    private static func addCrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreminiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrgStems(on root: SCNNode) {
        if root.childNode(withName: "htCrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreminiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreminiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrgBees(on root: SCNNode) {
        if root.childNode(withName: "htCrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreminiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrgDew(on root: SCNNode) {
        if root.childNode(withName: "htCrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreminiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreminiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreminiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrgStone(on root: SCNNode) {
        if root.childNode(withName: "htCrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreminiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreminiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreminiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrgBase(on root: SCNNode) {
        if root.childNode(withName: "htCrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreminiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrgShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCreminiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreminiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
