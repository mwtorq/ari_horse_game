import SceneKit
import UIKit

/// Soft HT SoftPalePurpleStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPalePurpleStemLook3D {

    static func applyAll(on root: SCNNode) {
        addPpsBlooms(on: root)
        addPpsStems(on: root)
        addPpsLeaves(on: root)
        addPpsBees(on: root)
        addPpsDew(on: root)
        addPpsGrass(on: root)
        addPpsButterfly(on: root)
        addPpsStone(on: root)
        addPpsSoil(on: root)
        addPpsCloth(on: root)
        addPpsBase(on: root)
        addPpsShadow(on: root)
        polishSoftPalePurpleStemMaterials(on: root)
    }

    private static func addPpsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPalePurpleStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpsStems(on root: SCNNode) {
        if root.childNode(withName: "htPpsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPalePurpleStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPalePurpleStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpsBees(on root: SCNNode) {
        if root.childNode(withName: "htPpsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPalePurpleStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpsDew(on root: SCNNode) {
        if root.childNode(withName: "htPpsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPalePurpleStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpsGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPalePurpleStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPalePurpleStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpsStone(on root: SCNNode) {
        if root.childNode(withName: "htPpsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPalePurpleStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpsSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpsCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpsBase(on root: SCNNode) {
        if root.childNode(withName: "htPpsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpsShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPalePurpleStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPalePurpleStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
