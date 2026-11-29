import SceneKit
import UIKit

/// Soft HT SoftHorsemintStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorsemintStemLook3D {

    static func applyAll(on root: SCNNode) {
        addHmsBlooms(on: root)
        addHmsStems(on: root)
        addHmsLeaves(on: root)
        addHmsBees(on: root)
        addHmsDew(on: root)
        addHmsGrass(on: root)
        addHmsButterfly(on: root)
        addHmsStone(on: root)
        addHmsSoil(on: root)
        addHmsCloth(on: root)
        addHmsBase(on: root)
        addHmsShadow(on: root)
        polishSoftHorsemintStemMaterials(on: root)
    }

    private static func addHmsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorsemintStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmsStems(on root: SCNNode) {
        if root.childNode(withName: "htHmsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorsemintStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorsemintStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmsBees(on root: SCNNode) {
        if root.childNode(withName: "htHmsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorsemintStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmsDew(on root: SCNNode) {
        if root.childNode(withName: "htHmsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorsemintStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmsGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorsemintStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorsemintStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmsStone(on root: SCNNode) {
        if root.childNode(withName: "htHmsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorsemintStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmsSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmsCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmsBase(on root: SCNNode) {
        if root.childNode(withName: "htHmsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmsShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorsemintStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
