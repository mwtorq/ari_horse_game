import SceneKit
import UIKit

/// Soft HT SoftNorthernBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNorthernBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNbcBlooms(on: root)
        addNbcStems(on: root)
        addNbcLeaves(on: root)
        addNbcBees(on: root)
        addNbcDew(on: root)
        addNbcGrass(on: root)
        addNbcButterfly(on: root)
        addNbcStone(on: root)
        addNbcSoil(on: root)
        addNbcCloth(on: root)
        addNbcBase(on: root)
        addNbcShadow(on: root)
        polishSoftNorthernBlazingCrestMaterials(on: root)
    }

    private static func addNbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNorthernBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbcStems(on root: SCNNode) {
        if root.childNode(withName: "htNbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNorthernBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNorthernBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNbcBees(on root: SCNNode) {
        if root.childNode(withName: "htNbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNorthernBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbcDew(on root: SCNNode) {
        if root.childNode(withName: "htNbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNorthernBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htNbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNorthernBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNorthernBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbcStone(on root: SCNNode) {
        if root.childNode(withName: "htNbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNorthernBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htNbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htNbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbcBase(on root: SCNNode) {
        if root.childNode(withName: "htNbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htNbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNorthernBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNorthernBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
