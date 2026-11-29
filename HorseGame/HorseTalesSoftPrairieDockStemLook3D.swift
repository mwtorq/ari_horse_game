import SceneKit
import UIKit

/// Soft HT SoftPrairieDockStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieDockStemLook3D {

    static func applyAll(on root: SCNNode) {
        addPdsBlooms(on: root)
        addPdsStems(on: root)
        addPdsLeaves(on: root)
        addPdsBees(on: root)
        addPdsDew(on: root)
        addPdsGrass(on: root)
        addPdsButterfly(on: root)
        addPdsStone(on: root)
        addPdsSoil(on: root)
        addPdsCloth(on: root)
        addPdsBase(on: root)
        addPdsShadow(on: root)
        polishSoftPrairieDockStemMaterials(on: root)
    }

    private static func addPdsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPdsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieDockStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdsStems(on root: SCNNode) {
        if root.childNode(withName: "htPdsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieDockStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPdsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieDockStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPdsBees(on root: SCNNode) {
        if root.childNode(withName: "htPdsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieDockStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdsDew(on root: SCNNode) {
        if root.childNode(withName: "htPdsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieDockStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPdsGrass(on root: SCNNode) {
        if root.childNode(withName: "htPdsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieDockStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPdsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPdsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieDockStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdsStone(on root: SCNNode) {
        if root.childNode(withName: "htPdsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieDockStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdsSoil(on root: SCNNode) {
        if root.childNode(withName: "htPdsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdsCloth(on root: SCNNode) {
        if root.childNode(withName: "htPdsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdsBase(on root: SCNNode) {
        if root.childNode(withName: "htPdsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdsShadow(on root: SCNNode) {
        if root.childNode(withName: "htPdsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieDockStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieDockStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
