import SceneKit
import UIKit

/// Soft HT SoftDentalMirrorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalMirrorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEEBlooms(on: root)
        addGEEStems(on: root)
        addGEELeaves(on: root)
        addGEEBees(on: root)
        addGEEDew(on: root)
        addGEEGrass(on: root)
        addGEEButterfly(on: root)
        addGEEStone(on: root)
        addGEESoil(on: root)
        addGEECloth(on: root)
        addGEEBase(on: root)
        addGEEShadow(on: root)
        polishSoftDentalMirrorBarnMossCrestMaterials(on: root)
    }

    private static func addGEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalMirrorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEEStems(on root: SCNNode) {
        if root.childNode(withName: "htGEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalMirrorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalMirrorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEEBees(on root: SCNNode) {
        if root.childNode(withName: "htGEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalMirrorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEEDew(on root: SCNNode) {
        if root.childNode(withName: "htGEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalMirrorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalMirrorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalMirrorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEEStone(on root: SCNNode) {
        if root.childNode(withName: "htGEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalMirrorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEESoil(on root: SCNNode) {
        if root.childNode(withName: "htGEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDentalMirrorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEECloth(on root: SCNNode) {
        if root.childNode(withName: "htGEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDentalMirrorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEEBase(on root: SCNNode) {
        if root.childNode(withName: "htGEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDentalMirrorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDentalMirrorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalMirrorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
