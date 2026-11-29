import SceneKit
import UIKit

/// Soft HT SoftLetterLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLetterLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLeuBlooms(on: root)
        addLeuStems(on: root)
        addLeuLeaves(on: root)
        addLeuBees(on: root)
        addLeuDew(on: root)
        addLeuGrass(on: root)
        addLeuButterfly(on: root)
        addLeuStone(on: root)
        addLeuSoil(on: root)
        addLeuCloth(on: root)
        addLeuBase(on: root)
        addLeuShadow(on: root)
        polishSoftLetterLichenCrestMaterials(on: root)
    }

    private static func addLeuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLeuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLetterLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLeuStems(on root: SCNNode) {
        if root.childNode(withName: "htLeuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLetterLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLeuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLeuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLetterLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLeuBees(on root: SCNNode) {
        if root.childNode(withName: "htLeuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLetterLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLeuDew(on root: SCNNode) {
        if root.childNode(withName: "htLeuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLetterLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLeuGrass(on root: SCNNode) {
        if root.childNode(withName: "htLeuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLetterLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLeuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLeuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLetterLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLeuStone(on root: SCNNode) {
        if root.childNode(withName: "htLeuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLetterLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLeuSoil(on root: SCNNode) {
        if root.childNode(withName: "htLeuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLeuCloth(on root: SCNNode) {
        if root.childNode(withName: "htLeuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLeuBase(on root: SCNNode) {
        if root.childNode(withName: "htLeuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLeuShadow(on root: SCNNode) {
        if root.childNode(withName: "htLeuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLeuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLetterLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLetterLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
