import SceneKit
import UIKit

/// Soft HT SoftFloodplainBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFloodplainBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARBBlooms(on: root)
        addARBStems(on: root)
        addARBLeaves(on: root)
        addARBBees(on: root)
        addARBDew(on: root)
        addARBGrass(on: root)
        addARBButterfly(on: root)
        addARBStone(on: root)
        addARBSoil(on: root)
        addARBCloth(on: root)
        addARBBase(on: root)
        addARBShadow(on: root)
        polishSoftFloodplainBedMossCrestMaterials(on: root)
    }

    private static func addARBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFloodplainBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARBStems(on root: SCNNode) {
        if root.childNode(withName: "htARBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFloodplainBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFloodplainBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARBBees(on root: SCNNode) {
        if root.childNode(withName: "htARBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFloodplainBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARBDew(on root: SCNNode) {
        if root.childNode(withName: "htARBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFloodplainBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARBGrass(on root: SCNNode) {
        if root.childNode(withName: "htARBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFloodplainBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFloodplainBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARBStone(on root: SCNNode) {
        if root.childNode(withName: "htARBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFloodplainBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARBSoil(on root: SCNNode) {
        if root.childNode(withName: "htARBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFloodplainBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARBCloth(on root: SCNNode) {
        if root.childNode(withName: "htARBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFloodplainBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARBBase(on root: SCNNode) {
        if root.childNode(withName: "htARBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFloodplainBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARBShadow(on root: SCNNode) {
        if root.childNode(withName: "htARBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFloodplainBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFloodplainBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
