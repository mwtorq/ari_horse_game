import SceneKit
import UIKit

/// Soft HT SoftIndigoBuntingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndigoBuntingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJNBlooms(on: root)
        addBJNStems(on: root)
        addBJNLeaves(on: root)
        addBJNBees(on: root)
        addBJNDew(on: root)
        addBJNGrass(on: root)
        addBJNButterfly(on: root)
        addBJNStone(on: root)
        addBJNSoil(on: root)
        addBJNCloth(on: root)
        addBJNBase(on: root)
        addBJNShadow(on: root)
        polishSoftIndigoBuntingMossCrestMaterials(on: root)
    }

    private static func addBJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndigoBuntingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJNStems(on root: SCNNode) {
        if root.childNode(withName: "htBJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndigoBuntingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndigoBuntingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJNBees(on root: SCNNode) {
        if root.childNode(withName: "htBJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndigoBuntingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJNDew(on root: SCNNode) {
        if root.childNode(withName: "htBJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndigoBuntingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndigoBuntingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndigoBuntingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJNStone(on root: SCNNode) {
        if root.childNode(withName: "htBJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndigoBuntingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndigoBuntingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndigoBuntingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJNBase(on root: SCNNode) {
        if root.childNode(withName: "htBJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndigoBuntingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIndigoBuntingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndigoBuntingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
