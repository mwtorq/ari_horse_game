import SceneKit
import UIKit

/// Soft HT SoftGrebeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrebeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLMBlooms(on: root)
        addBLMStems(on: root)
        addBLMLeaves(on: root)
        addBLMBees(on: root)
        addBLMDew(on: root)
        addBLMGrass(on: root)
        addBLMButterfly(on: root)
        addBLMStone(on: root)
        addBLMSoil(on: root)
        addBLMCloth(on: root)
        addBLMBase(on: root)
        addBLMShadow(on: root)
        polishSoftGrebeNestMossCrestMaterials(on: root)
    }

    private static func addBLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrebeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLMStems(on root: SCNNode) {
        if root.childNode(withName: "htBLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrebeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrebeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLMBees(on root: SCNNode) {
        if root.childNode(withName: "htBLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrebeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLMDew(on root: SCNNode) {
        if root.childNode(withName: "htBLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrebeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrebeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrebeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLMStone(on root: SCNNode) {
        if root.childNode(withName: "htBLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrebeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrebeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrebeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLMBase(on root: SCNNode) {
        if root.childNode(withName: "htBLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrebeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrebeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrebeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
