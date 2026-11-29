import SceneKit
import UIKit

/// Soft HT SoftScreechOwlBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScreechOwlBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSEBlooms(on: root)
        addDSEStems(on: root)
        addDSELeaves(on: root)
        addDSEBees(on: root)
        addDSEDew(on: root)
        addDSEGrass(on: root)
        addDSEButterfly(on: root)
        addDSEStone(on: root)
        addDSESoil(on: root)
        addDSECloth(on: root)
        addDSEBase(on: root)
        addDSEShadow(on: root)
        polishSoftScreechOwlBoxMossCrestMaterials(on: root)
    }

    private static func addDSEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScreechOwlBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSEStems(on root: SCNNode) {
        if root.childNode(withName: "htDSEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScreechOwlBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScreechOwlBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSEBees(on root: SCNNode) {
        if root.childNode(withName: "htDSEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScreechOwlBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSEDew(on root: SCNNode) {
        if root.childNode(withName: "htDSEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScreechOwlBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScreechOwlBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScreechOwlBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSEStone(on root: SCNNode) {
        if root.childNode(withName: "htDSEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScreechOwlBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSESoil(on root: SCNNode) {
        if root.childNode(withName: "htDSESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScreechOwlBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSECloth(on root: SCNNode) {
        if root.childNode(withName: "htDSECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScreechOwlBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSEBase(on root: SCNNode) {
        if root.childNode(withName: "htDSEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScreechOwlBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScreechOwlBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScreechOwlBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
