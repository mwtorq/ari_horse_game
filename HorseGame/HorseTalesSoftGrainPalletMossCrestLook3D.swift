import SceneKit
import UIKit

/// Soft HT SoftGrainPalletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainPalletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUPBlooms(on: root)
        addGUPStems(on: root)
        addGUPLeaves(on: root)
        addGUPBees(on: root)
        addGUPDew(on: root)
        addGUPGrass(on: root)
        addGUPButterfly(on: root)
        addGUPStone(on: root)
        addGUPSoil(on: root)
        addGUPCloth(on: root)
        addGUPBase(on: root)
        addGUPShadow(on: root)
        polishSoftGrainPalletMossCrestMaterials(on: root)
    }

    private static func addGUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainPalletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUPStems(on root: SCNNode) {
        if root.childNode(withName: "htGUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainPalletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainPalletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUPBees(on root: SCNNode) {
        if root.childNode(withName: "htGUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainPalletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUPDew(on root: SCNNode) {
        if root.childNode(withName: "htGUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainPalletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainPalletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainPalletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUPStone(on root: SCNNode) {
        if root.childNode(withName: "htGUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainPalletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainPalletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainPalletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUPBase(on root: SCNNode) {
        if root.childNode(withName: "htGUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainPalletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainPalletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainPalletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
