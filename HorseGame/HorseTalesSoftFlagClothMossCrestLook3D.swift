import SceneKit
import UIKit

/// Soft HT SoftFlagClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWPBlooms(on: root)
        addIWPStems(on: root)
        addIWPLeaves(on: root)
        addIWPBees(on: root)
        addIWPDew(on: root)
        addIWPGrass(on: root)
        addIWPButterfly(on: root)
        addIWPStone(on: root)
        addIWPSoil(on: root)
        addIWPCloth(on: root)
        addIWPBase(on: root)
        addIWPShadow(on: root)
        polishSoftFlagClothMossCrestMaterials(on: root)
    }

    private static func addIWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWPStems(on root: SCNNode) {
        if root.childNode(withName: "htIWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWPBees(on root: SCNNode) {
        if root.childNode(withName: "htIWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWPDew(on root: SCNNode) {
        if root.childNode(withName: "htIWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWPStone(on root: SCNNode) {
        if root.childNode(withName: "htIWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWPBase(on root: SCNNode) {
        if root.childNode(withName: "htIWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
