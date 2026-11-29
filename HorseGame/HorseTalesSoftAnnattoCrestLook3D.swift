import SceneKit
import UIKit

/// Soft HT SoftAnnattoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnnattoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAnnBlooms(on: root)
        addAnnStems(on: root)
        addAnnLeaves(on: root)
        addAnnBees(on: root)
        addAnnDew(on: root)
        addAnnGrass(on: root)
        addAnnButterfly(on: root)
        addAnnStone(on: root)
        addAnnSoil(on: root)
        addAnnCloth(on: root)
        addAnnBase(on: root)
        addAnnShadow(on: root)
        polishSoftAnnattoCrestMaterials(on: root)
    }

    private static func addAnnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAnnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnnattoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnnStems(on root: SCNNode) {
        if root.childNode(withName: "htAnnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnnattoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAnnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnnattoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAnnBees(on root: SCNNode) {
        if root.childNode(withName: "htAnnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnnattoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnnDew(on root: SCNNode) {
        if root.childNode(withName: "htAnnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnnattoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAnnGrass(on root: SCNNode) {
        if root.childNode(withName: "htAnnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnnattoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAnnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAnnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnnattoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnnStone(on root: SCNNode) {
        if root.childNode(withName: "htAnnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnnattoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnnSoil(on root: SCNNode) {
        if root.childNode(withName: "htAnnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnnattoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnnCloth(on root: SCNNode) {
        if root.childNode(withName: "htAnnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnnattoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnnBase(on root: SCNNode) {
        if root.childNode(withName: "htAnnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnnattoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnnShadow(on root: SCNNode) {
        if root.childNode(withName: "htAnnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnnShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnnattoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnnattoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
