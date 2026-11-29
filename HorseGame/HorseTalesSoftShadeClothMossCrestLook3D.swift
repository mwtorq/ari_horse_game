import SceneKit
import UIKit

/// Soft HT SoftShadeClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShadeClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHweBlooms(on: root)
        addHweStems(on: root)
        addHweLeaves(on: root)
        addHweBees(on: root)
        addHweDew(on: root)
        addHweGrass(on: root)
        addHweButterfly(on: root)
        addHweStone(on: root)
        addHweSoil(on: root)
        addHweCloth(on: root)
        addHweBase(on: root)
        addHweShadow(on: root)
        polishSoftShadeClothMossCrestMaterials(on: root)
    }

    private static func addHweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShadeClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHweStems(on root: SCNNode) {
        if root.childNode(withName: "htHweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShadeClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShadeClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHweBees(on root: SCNNode) {
        if root.childNode(withName: "htHweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShadeClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHweDew(on root: SCNNode) {
        if root.childNode(withName: "htHweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShadeClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHweGrass(on root: SCNNode) {
        if root.childNode(withName: "htHweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShadeClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShadeClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHweStone(on root: SCNNode) {
        if root.childNode(withName: "htHweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShadeClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHweSoil(on root: SCNNode) {
        if root.childNode(withName: "htHweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShadeClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHweCloth(on root: SCNNode) {
        if root.childNode(withName: "htHweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShadeClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHweBase(on root: SCNNode) {
        if root.childNode(withName: "htHweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShadeClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHweShadow(on root: SCNNode) {
        if root.childNode(withName: "htHweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHweShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShadeClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShadeClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
