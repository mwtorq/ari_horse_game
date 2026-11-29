import SceneKit
import UIKit

/// Soft HT SoftInlandSaltgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInlandSaltgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBppBlooms(on: root)
        addBppStems(on: root)
        addBppLeaves(on: root)
        addBppBees(on: root)
        addBppDew(on: root)
        addBppGrass(on: root)
        addBppButterfly(on: root)
        addBppStone(on: root)
        addBppSoil(on: root)
        addBppCloth(on: root)
        addBppBase(on: root)
        addBppShadow(on: root)
        polishSoftInlandSaltgrassCrestMaterials(on: root)
    }

    private static func addBppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInlandSaltgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBppStems(on root: SCNNode) {
        if root.childNode(withName: "htBppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInlandSaltgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInlandSaltgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBppBees(on root: SCNNode) {
        if root.childNode(withName: "htBppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInlandSaltgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBppDew(on root: SCNNode) {
        if root.childNode(withName: "htBppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInlandSaltgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBppGrass(on root: SCNNode) {
        if root.childNode(withName: "htBppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInlandSaltgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInlandSaltgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBppStone(on root: SCNNode) {
        if root.childNode(withName: "htBppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInlandSaltgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBppSoil(on root: SCNNode) {
        if root.childNode(withName: "htBppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInlandSaltgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBppCloth(on root: SCNNode) {
        if root.childNode(withName: "htBppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInlandSaltgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBppBase(on root: SCNNode) {
        if root.childNode(withName: "htBppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInlandSaltgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBppShadow(on root: SCNNode) {
        if root.childNode(withName: "htBppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBppShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInlandSaltgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInlandSaltgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
