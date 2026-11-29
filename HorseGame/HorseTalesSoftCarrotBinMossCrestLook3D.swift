import SceneKit
import UIKit

/// Soft HT SoftCarrotBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarrotBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSRBlooms(on: root)
        addBSRStems(on: root)
        addBSRLeaves(on: root)
        addBSRBees(on: root)
        addBSRDew(on: root)
        addBSRGrass(on: root)
        addBSRButterfly(on: root)
        addBSRStone(on: root)
        addBSRSoil(on: root)
        addBSRCloth(on: root)
        addBSRBase(on: root)
        addBSRShadow(on: root)
        polishSoftCarrotBinMossCrestMaterials(on: root)
    }

    private static func addBSRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarrotBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSRStems(on root: SCNNode) {
        if root.childNode(withName: "htBSRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarrotBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarrotBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSRBees(on root: SCNNode) {
        if root.childNode(withName: "htBSRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarrotBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSRDew(on root: SCNNode) {
        if root.childNode(withName: "htBSRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarrotBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarrotBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarrotBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSRStone(on root: SCNNode) {
        if root.childNode(withName: "htBSRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarrotBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSRBase(on root: SCNNode) {
        if root.childNode(withName: "htBSRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarrotBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
