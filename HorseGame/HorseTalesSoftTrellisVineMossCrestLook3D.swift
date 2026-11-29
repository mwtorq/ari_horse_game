import SceneKit
import UIKit

/// Soft HT SoftTrellisVineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrellisVineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNwiBlooms(on: root)
        addNwiStems(on: root)
        addNwiLeaves(on: root)
        addNwiBees(on: root)
        addNwiDew(on: root)
        addNwiGrass(on: root)
        addNwiButterfly(on: root)
        addNwiStone(on: root)
        addNwiSoil(on: root)
        addNwiCloth(on: root)
        addNwiBase(on: root)
        addNwiShadow(on: root)
        polishSoftTrellisVineMossCrestMaterials(on: root)
    }

    private static func addNwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrellisVineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwiStems(on root: SCNNode) {
        if root.childNode(withName: "htNwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrellisVineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrellisVineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNwiBees(on root: SCNNode) {
        if root.childNode(withName: "htNwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrellisVineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwiDew(on root: SCNNode) {
        if root.childNode(withName: "htNwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrellisVineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htNwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrellisVineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrellisVineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwiStone(on root: SCNNode) {
        if root.childNode(withName: "htNwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrellisVineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htNwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrellisVineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htNwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrellisVineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwiBase(on root: SCNNode) {
        if root.childNode(withName: "htNwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrellisVineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htNwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrellisVineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrellisVineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
