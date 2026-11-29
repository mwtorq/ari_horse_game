import SceneKit
import UIKit

/// Soft HT SoftBlackEyedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackEyedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBecBlooms(on: root)
        addBecStems(on: root)
        addBecLeaves(on: root)
        addBecBees(on: root)
        addBecDew(on: root)
        addBecGrass(on: root)
        addBecButterfly(on: root)
        addBecStone(on: root)
        addBecSoil(on: root)
        addBecCloth(on: root)
        addBecBase(on: root)
        addBecShadow(on: root)
        polishSoftBlackEyedCrestMaterials(on: root)
    }

    private static func addBecBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBecBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackEyedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBecStems(on root: SCNNode) {
        if root.childNode(withName: "htBecStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackEyedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBecLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBecLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackEyedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBecBees(on root: SCNNode) {
        if root.childNode(withName: "htBecBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackEyedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBecDew(on root: SCNNode) {
        if root.childNode(withName: "htBecDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackEyedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBecGrass(on root: SCNNode) {
        if root.childNode(withName: "htBecGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackEyedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBecButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBecButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackEyedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBecStone(on root: SCNNode) {
        if root.childNode(withName: "htBecStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackEyedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBecSoil(on root: SCNNode) {
        if root.childNode(withName: "htBecSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlackEyedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBecCloth(on root: SCNNode) {
        if root.childNode(withName: "htBecCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlackEyedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBecBase(on root: SCNNode) {
        if root.childNode(withName: "htBecBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlackEyedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBecShadow(on root: SCNNode) {
        if root.childNode(withName: "htBecShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBecShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlackEyedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackEyedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
