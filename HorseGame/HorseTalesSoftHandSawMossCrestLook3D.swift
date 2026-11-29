import SceneKit
import UIKit

/// Soft HT SoftHandSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCQBlooms(on: root)
        addDCQStems(on: root)
        addDCQLeaves(on: root)
        addDCQBees(on: root)
        addDCQDew(on: root)
        addDCQGrass(on: root)
        addDCQButterfly(on: root)
        addDCQStone(on: root)
        addDCQSoil(on: root)
        addDCQCloth(on: root)
        addDCQBase(on: root)
        addDCQShadow(on: root)
        polishSoftHandSawMossCrestMaterials(on: root)
    }

    private static func addDCQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCQStems(on root: SCNNode) {
        if root.childNode(withName: "htDCQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCQBees(on root: SCNNode) {
        if root.childNode(withName: "htDCQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCQDew(on root: SCNNode) {
        if root.childNode(withName: "htDCQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCQStone(on root: SCNNode) {
        if root.childNode(withName: "htDCQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHandSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHandSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCQBase(on root: SCNNode) {
        if root.childNode(withName: "htDCQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHandSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHandSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
