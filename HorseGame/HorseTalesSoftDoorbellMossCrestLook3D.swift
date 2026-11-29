import SceneKit
import UIKit

/// Soft HT SoftDoorbellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoorbellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJajBlooms(on: root)
        addJajStems(on: root)
        addJajLeaves(on: root)
        addJajBees(on: root)
        addJajDew(on: root)
        addJajGrass(on: root)
        addJajButterfly(on: root)
        addJajStone(on: root)
        addJajSoil(on: root)
        addJajCloth(on: root)
        addJajBase(on: root)
        addJajShadow(on: root)
        polishSoftDoorbellMossCrestMaterials(on: root)
    }

    private static func addJajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoorbellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJajStems(on root: SCNNode) {
        if root.childNode(withName: "htJajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoorbellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoorbellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJajBees(on root: SCNNode) {
        if root.childNode(withName: "htJajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoorbellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJajDew(on root: SCNNode) {
        if root.childNode(withName: "htJajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoorbellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJajGrass(on root: SCNNode) {
        if root.childNode(withName: "htJajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoorbellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoorbellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJajStone(on root: SCNNode) {
        if root.childNode(withName: "htJajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoorbellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJajSoil(on root: SCNNode) {
        if root.childNode(withName: "htJajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDoorbellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJajCloth(on root: SCNNode) {
        if root.childNode(withName: "htJajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDoorbellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJajBase(on root: SCNNode) {
        if root.childNode(withName: "htJajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDoorbellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJajShadow(on root: SCNNode) {
        if root.childNode(withName: "htJajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJajShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDoorbellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoorbellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
