import SceneKit
import UIKit

/// Soft HT SoftPergolaBeamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPergolaBeamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMsyBlooms(on: root)
        addMsyStems(on: root)
        addMsyLeaves(on: root)
        addMsyBees(on: root)
        addMsyDew(on: root)
        addMsyGrass(on: root)
        addMsyButterfly(on: root)
        addMsyStone(on: root)
        addMsySoil(on: root)
        addMsyCloth(on: root)
        addMsyBase(on: root)
        addMsyShadow(on: root)
        polishSoftPergolaBeamMossCrestMaterials(on: root)
    }

    private static func addMsyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPergolaBeamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsyStems(on root: SCNNode) {
        if root.childNode(withName: "htMsyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPergolaBeamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPergolaBeamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsyBees(on root: SCNNode) {
        if root.childNode(withName: "htMsyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPergolaBeamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsyDew(on root: SCNNode) {
        if root.childNode(withName: "htMsyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPergolaBeamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsyGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPergolaBeamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPergolaBeamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsyStone(on root: SCNNode) {
        if root.childNode(withName: "htMsyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPergolaBeamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsySoil(on root: SCNNode) {
        if root.childNode(withName: "htMsySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPergolaBeamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsyCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPergolaBeamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsyBase(on root: SCNNode) {
        if root.childNode(withName: "htMsyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPergolaBeamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsyShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPergolaBeamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPergolaBeamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
