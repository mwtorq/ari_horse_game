import SceneKit
import UIKit

/// Soft HT SoftMooringRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMooringRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmxBlooms(on: root)
        addFmxStems(on: root)
        addFmxLeaves(on: root)
        addFmxBees(on: root)
        addFmxDew(on: root)
        addFmxGrass(on: root)
        addFmxButterfly(on: root)
        addFmxStone(on: root)
        addFmxSoil(on: root)
        addFmxCloth(on: root)
        addFmxBase(on: root)
        addFmxShadow(on: root)
        polishSoftMooringRingMossCrestMaterials(on: root)
    }

    private static func addFmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMooringRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmxStems(on root: SCNNode) {
        if root.childNode(withName: "htFmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMooringRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMooringRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmxBees(on root: SCNNode) {
        if root.childNode(withName: "htFmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMooringRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmxDew(on root: SCNNode) {
        if root.childNode(withName: "htFmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMooringRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMooringRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMooringRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmxStone(on root: SCNNode) {
        if root.childNode(withName: "htFmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMooringRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMooringRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMooringRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmxBase(on root: SCNNode) {
        if root.childNode(withName: "htFmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMooringRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMooringRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMooringRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
