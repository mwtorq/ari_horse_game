import SceneKit
import UIKit

/// Soft HT SoftAnnounceBoothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnnounceBoothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATEBlooms(on: root)
        addATEStems(on: root)
        addATELeaves(on: root)
        addATEBees(on: root)
        addATEDew(on: root)
        addATEGrass(on: root)
        addATEButterfly(on: root)
        addATEStone(on: root)
        addATESoil(on: root)
        addATECloth(on: root)
        addATEBase(on: root)
        addATEShadow(on: root)
        polishSoftAnnounceBoothMossCrestMaterials(on: root)
    }

    private static func addATEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnnounceBoothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATEStems(on root: SCNNode) {
        if root.childNode(withName: "htATEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnnounceBoothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATELeaves(on root: SCNNode) {
        if root.childNode(withName: "htATELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnnounceBoothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATEBees(on root: SCNNode) {
        if root.childNode(withName: "htATEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnnounceBoothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATEDew(on root: SCNNode) {
        if root.childNode(withName: "htATEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnnounceBoothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATEGrass(on root: SCNNode) {
        if root.childNode(withName: "htATEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnnounceBoothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnnounceBoothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATEStone(on root: SCNNode) {
        if root.childNode(withName: "htATEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnnounceBoothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATESoil(on root: SCNNode) {
        if root.childNode(withName: "htATESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnnounceBoothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATECloth(on root: SCNNode) {
        if root.childNode(withName: "htATECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnnounceBoothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATEBase(on root: SCNNode) {
        if root.childNode(withName: "htATEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnnounceBoothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATEShadow(on root: SCNNode) {
        if root.childNode(withName: "htATEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAnnounceBoothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnnounceBoothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
