import SceneKit
import UIKit

/// Soft HT SoftWheatgrassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheatgrassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNbxBlooms(on: root)
        addNbxStems(on: root)
        addNbxLeaves(on: root)
        addNbxBees(on: root)
        addNbxDew(on: root)
        addNbxGrass(on: root)
        addNbxButterfly(on: root)
        addNbxStone(on: root)
        addNbxSoil(on: root)
        addNbxCloth(on: root)
        addNbxBase(on: root)
        addNbxShadow(on: root)
        polishSoftWheatgrassMossCrestMaterials(on: root)
    }

    private static func addNbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheatgrassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbxStems(on root: SCNNode) {
        if root.childNode(withName: "htNbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheatgrassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheatgrassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNbxBees(on root: SCNNode) {
        if root.childNode(withName: "htNbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheatgrassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbxDew(on root: SCNNode) {
        if root.childNode(withName: "htNbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheatgrassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htNbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheatgrassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheatgrassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbxStone(on root: SCNNode) {
        if root.childNode(withName: "htNbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheatgrassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htNbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWheatgrassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htNbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWheatgrassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbxBase(on root: SCNNode) {
        if root.childNode(withName: "htNbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWheatgrassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htNbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWheatgrassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheatgrassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
