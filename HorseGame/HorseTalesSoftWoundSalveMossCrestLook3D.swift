import SceneKit
import UIKit

/// Soft HT SoftWoundSalveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoundSalveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTFBlooms(on: root)
        addBTFStems(on: root)
        addBTFLeaves(on: root)
        addBTFBees(on: root)
        addBTFDew(on: root)
        addBTFGrass(on: root)
        addBTFButterfly(on: root)
        addBTFStone(on: root)
        addBTFSoil(on: root)
        addBTFCloth(on: root)
        addBTFBase(on: root)
        addBTFShadow(on: root)
        polishSoftWoundSalveMossCrestMaterials(on: root)
    }

    private static func addBTFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoundSalveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTFStems(on root: SCNNode) {
        if root.childNode(withName: "htBTFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoundSalveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoundSalveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTFBees(on root: SCNNode) {
        if root.childNode(withName: "htBTFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoundSalveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTFDew(on root: SCNNode) {
        if root.childNode(withName: "htBTFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoundSalveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoundSalveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoundSalveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTFStone(on root: SCNNode) {
        if root.childNode(withName: "htBTFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoundSalveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoundSalveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoundSalveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTFBase(on root: SCNNode) {
        if root.childNode(withName: "htBTFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoundSalveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoundSalveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoundSalveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
