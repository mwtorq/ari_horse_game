import SceneKit
import UIKit

/// Soft HT SoftGrainTarpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainTarpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUQBlooms(on: root)
        addGUQStems(on: root)
        addGUQLeaves(on: root)
        addGUQBees(on: root)
        addGUQDew(on: root)
        addGUQGrass(on: root)
        addGUQButterfly(on: root)
        addGUQStone(on: root)
        addGUQSoil(on: root)
        addGUQCloth(on: root)
        addGUQBase(on: root)
        addGUQShadow(on: root)
        polishSoftGrainTarpMossCrestMaterials(on: root)
    }

    private static func addGUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainTarpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUQStems(on root: SCNNode) {
        if root.childNode(withName: "htGUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainTarpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainTarpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUQBees(on root: SCNNode) {
        if root.childNode(withName: "htGUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainTarpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUQDew(on root: SCNNode) {
        if root.childNode(withName: "htGUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainTarpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainTarpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainTarpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUQStone(on root: SCNNode) {
        if root.childNode(withName: "htGUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainTarpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainTarpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainTarpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUQBase(on root: SCNNode) {
        if root.childNode(withName: "htGUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainTarpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainTarpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainTarpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
