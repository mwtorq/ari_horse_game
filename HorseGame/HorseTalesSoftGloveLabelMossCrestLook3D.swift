import SceneKit
import UIKit

/// Soft HT SoftGloveLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEHBlooms(on: root)
        addIEHStems(on: root)
        addIEHLeaves(on: root)
        addIEHBees(on: root)
        addIEHDew(on: root)
        addIEHGrass(on: root)
        addIEHButterfly(on: root)
        addIEHStone(on: root)
        addIEHSoil(on: root)
        addIEHCloth(on: root)
        addIEHBase(on: root)
        addIEHShadow(on: root)
        polishSoftGloveLabelMossCrestMaterials(on: root)
    }

    private static func addIEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEHStems(on root: SCNNode) {
        if root.childNode(withName: "htIEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEHBees(on root: SCNNode) {
        if root.childNode(withName: "htIEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEHDew(on root: SCNNode) {
        if root.childNode(withName: "htIEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEHStone(on root: SCNNode) {
        if root.childNode(withName: "htIEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEHBase(on root: SCNNode) {
        if root.childNode(withName: "htIEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
