import SceneKit
import UIKit

/// Soft HT SoftEvenersSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEvenersSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBQBlooms(on: root)
        addCBQStems(on: root)
        addCBQLeaves(on: root)
        addCBQBees(on: root)
        addCBQDew(on: root)
        addCBQGrass(on: root)
        addCBQButterfly(on: root)
        addCBQStone(on: root)
        addCBQSoil(on: root)
        addCBQCloth(on: root)
        addCBQBase(on: root)
        addCBQShadow(on: root)
        polishSoftEvenersSetMossCrestMaterials(on: root)
    }

    private static func addCBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEvenersSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBQStems(on root: SCNNode) {
        if root.childNode(withName: "htCBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEvenersSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEvenersSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBQBees(on root: SCNNode) {
        if root.childNode(withName: "htCBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEvenersSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBQDew(on root: SCNNode) {
        if root.childNode(withName: "htCBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEvenersSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEvenersSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEvenersSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBQStone(on root: SCNNode) {
        if root.childNode(withName: "htCBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEvenersSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvenersSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvenersSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBQBase(on root: SCNNode) {
        if root.childNode(withName: "htCBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvenersSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEvenersSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEvenersSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
