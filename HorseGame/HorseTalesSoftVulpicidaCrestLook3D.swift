import SceneKit
import UIKit

/// Soft HT SoftVulpicidaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVulpicidaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTajBlooms(on: root)
        addTajStems(on: root)
        addTajLeaves(on: root)
        addTajBees(on: root)
        addTajDew(on: root)
        addTajGrass(on: root)
        addTajButterfly(on: root)
        addTajStone(on: root)
        addTajSoil(on: root)
        addTajCloth(on: root)
        addTajBase(on: root)
        addTajShadow(on: root)
        polishSoftVulpicidaCrestMaterials(on: root)
    }

    private static func addTajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVulpicidaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTajStems(on root: SCNNode) {
        if root.childNode(withName: "htTajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVulpicidaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVulpicidaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTajBees(on root: SCNNode) {
        if root.childNode(withName: "htTajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVulpicidaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTajDew(on root: SCNNode) {
        if root.childNode(withName: "htTajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVulpicidaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTajGrass(on root: SCNNode) {
        if root.childNode(withName: "htTajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVulpicidaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVulpicidaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTajStone(on root: SCNNode) {
        if root.childNode(withName: "htTajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVulpicidaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTajSoil(on root: SCNNode) {
        if root.childNode(withName: "htTajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVulpicidaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTajCloth(on root: SCNNode) {
        if root.childNode(withName: "htTajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVulpicidaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTajBase(on root: SCNNode) {
        if root.childNode(withName: "htTajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVulpicidaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTajShadow(on root: SCNNode) {
        if root.childNode(withName: "htTajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTajShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVulpicidaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVulpicidaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
