import SceneKit
import UIKit

/// Soft HT SoftFairBoothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFairBoothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPnfBlooms(on: root)
        addPnfStems(on: root)
        addPnfLeaves(on: root)
        addPnfBees(on: root)
        addPnfDew(on: root)
        addPnfGrass(on: root)
        addPnfButterfly(on: root)
        addPnfStone(on: root)
        addPnfSoil(on: root)
        addPnfCloth(on: root)
        addPnfBase(on: root)
        addPnfShadow(on: root)
        polishSoftFairBoothMossCrestMaterials(on: root)
    }

    private static func addPnfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPnfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFairBoothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnfStems(on root: SCNNode) {
        if root.childNode(withName: "htPnfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFairBoothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPnfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFairBoothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPnfBees(on root: SCNNode) {
        if root.childNode(withName: "htPnfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFairBoothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnfDew(on root: SCNNode) {
        if root.childNode(withName: "htPnfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFairBoothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPnfGrass(on root: SCNNode) {
        if root.childNode(withName: "htPnfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFairBoothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPnfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPnfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFairBoothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnfStone(on root: SCNNode) {
        if root.childNode(withName: "htPnfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFairBoothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnfSoil(on root: SCNNode) {
        if root.childNode(withName: "htPnfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFairBoothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnfCloth(on root: SCNNode) {
        if root.childNode(withName: "htPnfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFairBoothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnfBase(on root: SCNNode) {
        if root.childNode(withName: "htPnfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFairBoothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnfShadow(on root: SCNNode) {
        if root.childNode(withName: "htPnfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnfShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFairBoothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFairBoothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
