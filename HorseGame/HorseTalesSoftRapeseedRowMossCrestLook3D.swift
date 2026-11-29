import SceneKit
import UIKit

/// Soft HT SoftRapeseedRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRapeseedRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFQBlooms(on: root)
        addAFQStems(on: root)
        addAFQLeaves(on: root)
        addAFQBees(on: root)
        addAFQDew(on: root)
        addAFQGrass(on: root)
        addAFQButterfly(on: root)
        addAFQStone(on: root)
        addAFQSoil(on: root)
        addAFQCloth(on: root)
        addAFQBase(on: root)
        addAFQShadow(on: root)
        polishSoftRapeseedRowMossCrestMaterials(on: root)
    }

    private static func addAFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRapeseedRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFQStems(on root: SCNNode) {
        if root.childNode(withName: "htAFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRapeseedRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRapeseedRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFQBees(on root: SCNNode) {
        if root.childNode(withName: "htAFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRapeseedRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFQDew(on root: SCNNode) {
        if root.childNode(withName: "htAFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRapeseedRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRapeseedRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRapeseedRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFQStone(on root: SCNNode) {
        if root.childNode(withName: "htAFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRapeseedRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRapeseedRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRapeseedRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFQBase(on root: SCNNode) {
        if root.childNode(withName: "htAFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRapeseedRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRapeseedRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRapeseedRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
