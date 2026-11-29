import SceneKit
import UIKit

/// Soft HT SoftTravertineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTravertineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVsjBlooms(on: root)
        addVsjStems(on: root)
        addVsjLeaves(on: root)
        addVsjBees(on: root)
        addVsjDew(on: root)
        addVsjGrass(on: root)
        addVsjButterfly(on: root)
        addVsjStone(on: root)
        addVsjSoil(on: root)
        addVsjCloth(on: root)
        addVsjBase(on: root)
        addVsjShadow(on: root)
        polishSoftTravertineMossCrestMaterials(on: root)
    }

    private static func addVsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTravertineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVsjStems(on root: SCNNode) {
        if root.childNode(withName: "htVsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTravertineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTravertineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVsjBees(on root: SCNNode) {
        if root.childNode(withName: "htVsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTravertineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVsjDew(on root: SCNNode) {
        if root.childNode(withName: "htVsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTravertineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htVsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTravertineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTravertineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVsjStone(on root: SCNNode) {
        if root.childNode(withName: "htVsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTravertineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htVsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTravertineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htVsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTravertineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVsjBase(on root: SCNNode) {
        if root.childNode(withName: "htVsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTravertineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htVsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVsjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTravertineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTravertineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
