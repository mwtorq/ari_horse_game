import SceneKit
import UIKit

/// Soft HT SoftGrainLadderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainLadderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUSBlooms(on: root)
        addGUSStems(on: root)
        addGUSLeaves(on: root)
        addGUSBees(on: root)
        addGUSDew(on: root)
        addGUSGrass(on: root)
        addGUSButterfly(on: root)
        addGUSStone(on: root)
        addGUSSoil(on: root)
        addGUSCloth(on: root)
        addGUSBase(on: root)
        addGUSShadow(on: root)
        polishSoftGrainLadderMossCrestMaterials(on: root)
    }

    private static func addGUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainLadderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUSStems(on root: SCNNode) {
        if root.childNode(withName: "htGUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainLadderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainLadderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUSBees(on root: SCNNode) {
        if root.childNode(withName: "htGUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainLadderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUSDew(on root: SCNNode) {
        if root.childNode(withName: "htGUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainLadderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainLadderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainLadderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUSStone(on root: SCNNode) {
        if root.childNode(withName: "htGUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainLadderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLadderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLadderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUSBase(on root: SCNNode) {
        if root.childNode(withName: "htGUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLadderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGrainLadderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainLadderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
