import SceneKit
import UIKit

/// Soft HT SoftWildBergamotStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildBergamotStemLook3D {

    static func applyAll(on root: SCNNode) {
        addWbsBlooms(on: root)
        addWbsStems(on: root)
        addWbsLeaves(on: root)
        addWbsBees(on: root)
        addWbsDew(on: root)
        addWbsGrass(on: root)
        addWbsButterfly(on: root)
        addWbsStone(on: root)
        addWbsSoil(on: root)
        addWbsCloth(on: root)
        addWbsBase(on: root)
        addWbsShadow(on: root)
        polishSoftWildBergamotStemMaterials(on: root)
    }

    private static func addWbsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildBergamotStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbsStems(on root: SCNNode) {
        if root.childNode(withName: "htWbsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildBergamotStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildBergamotStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbsBees(on root: SCNNode) {
        if root.childNode(withName: "htWbsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildBergamotStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbsDew(on root: SCNNode) {
        if root.childNode(withName: "htWbsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildBergamotStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbsGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildBergamotStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildBergamotStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbsStone(on root: SCNNode) {
        if root.childNode(withName: "htWbsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildBergamotStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbsSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbsCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbsBase(on root: SCNNode) {
        if root.childNode(withName: "htWbsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbsShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildBergamotStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildBergamotStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
