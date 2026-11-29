import SceneKit
import UIKit

/// Soft HT SoftJumpCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVbfBlooms(on: root)
        addVbfStems(on: root)
        addVbfLeaves(on: root)
        addVbfBees(on: root)
        addVbfDew(on: root)
        addVbfGrass(on: root)
        addVbfButterfly(on: root)
        addVbfStone(on: root)
        addVbfSoil(on: root)
        addVbfCloth(on: root)
        addVbfBase(on: root)
        addVbfShadow(on: root)
        polishSoftJumpCupMossCrestMaterials(on: root)
    }

    private static func addVbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbfStems(on root: SCNNode) {
        if root.childNode(withName: "htVbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVbfBees(on root: SCNNode) {
        if root.childNode(withName: "htVbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbfDew(on root: SCNNode) {
        if root.childNode(withName: "htVbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htVbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbfStone(on root: SCNNode) {
        if root.childNode(withName: "htVbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htVbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htVbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbfBase(on root: SCNNode) {
        if root.childNode(withName: "htVbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htVbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
