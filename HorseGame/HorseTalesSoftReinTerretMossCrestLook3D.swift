import SceneKit
import UIKit

/// Soft HT SoftReinTerretMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinTerretMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXUBlooms(on: root)
        addBXUStems(on: root)
        addBXULeaves(on: root)
        addBXUBees(on: root)
        addBXUDew(on: root)
        addBXUGrass(on: root)
        addBXUButterfly(on: root)
        addBXUStone(on: root)
        addBXUSoil(on: root)
        addBXUCloth(on: root)
        addBXUBase(on: root)
        addBXUShadow(on: root)
        polishSoftReinTerretMossCrestMaterials(on: root)
    }

    private static func addBXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinTerretMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXUStems(on root: SCNNode) {
        if root.childNode(withName: "htBXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinTerretMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinTerretMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXUBees(on root: SCNNode) {
        if root.childNode(withName: "htBXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinTerretMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXUDew(on root: SCNNode) {
        if root.childNode(withName: "htBXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinTerretMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinTerretMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinTerretMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXUStone(on root: SCNNode) {
        if root.childNode(withName: "htBXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinTerretMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinTerretMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinTerretMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXUBase(on root: SCNNode) {
        if root.childNode(withName: "htBXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinTerretMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinTerretMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinTerretMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
