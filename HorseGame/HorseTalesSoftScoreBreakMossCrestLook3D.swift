import SceneKit
import UIKit

/// Soft HT SoftScoreBreakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScoreBreakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGRBlooms(on: root)
        addDGRStems(on: root)
        addDGRLeaves(on: root)
        addDGRBees(on: root)
        addDGRDew(on: root)
        addDGRGrass(on: root)
        addDGRButterfly(on: root)
        addDGRStone(on: root)
        addDGRSoil(on: root)
        addDGRCloth(on: root)
        addDGRBase(on: root)
        addDGRShadow(on: root)
        polishSoftScoreBreakMossCrestMaterials(on: root)
    }

    private static func addDGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScoreBreakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGRStems(on root: SCNNode) {
        if root.childNode(withName: "htDGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScoreBreakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScoreBreakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGRBees(on root: SCNNode) {
        if root.childNode(withName: "htDGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScoreBreakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGRDew(on root: SCNNode) {
        if root.childNode(withName: "htDGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScoreBreakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScoreBreakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScoreBreakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGRStone(on root: SCNNode) {
        if root.childNode(withName: "htDGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScoreBreakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScoreBreakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScoreBreakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGRBase(on root: SCNNode) {
        if root.childNode(withName: "htDGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScoreBreakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScoreBreakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScoreBreakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
