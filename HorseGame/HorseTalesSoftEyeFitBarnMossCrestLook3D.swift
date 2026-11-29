import SceneKit
import UIKit

/// Soft HT SoftEyeFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFEBlooms(on: root)
        addKFEStems(on: root)
        addKFELeaves(on: root)
        addKFEBees(on: root)
        addKFEDew(on: root)
        addKFEGrass(on: root)
        addKFEButterfly(on: root)
        addKFEStone(on: root)
        addKFESoil(on: root)
        addKFECloth(on: root)
        addKFEBase(on: root)
        addKFEShadow(on: root)
        polishSoftEyeFitBarnMossCrestMaterials(on: root)
    }

    private static func addKFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFEStems(on root: SCNNode) {
        if root.childNode(withName: "htKFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFEBees(on root: SCNNode) {
        if root.childNode(withName: "htKFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFEDew(on root: SCNNode) {
        if root.childNode(withName: "htKFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFEStone(on root: SCNNode) {
        if root.childNode(withName: "htKFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFESoil(on root: SCNNode) {
        if root.childNode(withName: "htKFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFECloth(on root: SCNNode) {
        if root.childNode(withName: "htKFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFEBase(on root: SCNNode) {
        if root.childNode(withName: "htKFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEyeFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
