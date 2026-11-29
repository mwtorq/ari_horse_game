import SceneKit
import UIKit

/// Soft HT SoftGrainMothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainMothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGQBlooms(on: root)
        addBGQStems(on: root)
        addBGQLeaves(on: root)
        addBGQBees(on: root)
        addBGQDew(on: root)
        addBGQGrass(on: root)
        addBGQButterfly(on: root)
        addBGQStone(on: root)
        addBGQSoil(on: root)
        addBGQCloth(on: root)
        addBGQBase(on: root)
        addBGQShadow(on: root)
        polishSoftGrainMothMossCrestMaterials(on: root)
    }

    private static func addBGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainMothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGQStems(on root: SCNNode) {
        if root.childNode(withName: "htBGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainMothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainMothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGQBees(on root: SCNNode) {
        if root.childNode(withName: "htBGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainMothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGQDew(on root: SCNNode) {
        if root.childNode(withName: "htBGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainMothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainMothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainMothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGQStone(on root: SCNNode) {
        if root.childNode(withName: "htBGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainMothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGQBase(on root: SCNNode) {
        if root.childNode(withName: "htBGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGrainMothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainMothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
