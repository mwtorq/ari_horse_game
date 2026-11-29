import SceneKit
import UIKit

/// Soft HT SoftUrethaneAdhesiveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUrethaneAdhesiveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESHBlooms(on: root)
        addESHStems(on: root)
        addESHLeaves(on: root)
        addESHBees(on: root)
        addESHDew(on: root)
        addESHGrass(on: root)
        addESHButterfly(on: root)
        addESHStone(on: root)
        addESHSoil(on: root)
        addESHCloth(on: root)
        addESHBase(on: root)
        addESHShadow(on: root)
        polishSoftUrethaneAdhesiveMossCrestMaterials(on: root)
    }

    private static func addESHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUrethaneAdhesiveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESHStems(on root: SCNNode) {
        if root.childNode(withName: "htESHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUrethaneAdhesiveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUrethaneAdhesiveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESHBees(on root: SCNNode) {
        if root.childNode(withName: "htESHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUrethaneAdhesiveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESHDew(on root: SCNNode) {
        if root.childNode(withName: "htESHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUrethaneAdhesiveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESHGrass(on root: SCNNode) {
        if root.childNode(withName: "htESHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUrethaneAdhesiveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUrethaneAdhesiveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESHStone(on root: SCNNode) {
        if root.childNode(withName: "htESHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUrethaneAdhesiveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESHSoil(on root: SCNNode) {
        if root.childNode(withName: "htESHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUrethaneAdhesiveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESHCloth(on root: SCNNode) {
        if root.childNode(withName: "htESHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUrethaneAdhesiveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESHBase(on root: SCNNode) {
        if root.childNode(withName: "htESHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUrethaneAdhesiveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESHShadow(on root: SCNNode) {
        if root.childNode(withName: "htESHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUrethaneAdhesiveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUrethaneAdhesiveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
