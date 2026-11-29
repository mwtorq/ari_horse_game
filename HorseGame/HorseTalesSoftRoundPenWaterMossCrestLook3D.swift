import SceneKit
import UIKit

/// Soft HT SoftRoundPenWaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenWaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCLBlooms(on: root)
        addHCLStems(on: root)
        addHCLLeaves(on: root)
        addHCLBees(on: root)
        addHCLDew(on: root)
        addHCLGrass(on: root)
        addHCLButterfly(on: root)
        addHCLStone(on: root)
        addHCLSoil(on: root)
        addHCLCloth(on: root)
        addHCLBase(on: root)
        addHCLShadow(on: root)
        polishSoftRoundPenWaterMossCrestMaterials(on: root)
    }

    private static func addHCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenWaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCLStems(on root: SCNNode) {
        if root.childNode(withName: "htHCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenWaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenWaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCLBees(on root: SCNNode) {
        if root.childNode(withName: "htHCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenWaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCLDew(on root: SCNNode) {
        if root.childNode(withName: "htHCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenWaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenWaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenWaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCLStone(on root: SCNNode) {
        if root.childNode(withName: "htHCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenWaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenWaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenWaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCLBase(on root: SCNNode) {
        if root.childNode(withName: "htHCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenWaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRoundPenWaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenWaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
