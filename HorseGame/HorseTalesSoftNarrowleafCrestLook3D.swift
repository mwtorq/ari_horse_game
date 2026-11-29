import SceneKit
import UIKit

/// Soft HT SoftNarrowleafCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNarrowleafCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNrxBlooms(on: root)
        addNrxStems(on: root)
        addNrxLeaves(on: root)
        addNrxBees(on: root)
        addNrxDew(on: root)
        addNrxGrass(on: root)
        addNrxButterfly(on: root)
        addNrxStone(on: root)
        addNrxSoil(on: root)
        addNrxCloth(on: root)
        addNrxBase(on: root)
        addNrxShadow(on: root)
        polishSoftNarrowleafCrestMaterials(on: root)
    }

    private static func addNrxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNrxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNarrowleafCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrxStems(on root: SCNNode) {
        if root.childNode(withName: "htNrxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNarrowleafCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNrxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNarrowleafCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNrxBees(on root: SCNNode) {
        if root.childNode(withName: "htNrxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNarrowleafCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrxDew(on root: SCNNode) {
        if root.childNode(withName: "htNrxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNarrowleafCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNrxGrass(on root: SCNNode) {
        if root.childNode(withName: "htNrxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNarrowleafCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNrxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNrxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNarrowleafCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrxStone(on root: SCNNode) {
        if root.childNode(withName: "htNrxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNarrowleafCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrxSoil(on root: SCNNode) {
        if root.childNode(withName: "htNrxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrxCloth(on root: SCNNode) {
        if root.childNode(withName: "htNrxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrxBase(on root: SCNNode) {
        if root.childNode(withName: "htNrxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrxShadow(on root: SCNNode) {
        if root.childNode(withName: "htNrxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNarrowleafCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNarrowleafCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
