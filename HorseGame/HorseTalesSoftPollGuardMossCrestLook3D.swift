import SceneKit
import UIKit

/// Soft HT SoftPollGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPollGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBEBlooms(on: root)
        addBBEStems(on: root)
        addBBELeaves(on: root)
        addBBEBees(on: root)
        addBBEDew(on: root)
        addBBEGrass(on: root)
        addBBEButterfly(on: root)
        addBBEStone(on: root)
        addBBESoil(on: root)
        addBBECloth(on: root)
        addBBEBase(on: root)
        addBBEShadow(on: root)
        polishSoftPollGuardMossCrestMaterials(on: root)
    }

    private static func addBBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPollGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBEStems(on root: SCNNode) {
        if root.childNode(withName: "htBBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPollGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPollGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBEBees(on root: SCNNode) {
        if root.childNode(withName: "htBBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPollGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBEDew(on root: SCNNode) {
        if root.childNode(withName: "htBBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPollGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPollGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPollGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBEStone(on root: SCNNode) {
        if root.childNode(withName: "htBBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPollGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBESoil(on root: SCNNode) {
        if root.childNode(withName: "htBBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPollGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBECloth(on root: SCNNode) {
        if root.childNode(withName: "htBBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPollGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBEBase(on root: SCNNode) {
        if root.childNode(withName: "htBBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPollGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPollGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPollGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
