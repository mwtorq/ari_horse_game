import SceneKit
import UIKit

/// Soft HT SoftFilterConeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilterConeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPPBlooms(on: root)
        addEPPStems(on: root)
        addEPPLeaves(on: root)
        addEPPBees(on: root)
        addEPPDew(on: root)
        addEPPGrass(on: root)
        addEPPButterfly(on: root)
        addEPPStone(on: root)
        addEPPSoil(on: root)
        addEPPCloth(on: root)
        addEPPBase(on: root)
        addEPPShadow(on: root)
        polishSoftFilterConeMossCrestMaterials(on: root)
    }

    private static func addEPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilterConeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPPStems(on root: SCNNode) {
        if root.childNode(withName: "htEPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilterConeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilterConeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPPBees(on root: SCNNode) {
        if root.childNode(withName: "htEPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilterConeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPPDew(on root: SCNNode) {
        if root.childNode(withName: "htEPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilterConeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilterConeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilterConeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPPStone(on root: SCNNode) {
        if root.childNode(withName: "htEPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilterConeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFilterConeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFilterConeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPPBase(on root: SCNNode) {
        if root.childNode(withName: "htEPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFilterConeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFilterConeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilterConeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
