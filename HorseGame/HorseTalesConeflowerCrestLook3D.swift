import SceneKit
import UIKit

/// Soft HT ConeflowerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesConeflowerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCnfBlooms(on: root)
        addCnfStems(on: root)
        addCnfLeaves(on: root)
        addCnfBees(on: root)
        addCnfDew(on: root)
        addCnfGrass(on: root)
        addCnfButterfly(on: root)
        addCnfStone(on: root)
        addCnfSoil(on: root)
        addCnfCloth(on: root)
        addCnfBase(on: root)
        addCnfShadow(on: root)
        polishConeflowerCrestMaterials(on: root)
    }

    private static func addCnfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.coneflowerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.22, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnfStems(on root: SCNNode) {
        if root.childNode(withName: "htCnfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.coneflowerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.11, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.coneflowerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.25, p.z + -0.39999999999999997)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnfBees(on root: SCNNode) {
        if root.childNode(withName: "htCnfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.coneflowerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.30000000000000004 + Float(i) * 0.12, 0.32, p.z + -0.24999999999999997)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnfDew(on root: SCNNode) {
        if root.childNode(withName: "htCnfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.coneflowerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.35000000000000003 + Float(i) * 0.08, 0.12, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnfGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.coneflowerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.5 + Float(i) * 0.1, 0.24, p.z + -0.44999999999999996)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.coneflowerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.2, 0.38, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnfStone(on root: SCNNode) {
        if root.childNode(withName: "htCnfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.coneflowerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i) * 0.18, 0.05, p.z + -0.19999999999999998)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnfSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.coneflowerCrestSoil()
        so.position = SCNVector3(p.x + -0.25, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCnfCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.coneflowerCrestCloth()
        c.position = SCNVector3(p.x + -0.25, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCnfBase(on root: SCNNode) {
        if root.childNode(withName: "htCnfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.coneflowerCrestBase()
        b.position = SCNVector3(p.x + -0.25, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCnfShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.coneflowerCrestShadow()
        sh.position = SCNVector3(p.x + -0.25, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishConeflowerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
