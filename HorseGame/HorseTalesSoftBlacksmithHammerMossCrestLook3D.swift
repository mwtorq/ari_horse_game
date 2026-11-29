import SceneKit
import UIKit

/// Soft HT SoftBlacksmithHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlacksmithHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAPBlooms(on: root)
        addDAPStems(on: root)
        addDAPLeaves(on: root)
        addDAPBees(on: root)
        addDAPDew(on: root)
        addDAPGrass(on: root)
        addDAPButterfly(on: root)
        addDAPStone(on: root)
        addDAPSoil(on: root)
        addDAPCloth(on: root)
        addDAPBase(on: root)
        addDAPShadow(on: root)
        polishSoftBlacksmithHammerMossCrestMaterials(on: root)
    }

    private static func addDAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlacksmithHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAPStems(on root: SCNNode) {
        if root.childNode(withName: "htDAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlacksmithHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlacksmithHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAPBees(on root: SCNNode) {
        if root.childNode(withName: "htDAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlacksmithHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAPDew(on root: SCNNode) {
        if root.childNode(withName: "htDAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlacksmithHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlacksmithHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlacksmithHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAPStone(on root: SCNNode) {
        if root.childNode(withName: "htDAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlacksmithHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlacksmithHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlacksmithHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAPBase(on root: SCNNode) {
        if root.childNode(withName: "htDAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlacksmithHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlacksmithHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlacksmithHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
