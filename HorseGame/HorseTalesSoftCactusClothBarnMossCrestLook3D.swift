import SceneKit
import UIKit

/// Soft HT SoftCactusClothBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCactusClothBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFPBlooms(on: root)
        addFFPStems(on: root)
        addFFPLeaves(on: root)
        addFFPBees(on: root)
        addFFPDew(on: root)
        addFFPGrass(on: root)
        addFFPButterfly(on: root)
        addFFPStone(on: root)
        addFFPSoil(on: root)
        addFFPCloth(on: root)
        addFFPBase(on: root)
        addFFPShadow(on: root)
        polishSoftCactusClothBarnMossCrestMaterials(on: root)
    }

    private static func addFFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCactusClothBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFPStems(on root: SCNNode) {
        if root.childNode(withName: "htFFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCactusClothBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCactusClothBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFPBees(on root: SCNNode) {
        if root.childNode(withName: "htFFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCactusClothBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFPDew(on root: SCNNode) {
        if root.childNode(withName: "htFFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCactusClothBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCactusClothBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCactusClothBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFPStone(on root: SCNNode) {
        if root.childNode(withName: "htFFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCactusClothBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCactusClothBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCactusClothBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFPBase(on root: SCNNode) {
        if root.childNode(withName: "htFFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCactusClothBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCactusClothBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCactusClothBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
