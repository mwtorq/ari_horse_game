import SceneKit
import UIKit

/// Soft HT SoftKamutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKamutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEIBlooms(on: root)
        addAEIStems(on: root)
        addAEILeaves(on: root)
        addAEIBees(on: root)
        addAEIDew(on: root)
        addAEIGrass(on: root)
        addAEIButterfly(on: root)
        addAEIStone(on: root)
        addAEISoil(on: root)
        addAEICloth(on: root)
        addAEIBase(on: root)
        addAEIShadow(on: root)
        polishSoftKamutRowMossCrestMaterials(on: root)
    }

    private static func addAEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softKamutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEIStems(on root: SCNNode) {
        if root.childNode(withName: "htAEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softKamutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softKamutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEIBees(on root: SCNNode) {
        if root.childNode(withName: "htAEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softKamutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEIDew(on root: SCNNode) {
        if root.childNode(withName: "htAEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softKamutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softKamutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softKamutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEIStone(on root: SCNNode) {
        if root.childNode(withName: "htAEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softKamutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEISoil(on root: SCNNode) {
        if root.childNode(withName: "htAEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKamutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEICloth(on root: SCNNode) {
        if root.childNode(withName: "htAEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKamutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEIBase(on root: SCNNode) {
        if root.childNode(withName: "htAEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKamutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKamutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKamutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
