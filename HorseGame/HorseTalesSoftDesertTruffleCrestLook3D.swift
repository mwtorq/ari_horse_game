import SceneKit
import UIKit

/// Soft HT SoftDesertTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDesertTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDtsBlooms(on: root)
        addDtsStems(on: root)
        addDtsLeaves(on: root)
        addDtsBees(on: root)
        addDtsDew(on: root)
        addDtsGrass(on: root)
        addDtsButterfly(on: root)
        addDtsStone(on: root)
        addDtsSoil(on: root)
        addDtsCloth(on: root)
        addDtsBase(on: root)
        addDtsShadow(on: root)
        polishSoftDesertTruffleCrestMaterials(on: root)
    }

    private static func addDtsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDtsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDesertTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtsStems(on root: SCNNode) {
        if root.childNode(withName: "htDtsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDesertTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDtsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDesertTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDtsBees(on root: SCNNode) {
        if root.childNode(withName: "htDtsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDesertTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtsDew(on root: SCNNode) {
        if root.childNode(withName: "htDtsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDesertTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDtsGrass(on root: SCNNode) {
        if root.childNode(withName: "htDtsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDesertTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDtsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDtsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDesertTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtsStone(on root: SCNNode) {
        if root.childNode(withName: "htDtsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDesertTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtsSoil(on root: SCNNode) {
        if root.childNode(withName: "htDtsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDesertTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtsCloth(on root: SCNNode) {
        if root.childNode(withName: "htDtsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDesertTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtsBase(on root: SCNNode) {
        if root.childNode(withName: "htDtsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDesertTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtsShadow(on root: SCNNode) {
        if root.childNode(withName: "htDtsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtsShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDesertTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDesertTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
