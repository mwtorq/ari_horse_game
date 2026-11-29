import SceneKit
import UIKit

/// Soft HT SoftRyeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRyeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRyeBlooms(on: root)
        addRyeStems(on: root)
        addRyeLeaves(on: root)
        addRyeBees(on: root)
        addRyeDew(on: root)
        addRyeGrass(on: root)
        addRyeButterfly(on: root)
        addRyeStone(on: root)
        addRyeSoil(on: root)
        addRyeCloth(on: root)
        addRyeBase(on: root)
        addRyeShadow(on: root)
        polishSoftRyeCrestMaterials(on: root)
    }

    private static func addRyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRyeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyeStems(on root: SCNNode) {
        if root.childNode(withName: "htRyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRyeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRyeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRyeBees(on root: SCNNode) {
        if root.childNode(withName: "htRyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRyeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyeDew(on root: SCNNode) {
        if root.childNode(withName: "htRyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRyeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htRyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRyeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRyeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRyeStone(on root: SCNNode) {
        if root.childNode(withName: "htRyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRyeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htRyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRyeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htRyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRyeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyeBase(on root: SCNNode) {
        if root.childNode(withName: "htRyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRyeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htRyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRyeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRyeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRyeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
