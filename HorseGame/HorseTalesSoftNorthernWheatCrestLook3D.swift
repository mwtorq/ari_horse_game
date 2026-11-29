import SceneKit
import UIKit

/// Soft HT SoftNorthernWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNorthernWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNwwBlooms(on: root)
        addNwwStems(on: root)
        addNwwLeaves(on: root)
        addNwwBees(on: root)
        addNwwDew(on: root)
        addNwwGrass(on: root)
        addNwwButterfly(on: root)
        addNwwStone(on: root)
        addNwwSoil(on: root)
        addNwwCloth(on: root)
        addNwwBase(on: root)
        addNwwShadow(on: root)
        polishSoftNorthernWheatCrestMaterials(on: root)
    }

    private static func addNwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNorthernWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwwStems(on root: SCNNode) {
        if root.childNode(withName: "htNwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNorthernWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNorthernWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNwwBees(on root: SCNNode) {
        if root.childNode(withName: "htNwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNorthernWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwwDew(on root: SCNNode) {
        if root.childNode(withName: "htNwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNorthernWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htNwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNorthernWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNorthernWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwwStone(on root: SCNNode) {
        if root.childNode(withName: "htNwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNorthernWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htNwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htNwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwwBase(on root: SCNNode) {
        if root.childNode(withName: "htNwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htNwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNorthernWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
