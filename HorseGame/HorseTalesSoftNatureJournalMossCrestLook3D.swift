import SceneKit
import UIKit

/// Soft HT SoftNatureJournalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNatureJournalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSXBlooms(on: root)
        addDSXStems(on: root)
        addDSXLeaves(on: root)
        addDSXBees(on: root)
        addDSXDew(on: root)
        addDSXGrass(on: root)
        addDSXButterfly(on: root)
        addDSXStone(on: root)
        addDSXSoil(on: root)
        addDSXCloth(on: root)
        addDSXBase(on: root)
        addDSXShadow(on: root)
        polishSoftNatureJournalMossCrestMaterials(on: root)
    }

    private static func addDSXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNatureJournalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSXStems(on root: SCNNode) {
        if root.childNode(withName: "htDSXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNatureJournalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNatureJournalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSXBees(on root: SCNNode) {
        if root.childNode(withName: "htDSXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNatureJournalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSXDew(on root: SCNNode) {
        if root.childNode(withName: "htDSXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNatureJournalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNatureJournalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNatureJournalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSXStone(on root: SCNNode) {
        if root.childNode(withName: "htDSXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNatureJournalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNatureJournalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNatureJournalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSXBase(on root: SCNNode) {
        if root.childNode(withName: "htDSXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNatureJournalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNatureJournalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNatureJournalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
