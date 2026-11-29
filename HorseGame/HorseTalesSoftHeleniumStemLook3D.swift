import SceneKit
import UIKit

/// Soft HT SoftHeleniumStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeleniumStemLook3D {

    static func applyAll(on root: SCNNode) {
        addHlsBlooms(on: root)
        addHlsStems(on: root)
        addHlsLeaves(on: root)
        addHlsBees(on: root)
        addHlsDew(on: root)
        addHlsGrass(on: root)
        addHlsButterfly(on: root)
        addHlsStone(on: root)
        addHlsSoil(on: root)
        addHlsCloth(on: root)
        addHlsBase(on: root)
        addHlsShadow(on: root)
        polishSoftHeleniumStemMaterials(on: root)
    }

    private static func addHlsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHlsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeleniumStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlsStems(on root: SCNNode) {
        if root.childNode(withName: "htHlsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeleniumStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHlsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeleniumStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHlsBees(on root: SCNNode) {
        if root.childNode(withName: "htHlsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeleniumStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlsDew(on root: SCNNode) {
        if root.childNode(withName: "htHlsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeleniumStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHlsGrass(on root: SCNNode) {
        if root.childNode(withName: "htHlsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeleniumStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHlsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHlsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeleniumStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlsStone(on root: SCNNode) {
        if root.childNode(withName: "htHlsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeleniumStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlsSoil(on root: SCNNode) {
        if root.childNode(withName: "htHlsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlsCloth(on root: SCNNode) {
        if root.childNode(withName: "htHlsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlsBase(on root: SCNNode) {
        if root.childNode(withName: "htHlsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlsShadow(on root: SCNNode) {
        if root.childNode(withName: "htHlsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeleniumStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
