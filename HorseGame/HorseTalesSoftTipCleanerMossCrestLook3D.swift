import SceneKit
import UIKit

/// Soft HT SoftTipCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTipCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKEBlooms(on: root)
        addEKEStems(on: root)
        addEKELeaves(on: root)
        addEKEBees(on: root)
        addEKEDew(on: root)
        addEKEGrass(on: root)
        addEKEButterfly(on: root)
        addEKEStone(on: root)
        addEKESoil(on: root)
        addEKECloth(on: root)
        addEKEBase(on: root)
        addEKEShadow(on: root)
        polishSoftTipCleanerMossCrestMaterials(on: root)
    }

    private static func addEKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTipCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKEStems(on root: SCNNode) {
        if root.childNode(withName: "htEKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTipCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTipCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKEBees(on root: SCNNode) {
        if root.childNode(withName: "htEKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTipCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKEDew(on root: SCNNode) {
        if root.childNode(withName: "htEKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTipCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTipCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTipCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKEStone(on root: SCNNode) {
        if root.childNode(withName: "htEKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTipCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKESoil(on root: SCNNode) {
        if root.childNode(withName: "htEKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTipCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKECloth(on root: SCNNode) {
        if root.childNode(withName: "htEKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTipCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKEBase(on root: SCNNode) {
        if root.childNode(withName: "htEKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTipCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTipCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTipCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
