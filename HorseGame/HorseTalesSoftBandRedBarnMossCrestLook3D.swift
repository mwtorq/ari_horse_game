import SceneKit
import UIKit

/// Soft HT SoftBandRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMEBlooms(on: root)
        addKMEStems(on: root)
        addKMELeaves(on: root)
        addKMEBees(on: root)
        addKMEDew(on: root)
        addKMEGrass(on: root)
        addKMEButterfly(on: root)
        addKMEStone(on: root)
        addKMESoil(on: root)
        addKMECloth(on: root)
        addKMEBase(on: root)
        addKMEShadow(on: root)
        polishSoftBandRedBarnMossCrestMaterials(on: root)
    }

    private static func addKMEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMEStems(on root: SCNNode) {
        if root.childNode(withName: "htKMEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMEBees(on root: SCNNode) {
        if root.childNode(withName: "htKMEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMEDew(on root: SCNNode) {
        if root.childNode(withName: "htKMEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMEStone(on root: SCNNode) {
        if root.childNode(withName: "htKMEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMESoil(on root: SCNNode) {
        if root.childNode(withName: "htKMESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMECloth(on root: SCNNode) {
        if root.childNode(withName: "htKMECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMEBase(on root: SCNNode) {
        if root.childNode(withName: "htKMEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBandRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
