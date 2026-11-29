import SceneKit
import UIKit

/// Soft HT SoftMeadowEdgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowEdgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQUBlooms(on: root)
        addAQUStems(on: root)
        addAQULeaves(on: root)
        addAQUBees(on: root)
        addAQUDew(on: root)
        addAQUGrass(on: root)
        addAQUButterfly(on: root)
        addAQUStone(on: root)
        addAQUSoil(on: root)
        addAQUCloth(on: root)
        addAQUBase(on: root)
        addAQUShadow(on: root)
        polishSoftMeadowEdgeMossCrestMaterials(on: root)
    }

    private static func addAQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowEdgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQUStems(on root: SCNNode) {
        if root.childNode(withName: "htAQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowEdgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowEdgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQUBees(on root: SCNNode) {
        if root.childNode(withName: "htAQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowEdgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQUDew(on root: SCNNode) {
        if root.childNode(withName: "htAQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowEdgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowEdgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowEdgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQUStone(on root: SCNNode) {
        if root.childNode(withName: "htAQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowEdgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowEdgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowEdgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQUBase(on root: SCNNode) {
        if root.childNode(withName: "htAQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowEdgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowEdgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowEdgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
