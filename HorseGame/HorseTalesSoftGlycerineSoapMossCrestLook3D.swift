import SceneKit
import UIKit

/// Soft HT SoftGlycerineSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlycerineSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFMBlooms(on: root)
        addBFMStems(on: root)
        addBFMLeaves(on: root)
        addBFMBees(on: root)
        addBFMDew(on: root)
        addBFMGrass(on: root)
        addBFMButterfly(on: root)
        addBFMStone(on: root)
        addBFMSoil(on: root)
        addBFMCloth(on: root)
        addBFMBase(on: root)
        addBFMShadow(on: root)
        polishSoftGlycerineSoapMossCrestMaterials(on: root)
    }

    private static func addBFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlycerineSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFMStems(on root: SCNNode) {
        if root.childNode(withName: "htBFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlycerineSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlycerineSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFMBees(on root: SCNNode) {
        if root.childNode(withName: "htBFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlycerineSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFMDew(on root: SCNNode) {
        if root.childNode(withName: "htBFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlycerineSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlycerineSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlycerineSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFMStone(on root: SCNNode) {
        if root.childNode(withName: "htBFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlycerineSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlycerineSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlycerineSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFMBase(on root: SCNNode) {
        if root.childNode(withName: "htBFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlycerineSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlycerineSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlycerineSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
