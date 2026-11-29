import SceneKit
import UIKit

/// Soft HT SoftCrustLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrustLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrwBlooms(on: root)
        addCrwStems(on: root)
        addCrwLeaves(on: root)
        addCrwBees(on: root)
        addCrwDew(on: root)
        addCrwGrass(on: root)
        addCrwButterfly(on: root)
        addCrwStone(on: root)
        addCrwSoil(on: root)
        addCrwCloth(on: root)
        addCrwBase(on: root)
        addCrwShadow(on: root)
        polishSoftCrustLichenCrestMaterials(on: root)
    }

    private static func addCrwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrustLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrwStems(on root: SCNNode) {
        if root.childNode(withName: "htCrwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrustLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrustLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrwBees(on root: SCNNode) {
        if root.childNode(withName: "htCrwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrustLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrwDew(on root: SCNNode) {
        if root.childNode(withName: "htCrwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrustLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrustLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrustLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrwStone(on root: SCNNode) {
        if root.childNode(withName: "htCrwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrustLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrustLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrustLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrwBase(on root: SCNNode) {
        if root.childNode(withName: "htCrwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrustLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrustLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrustLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
