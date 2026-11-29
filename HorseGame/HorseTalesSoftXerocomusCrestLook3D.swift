import SceneKit
import UIKit

/// Soft HT SoftXerocomusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXerocomusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXerBlooms(on: root)
        addXerStems(on: root)
        addXerLeaves(on: root)
        addXerBees(on: root)
        addXerDew(on: root)
        addXerGrass(on: root)
        addXerButterfly(on: root)
        addXerStone(on: root)
        addXerSoil(on: root)
        addXerCloth(on: root)
        addXerBase(on: root)
        addXerShadow(on: root)
        polishSoftXerocomusCrestMaterials(on: root)
    }

    private static func addXerBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXerBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softXerocomusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXerStems(on root: SCNNode) {
        if root.childNode(withName: "htXerStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softXerocomusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXerLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXerLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softXerocomusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXerBees(on root: SCNNode) {
        if root.childNode(withName: "htXerBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softXerocomusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXerDew(on root: SCNNode) {
        if root.childNode(withName: "htXerDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softXerocomusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXerGrass(on root: SCNNode) {
        if root.childNode(withName: "htXerGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softXerocomusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXerButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXerButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softXerocomusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXerStone(on root: SCNNode) {
        if root.childNode(withName: "htXerStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softXerocomusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXerSoil(on root: SCNNode) {
        if root.childNode(withName: "htXerSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXerocomusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXerCloth(on root: SCNNode) {
        if root.childNode(withName: "htXerCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXerocomusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXerBase(on root: SCNNode) {
        if root.childNode(withName: "htXerBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXerocomusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXerShadow(on root: SCNNode) {
        if root.childNode(withName: "htXerShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXerShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXerocomusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXerocomusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
