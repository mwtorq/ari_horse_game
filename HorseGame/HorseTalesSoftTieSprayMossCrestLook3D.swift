import SceneKit
import UIKit

/// Soft HT SoftTieSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILNBlooms(on: root)
        addILNStems(on: root)
        addILNLeaves(on: root)
        addILNBees(on: root)
        addILNDew(on: root)
        addILNGrass(on: root)
        addILNButterfly(on: root)
        addILNStone(on: root)
        addILNSoil(on: root)
        addILNCloth(on: root)
        addILNBase(on: root)
        addILNShadow(on: root)
        polishSoftTieSprayMossCrestMaterials(on: root)
    }

    private static func addILNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILNStems(on root: SCNNode) {
        if root.childNode(withName: "htILNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILNBees(on root: SCNNode) {
        if root.childNode(withName: "htILNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILNDew(on root: SCNNode) {
        if root.childNode(withName: "htILNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILNGrass(on root: SCNNode) {
        if root.childNode(withName: "htILNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILNStone(on root: SCNNode) {
        if root.childNode(withName: "htILNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILNSoil(on root: SCNNode) {
        if root.childNode(withName: "htILNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILNCloth(on root: SCNNode) {
        if root.childNode(withName: "htILNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILNBase(on root: SCNNode) {
        if root.childNode(withName: "htILNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILNShadow(on root: SCNNode) {
        if root.childNode(withName: "htILNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
