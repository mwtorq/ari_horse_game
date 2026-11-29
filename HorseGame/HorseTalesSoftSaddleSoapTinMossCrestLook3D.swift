import SceneKit
import UIKit

/// Soft HT SoftSaddleSoapTinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSoapTinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFEBlooms(on: root)
        addBFEStems(on: root)
        addBFELeaves(on: root)
        addBFEBees(on: root)
        addBFEDew(on: root)
        addBFEGrass(on: root)
        addBFEButterfly(on: root)
        addBFEStone(on: root)
        addBFESoil(on: root)
        addBFECloth(on: root)
        addBFEBase(on: root)
        addBFEShadow(on: root)
        polishSoftSaddleSoapTinMossCrestMaterials(on: root)
    }

    private static func addBFEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSoapTinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFEStems(on root: SCNNode) {
        if root.childNode(withName: "htBFEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSoapTinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSoapTinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFEBees(on root: SCNNode) {
        if root.childNode(withName: "htBFEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSoapTinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFEDew(on root: SCNNode) {
        if root.childNode(withName: "htBFEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSoapTinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSoapTinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSoapTinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFEStone(on root: SCNNode) {
        if root.childNode(withName: "htBFEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSoapTinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFESoil(on root: SCNNode) {
        if root.childNode(withName: "htBFESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSoapTinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFECloth(on root: SCNNode) {
        if root.childNode(withName: "htBFECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSoapTinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFEBase(on root: SCNNode) {
        if root.childNode(withName: "htBFEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSoapTinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleSoapTinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSoapTinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
