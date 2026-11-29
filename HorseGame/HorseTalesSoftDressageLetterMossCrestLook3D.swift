import SceneKit
import UIKit

/// Soft HT SoftDressageLetterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageLetterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUbfBlooms(on: root)
        addUbfStems(on: root)
        addUbfLeaves(on: root)
        addUbfBees(on: root)
        addUbfDew(on: root)
        addUbfGrass(on: root)
        addUbfButterfly(on: root)
        addUbfStone(on: root)
        addUbfSoil(on: root)
        addUbfCloth(on: root)
        addUbfBase(on: root)
        addUbfShadow(on: root)
        polishSoftDressageLetterMossCrestMaterials(on: root)
    }

    private static func addUbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageLetterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbfStems(on root: SCNNode) {
        if root.childNode(withName: "htUbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageLetterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageLetterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUbfBees(on root: SCNNode) {
        if root.childNode(withName: "htUbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageLetterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbfDew(on root: SCNNode) {
        if root.childNode(withName: "htUbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageLetterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htUbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageLetterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageLetterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbfStone(on root: SCNNode) {
        if root.childNode(withName: "htUbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageLetterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htUbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageLetterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htUbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageLetterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbfBase(on root: SCNNode) {
        if root.childNode(withName: "htUbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageLetterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htUbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbfShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageLetterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageLetterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
