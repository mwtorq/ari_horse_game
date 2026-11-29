import SceneKit
import UIKit

/// Soft HT SoftTrailerMatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerMatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUIBlooms(on: root)
        addFUIStems(on: root)
        addFUILeaves(on: root)
        addFUIBees(on: root)
        addFUIDew(on: root)
        addFUIGrass(on: root)
        addFUIButterfly(on: root)
        addFUIStone(on: root)
        addFUISoil(on: root)
        addFUICloth(on: root)
        addFUIBase(on: root)
        addFUIShadow(on: root)
        polishSoftTrailerMatBarnMossCrestMaterials(on: root)
    }

    private static func addFUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerMatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUIStems(on root: SCNNode) {
        if root.childNode(withName: "htFUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerMatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerMatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUIBees(on root: SCNNode) {
        if root.childNode(withName: "htFUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerMatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUIDew(on root: SCNNode) {
        if root.childNode(withName: "htFUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerMatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerMatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerMatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUIStone(on root: SCNNode) {
        if root.childNode(withName: "htFUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerMatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUISoil(on root: SCNNode) {
        if root.childNode(withName: "htFUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerMatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUICloth(on root: SCNNode) {
        if root.childNode(withName: "htFUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerMatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUIBase(on root: SCNNode) {
        if root.childNode(withName: "htFUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerMatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrailerMatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerMatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
