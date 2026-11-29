import SceneKit
import UIKit

/// Soft HT SoftIronweedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIronweedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addIrsBlooms(on: root)
        addIrsStems(on: root)
        addIrsLeaves(on: root)
        addIrsBees(on: root)
        addIrsDew(on: root)
        addIrsGrass(on: root)
        addIrsButterfly(on: root)
        addIrsStone(on: root)
        addIrsSoil(on: root)
        addIrsCloth(on: root)
        addIrsBase(on: root)
        addIrsShadow(on: root)
        polishSoftIronweedStemMaterials(on: root)
    }

    private static func addIrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIronweedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrsStems(on root: SCNNode) {
        if root.childNode(withName: "htIrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIronweedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIronweedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIrsBees(on root: SCNNode) {
        if root.childNode(withName: "htIrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIronweedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrsDew(on root: SCNNode) {
        if root.childNode(withName: "htIrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIronweedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htIrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIronweedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIronweedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrsStone(on root: SCNNode) {
        if root.childNode(withName: "htIrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIronweedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htIrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htIrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIrsBase(on root: SCNNode) {
        if root.childNode(withName: "htIrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htIrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIronweedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIronweedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
