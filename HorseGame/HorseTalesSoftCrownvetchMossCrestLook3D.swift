import SceneKit
import UIKit

/// Soft HT SoftCrownvetchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownvetchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEkxBlooms(on: root)
        addEkxStems(on: root)
        addEkxLeaves(on: root)
        addEkxBees(on: root)
        addEkxDew(on: root)
        addEkxGrass(on: root)
        addEkxButterfly(on: root)
        addEkxStone(on: root)
        addEkxSoil(on: root)
        addEkxCloth(on: root)
        addEkxBase(on: root)
        addEkxShadow(on: root)
        polishSoftCrownvetchMossCrestMaterials(on: root)
    }

    private static func addEkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownvetchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkxStems(on root: SCNNode) {
        if root.childNode(withName: "htEkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownvetchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownvetchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEkxBees(on root: SCNNode) {
        if root.childNode(withName: "htEkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownvetchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkxDew(on root: SCNNode) {
        if root.childNode(withName: "htEkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownvetchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htEkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownvetchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownvetchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkxStone(on root: SCNNode) {
        if root.childNode(withName: "htEkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownvetchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htEkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownvetchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htEkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownvetchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkxBase(on root: SCNNode) {
        if root.childNode(withName: "htEkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownvetchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htEkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownvetchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownvetchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
