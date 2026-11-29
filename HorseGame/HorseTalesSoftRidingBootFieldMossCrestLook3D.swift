import SceneKit
import UIKit

/// Soft HT SoftRidingBootFieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidingBootFieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKQBlooms(on: root)
        addFKQStems(on: root)
        addFKQLeaves(on: root)
        addFKQBees(on: root)
        addFKQDew(on: root)
        addFKQGrass(on: root)
        addFKQButterfly(on: root)
        addFKQStone(on: root)
        addFKQSoil(on: root)
        addFKQCloth(on: root)
        addFKQBase(on: root)
        addFKQShadow(on: root)
        polishSoftRidingBootFieldMossCrestMaterials(on: root)
    }

    private static func addFKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidingBootFieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKQStems(on root: SCNNode) {
        if root.childNode(withName: "htFKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidingBootFieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidingBootFieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKQBees(on root: SCNNode) {
        if root.childNode(withName: "htFKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidingBootFieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKQDew(on root: SCNNode) {
        if root.childNode(withName: "htFKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidingBootFieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidingBootFieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidingBootFieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKQStone(on root: SCNNode) {
        if root.childNode(withName: "htFKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidingBootFieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRidingBootFieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRidingBootFieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKQBase(on root: SCNNode) {
        if root.childNode(withName: "htFKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRidingBootFieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRidingBootFieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidingBootFieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
