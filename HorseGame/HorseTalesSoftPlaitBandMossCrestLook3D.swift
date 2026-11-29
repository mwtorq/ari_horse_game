import SceneKit
import UIKit

/// Soft HT SoftPlaitBandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaitBandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCMBlooms(on: root)
        addBCMStems(on: root)
        addBCMLeaves(on: root)
        addBCMBees(on: root)
        addBCMDew(on: root)
        addBCMGrass(on: root)
        addBCMButterfly(on: root)
        addBCMStone(on: root)
        addBCMSoil(on: root)
        addBCMCloth(on: root)
        addBCMBase(on: root)
        addBCMShadow(on: root)
        polishSoftPlaitBandMossCrestMaterials(on: root)
    }

    private static func addBCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaitBandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCMStems(on root: SCNNode) {
        if root.childNode(withName: "htBCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaitBandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaitBandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCMBees(on root: SCNNode) {
        if root.childNode(withName: "htBCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaitBandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCMDew(on root: SCNNode) {
        if root.childNode(withName: "htBCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaitBandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaitBandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaitBandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCMStone(on root: SCNNode) {
        if root.childNode(withName: "htBCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaitBandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaitBandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaitBandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCMBase(on root: SCNNode) {
        if root.childNode(withName: "htBCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaitBandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaitBandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaitBandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
