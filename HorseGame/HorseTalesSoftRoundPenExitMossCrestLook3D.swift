import SceneKit
import UIKit

/// Soft HT SoftRoundPenExitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenExitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBRBlooms(on: root)
        addHBRStems(on: root)
        addHBRLeaves(on: root)
        addHBRBees(on: root)
        addHBRDew(on: root)
        addHBRGrass(on: root)
        addHBRButterfly(on: root)
        addHBRStone(on: root)
        addHBRSoil(on: root)
        addHBRCloth(on: root)
        addHBRBase(on: root)
        addHBRShadow(on: root)
        polishSoftRoundPenExitMossCrestMaterials(on: root)
    }

    private static func addHBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenExitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBRStems(on root: SCNNode) {
        if root.childNode(withName: "htHBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenExitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenExitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBRBees(on root: SCNNode) {
        if root.childNode(withName: "htHBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenExitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBRDew(on root: SCNNode) {
        if root.childNode(withName: "htHBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenExitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenExitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenExitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBRStone(on root: SCNNode) {
        if root.childNode(withName: "htHBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenExitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenExitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenExitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBRBase(on root: SCNNode) {
        if root.childNode(withName: "htHBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenExitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenExitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenExitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
