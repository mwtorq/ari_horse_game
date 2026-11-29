import SceneKit
import UIKit

/// Soft HT SoftMexicanHatStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMexicanHatStemLook3D {

    static func applyAll(on root: SCNNode) {
        addMhsBlooms(on: root)
        addMhsStems(on: root)
        addMhsLeaves(on: root)
        addMhsBees(on: root)
        addMhsDew(on: root)
        addMhsGrass(on: root)
        addMhsButterfly(on: root)
        addMhsStone(on: root)
        addMhsSoil(on: root)
        addMhsCloth(on: root)
        addMhsBase(on: root)
        addMhsShadow(on: root)
        polishSoftMexicanHatStemMaterials(on: root)
    }

    private static func addMhsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMhsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMexicanHatStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhsStems(on root: SCNNode) {
        if root.childNode(withName: "htMhsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMexicanHatStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMhsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMexicanHatStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMhsBees(on root: SCNNode) {
        if root.childNode(withName: "htMhsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMexicanHatStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhsDew(on root: SCNNode) {
        if root.childNode(withName: "htMhsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMexicanHatStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMhsGrass(on root: SCNNode) {
        if root.childNode(withName: "htMhsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMexicanHatStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMhsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMhsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMexicanHatStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhsStone(on root: SCNNode) {
        if root.childNode(withName: "htMhsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMexicanHatStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhsSoil(on root: SCNNode) {
        if root.childNode(withName: "htMhsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhsCloth(on root: SCNNode) {
        if root.childNode(withName: "htMhsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhsBase(on root: SCNNode) {
        if root.childNode(withName: "htMhsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhsShadow(on root: SCNNode) {
        if root.childNode(withName: "htMhsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMexicanHatStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMexicanHatStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
