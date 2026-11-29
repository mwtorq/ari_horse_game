import SceneKit
import UIKit

/// Soft HT SoftTherapyBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTherapyBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFALBlooms(on: root)
        addFALStems(on: root)
        addFALLeaves(on: root)
        addFALBees(on: root)
        addFALDew(on: root)
        addFALGrass(on: root)
        addFALButterfly(on: root)
        addFALStone(on: root)
        addFALSoil(on: root)
        addFALCloth(on: root)
        addFALBase(on: root)
        addFALShadow(on: root)
        polishSoftTherapyBootForgeMossCrestMaterials(on: root)
    }

    private static func addFALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTherapyBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFALStems(on root: SCNNode) {
        if root.childNode(withName: "htFALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTherapyBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTherapyBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFALBees(on root: SCNNode) {
        if root.childNode(withName: "htFALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTherapyBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFALDew(on root: SCNNode) {
        if root.childNode(withName: "htFALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTherapyBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFALGrass(on root: SCNNode) {
        if root.childNode(withName: "htFALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTherapyBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTherapyBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFALStone(on root: SCNNode) {
        if root.childNode(withName: "htFALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTherapyBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFALSoil(on root: SCNNode) {
        if root.childNode(withName: "htFALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTherapyBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFALCloth(on root: SCNNode) {
        if root.childNode(withName: "htFALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTherapyBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFALBase(on root: SCNNode) {
        if root.childNode(withName: "htFALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTherapyBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFALShadow(on root: SCNNode) {
        if root.childNode(withName: "htFALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFALShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTherapyBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTherapyBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
