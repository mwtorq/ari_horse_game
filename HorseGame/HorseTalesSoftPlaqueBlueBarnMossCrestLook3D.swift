import SceneKit
import UIKit

/// Soft HT SoftPlaqueBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXNBlooms(on: root)
        addIXNStems(on: root)
        addIXNLeaves(on: root)
        addIXNBees(on: root)
        addIXNDew(on: root)
        addIXNGrass(on: root)
        addIXNButterfly(on: root)
        addIXNStone(on: root)
        addIXNSoil(on: root)
        addIXNCloth(on: root)
        addIXNBase(on: root)
        addIXNShadow(on: root)
        polishSoftPlaqueBlueBarnMossCrestMaterials(on: root)
    }

    private static func addIXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXNStems(on root: SCNNode) {
        if root.childNode(withName: "htIXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXNBees(on root: SCNNode) {
        if root.childNode(withName: "htIXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXNDew(on root: SCNNode) {
        if root.childNode(withName: "htIXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXNStone(on root: SCNNode) {
        if root.childNode(withName: "htIXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXNBase(on root: SCNNode) {
        if root.childNode(withName: "htIXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
