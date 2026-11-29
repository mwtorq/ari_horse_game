import SceneKit
import UIKit

/// Soft HT SoftPennantLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVLBlooms(on: root)
        addIVLStems(on: root)
        addIVLLeaves(on: root)
        addIVLBees(on: root)
        addIVLDew(on: root)
        addIVLGrass(on: root)
        addIVLButterfly(on: root)
        addIVLStone(on: root)
        addIVLSoil(on: root)
        addIVLCloth(on: root)
        addIVLBase(on: root)
        addIVLShadow(on: root)
        polishSoftPennantLabelMossCrestMaterials(on: root)
    }

    private static func addIVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVLStems(on root: SCNNode) {
        if root.childNode(withName: "htIVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVLBees(on root: SCNNode) {
        if root.childNode(withName: "htIVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVLDew(on root: SCNNode) {
        if root.childNode(withName: "htIVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVLStone(on root: SCNNode) {
        if root.childNode(withName: "htIVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVLBase(on root: SCNNode) {
        if root.childNode(withName: "htIVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
