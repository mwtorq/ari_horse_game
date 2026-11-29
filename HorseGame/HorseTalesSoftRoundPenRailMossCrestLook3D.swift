import SceneKit
import UIKit

/// Soft HT SoftRoundPenRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBLBlooms(on: root)
        addHBLStems(on: root)
        addHBLLeaves(on: root)
        addHBLBees(on: root)
        addHBLDew(on: root)
        addHBLGrass(on: root)
        addHBLButterfly(on: root)
        addHBLStone(on: root)
        addHBLSoil(on: root)
        addHBLCloth(on: root)
        addHBLBase(on: root)
        addHBLShadow(on: root)
        polishSoftRoundPenRailMossCrestMaterials(on: root)
    }

    private static func addHBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBLStems(on root: SCNNode) {
        if root.childNode(withName: "htHBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBLBees(on root: SCNNode) {
        if root.childNode(withName: "htHBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBLDew(on root: SCNNode) {
        if root.childNode(withName: "htHBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBLStone(on root: SCNNode) {
        if root.childNode(withName: "htHBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBLBase(on root: SCNNode) {
        if root.childNode(withName: "htHBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoundPenRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
