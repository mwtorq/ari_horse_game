import SceneKit
import UIKit

/// Soft HT SoftVetKitLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMEBlooms(on: root)
        addHMEStems(on: root)
        addHMELeaves(on: root)
        addHMEBees(on: root)
        addHMEDew(on: root)
        addHMEGrass(on: root)
        addHMEButterfly(on: root)
        addHMEStone(on: root)
        addHMESoil(on: root)
        addHMECloth(on: root)
        addHMEBase(on: root)
        addHMEShadow(on: root)
        polishSoftVetKitLabelMossCrestMaterials(on: root)
    }

    private static func addHMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMEStems(on root: SCNNode) {
        if root.childNode(withName: "htHMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMEBees(on root: SCNNode) {
        if root.childNode(withName: "htHMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMEDew(on root: SCNNode) {
        if root.childNode(withName: "htHMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMEStone(on root: SCNNode) {
        if root.childNode(withName: "htHMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMESoil(on root: SCNNode) {
        if root.childNode(withName: "htHMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMECloth(on root: SCNNode) {
        if root.childNode(withName: "htHMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMEBase(on root: SCNNode) {
        if root.childNode(withName: "htHMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVetKitLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
