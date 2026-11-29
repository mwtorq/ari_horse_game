import SceneKit
import UIKit

/// Soft HT SoftRiceBranMashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiceBranMashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPQBlooms(on: root)
        addFPQStems(on: root)
        addFPQLeaves(on: root)
        addFPQBees(on: root)
        addFPQDew(on: root)
        addFPQGrass(on: root)
        addFPQButterfly(on: root)
        addFPQStone(on: root)
        addFPQSoil(on: root)
        addFPQCloth(on: root)
        addFPQBase(on: root)
        addFPQShadow(on: root)
        polishSoftRiceBranMashMossCrestMaterials(on: root)
    }

    private static func addFPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiceBranMashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPQStems(on root: SCNNode) {
        if root.childNode(withName: "htFPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiceBranMashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiceBranMashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPQBees(on root: SCNNode) {
        if root.childNode(withName: "htFPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiceBranMashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPQDew(on root: SCNNode) {
        if root.childNode(withName: "htFPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiceBranMashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiceBranMashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiceBranMashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPQStone(on root: SCNNode) {
        if root.childNode(withName: "htFPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiceBranMashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiceBranMashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiceBranMashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPQBase(on root: SCNNode) {
        if root.childNode(withName: "htFPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiceBranMashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRiceBranMashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiceBranMashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
