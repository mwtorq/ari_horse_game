import SceneKit
import UIKit

/// Soft HT SoftFulleredShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFulleredShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGQBlooms(on: root)
        addCGQStems(on: root)
        addCGQLeaves(on: root)
        addCGQBees(on: root)
        addCGQDew(on: root)
        addCGQGrass(on: root)
        addCGQButterfly(on: root)
        addCGQStone(on: root)
        addCGQSoil(on: root)
        addCGQCloth(on: root)
        addCGQBase(on: root)
        addCGQShadow(on: root)
        polishSoftFulleredShoeMossCrestMaterials(on: root)
    }

    private static func addCGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFulleredShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGQStems(on root: SCNNode) {
        if root.childNode(withName: "htCGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFulleredShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFulleredShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGQBees(on root: SCNNode) {
        if root.childNode(withName: "htCGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFulleredShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGQDew(on root: SCNNode) {
        if root.childNode(withName: "htCGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFulleredShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFulleredShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFulleredShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGQStone(on root: SCNNode) {
        if root.childNode(withName: "htCGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFulleredShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFulleredShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFulleredShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGQBase(on root: SCNNode) {
        if root.childNode(withName: "htCGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFulleredShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFulleredShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFulleredShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
