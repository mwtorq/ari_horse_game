import SceneKit
import UIKit

/// Soft HT SoftBreechesPocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesPocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHPBlooms(on: root)
        addIHPStems(on: root)
        addIHPLeaves(on: root)
        addIHPBees(on: root)
        addIHPDew(on: root)
        addIHPGrass(on: root)
        addIHPButterfly(on: root)
        addIHPStone(on: root)
        addIHPSoil(on: root)
        addIHPCloth(on: root)
        addIHPBase(on: root)
        addIHPShadow(on: root)
        polishSoftBreechesPocketMossCrestMaterials(on: root)
    }

    private static func addIHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesPocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHPStems(on root: SCNNode) {
        if root.childNode(withName: "htIHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesPocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesPocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHPBees(on root: SCNNode) {
        if root.childNode(withName: "htIHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesPocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHPDew(on root: SCNNode) {
        if root.childNode(withName: "htIHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesPocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesPocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesPocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHPStone(on root: SCNNode) {
        if root.childNode(withName: "htIHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesPocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesPocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesPocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHPBase(on root: SCNNode) {
        if root.childNode(withName: "htIHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesPocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBreechesPocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesPocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
