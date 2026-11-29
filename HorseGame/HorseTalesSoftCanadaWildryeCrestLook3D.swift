import SceneKit
import UIKit

/// Soft HT SoftCanadaWildryeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanadaWildryeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCwrBlooms(on: root)
        addCwrStems(on: root)
        addCwrLeaves(on: root)
        addCwrBees(on: root)
        addCwrDew(on: root)
        addCwrGrass(on: root)
        addCwrButterfly(on: root)
        addCwrStone(on: root)
        addCwrSoil(on: root)
        addCwrCloth(on: root)
        addCwrBase(on: root)
        addCwrShadow(on: root)
        polishSoftCanadaWildryeCrestMaterials(on: root)
    }

    private static func addCwrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanadaWildryeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwrStems(on root: SCNNode) {
        if root.childNode(withName: "htCwrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanadaWildryeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanadaWildryeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwrBees(on root: SCNNode) {
        if root.childNode(withName: "htCwrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanadaWildryeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwrDew(on root: SCNNode) {
        if root.childNode(withName: "htCwrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanadaWildryeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwrGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanadaWildryeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanadaWildryeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwrStone(on root: SCNNode) {
        if root.childNode(withName: "htCwrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanadaWildryeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwrSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaWildryeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwrCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaWildryeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwrBase(on root: SCNNode) {
        if root.childNode(withName: "htCwrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaWildryeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwrShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwrShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaWildryeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanadaWildryeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
