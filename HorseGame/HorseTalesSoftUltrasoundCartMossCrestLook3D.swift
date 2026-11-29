import SceneKit
import UIKit

/// Soft HT SoftUltrasoundCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUltrasoundCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEZBlooms(on: root)
        addGEZStems(on: root)
        addGEZLeaves(on: root)
        addGEZBees(on: root)
        addGEZDew(on: root)
        addGEZGrass(on: root)
        addGEZButterfly(on: root)
        addGEZStone(on: root)
        addGEZSoil(on: root)
        addGEZCloth(on: root)
        addGEZBase(on: root)
        addGEZShadow(on: root)
        polishSoftUltrasoundCartMossCrestMaterials(on: root)
    }

    private static func addGEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUltrasoundCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEZStems(on root: SCNNode) {
        if root.childNode(withName: "htGEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUltrasoundCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUltrasoundCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEZBees(on root: SCNNode) {
        if root.childNode(withName: "htGEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUltrasoundCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEZDew(on root: SCNNode) {
        if root.childNode(withName: "htGEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUltrasoundCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUltrasoundCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUltrasoundCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEZStone(on root: SCNNode) {
        if root.childNode(withName: "htGEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUltrasoundCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUltrasoundCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUltrasoundCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEZBase(on root: SCNNode) {
        if root.childNode(withName: "htGEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUltrasoundCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUltrasoundCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUltrasoundCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
