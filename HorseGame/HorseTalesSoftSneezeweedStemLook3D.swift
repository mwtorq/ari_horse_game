import SceneKit
import UIKit

/// Soft HT SoftSneezeweedStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSneezeweedStemLook3D {

    static func applyAll(on root: SCNNode) {
        addSzsBlooms(on: root)
        addSzsStems(on: root)
        addSzsLeaves(on: root)
        addSzsBees(on: root)
        addSzsDew(on: root)
        addSzsGrass(on: root)
        addSzsButterfly(on: root)
        addSzsStone(on: root)
        addSzsSoil(on: root)
        addSzsCloth(on: root)
        addSzsBase(on: root)
        addSzsShadow(on: root)
        polishSoftSneezeweedStemMaterials(on: root)
    }

    private static func addSzsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSzsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSneezeweedStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzsStems(on root: SCNNode) {
        if root.childNode(withName: "htSzsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSneezeweedStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSzsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSneezeweedStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSzsBees(on root: SCNNode) {
        if root.childNode(withName: "htSzsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSneezeweedStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzsDew(on root: SCNNode) {
        if root.childNode(withName: "htSzsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSneezeweedStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSzsGrass(on root: SCNNode) {
        if root.childNode(withName: "htSzsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSneezeweedStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSzsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSzsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSneezeweedStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzsStone(on root: SCNNode) {
        if root.childNode(withName: "htSzsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSneezeweedStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzsSoil(on root: SCNNode) {
        if root.childNode(withName: "htSzsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzsCloth(on root: SCNNode) {
        if root.childNode(withName: "htSzsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzsBase(on root: SCNNode) {
        if root.childNode(withName: "htSzsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzsShadow(on root: SCNNode) {
        if root.childNode(withName: "htSzsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSneezeweedStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
