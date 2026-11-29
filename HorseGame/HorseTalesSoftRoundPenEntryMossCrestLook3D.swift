import SceneKit
import UIKit

/// Soft HT SoftRoundPenEntryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenEntryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBQBlooms(on: root)
        addHBQStems(on: root)
        addHBQLeaves(on: root)
        addHBQBees(on: root)
        addHBQDew(on: root)
        addHBQGrass(on: root)
        addHBQButterfly(on: root)
        addHBQStone(on: root)
        addHBQSoil(on: root)
        addHBQCloth(on: root)
        addHBQBase(on: root)
        addHBQShadow(on: root)
        polishSoftRoundPenEntryMossCrestMaterials(on: root)
    }

    private static func addHBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenEntryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBQStems(on root: SCNNode) {
        if root.childNode(withName: "htHBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenEntryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenEntryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBQBees(on root: SCNNode) {
        if root.childNode(withName: "htHBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenEntryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBQDew(on root: SCNNode) {
        if root.childNode(withName: "htHBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenEntryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenEntryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenEntryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBQStone(on root: SCNNode) {
        if root.childNode(withName: "htHBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenEntryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenEntryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenEntryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBQBase(on root: SCNNode) {
        if root.childNode(withName: "htHBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenEntryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundPenEntryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenEntryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
