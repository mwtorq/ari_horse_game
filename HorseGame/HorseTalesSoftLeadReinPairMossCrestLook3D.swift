import SceneKit
import UIKit

/// Soft HT SoftLeadReinPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadReinPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVXBlooms(on: root)
        addBVXStems(on: root)
        addBVXLeaves(on: root)
        addBVXBees(on: root)
        addBVXDew(on: root)
        addBVXGrass(on: root)
        addBVXButterfly(on: root)
        addBVXStone(on: root)
        addBVXSoil(on: root)
        addBVXCloth(on: root)
        addBVXBase(on: root)
        addBVXShadow(on: root)
        polishSoftLeadReinPairMossCrestMaterials(on: root)
    }

    private static func addBVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadReinPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVXStems(on root: SCNNode) {
        if root.childNode(withName: "htBVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadReinPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadReinPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVXBees(on root: SCNNode) {
        if root.childNode(withName: "htBVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadReinPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVXDew(on root: SCNNode) {
        if root.childNode(withName: "htBVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadReinPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadReinPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadReinPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVXStone(on root: SCNNode) {
        if root.childNode(withName: "htBVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadReinPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadReinPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadReinPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVXBase(on root: SCNNode) {
        if root.childNode(withName: "htBVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadReinPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadReinPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadReinPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
