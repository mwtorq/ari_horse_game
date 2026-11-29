import SceneKit
import UIKit

/// Soft HT SoftCassiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCassiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCasBlooms(on: root)
        addCasStems(on: root)
        addCasLeaves(on: root)
        addCasBees(on: root)
        addCasDew(on: root)
        addCasGrass(on: root)
        addCasButterfly(on: root)
        addCasStone(on: root)
        addCasSoil(on: root)
        addCasCloth(on: root)
        addCasBase(on: root)
        addCasShadow(on: root)
        polishSoftCassiaCrestMaterials(on: root)
    }

    private static func addCasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCassiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCasStems(on root: SCNNode) {
        if root.childNode(withName: "htCasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCassiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCassiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCasBees(on root: SCNNode) {
        if root.childNode(withName: "htCasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCassiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCasDew(on root: SCNNode) {
        if root.childNode(withName: "htCasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCassiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCasGrass(on root: SCNNode) {
        if root.childNode(withName: "htCasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCassiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCassiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCasStone(on root: SCNNode) {
        if root.childNode(withName: "htCasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCassiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCasSoil(on root: SCNNode) {
        if root.childNode(withName: "htCasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCassiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCasCloth(on root: SCNNode) {
        if root.childNode(withName: "htCasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCassiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCasBase(on root: SCNNode) {
        if root.childNode(withName: "htCasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCassiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCasShadow(on root: SCNNode) {
        if root.childNode(withName: "htCasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCasShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCassiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCassiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
