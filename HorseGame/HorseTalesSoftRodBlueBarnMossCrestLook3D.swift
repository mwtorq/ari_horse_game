import SceneKit
import UIKit

/// Soft HT SoftRodBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKILBlooms(on: root)
        addKILStems(on: root)
        addKILLeaves(on: root)
        addKILBees(on: root)
        addKILDew(on: root)
        addKILGrass(on: root)
        addKILButterfly(on: root)
        addKILStone(on: root)
        addKILSoil(on: root)
        addKILCloth(on: root)
        addKILBase(on: root)
        addKILShadow(on: root)
        polishSoftRodBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKILStems(on root: SCNNode) {
        if root.childNode(withName: "htKILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKILBees(on root: SCNNode) {
        if root.childNode(withName: "htKILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKILDew(on root: SCNNode) {
        if root.childNode(withName: "htKILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKILGrass(on root: SCNNode) {
        if root.childNode(withName: "htKILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKILStone(on root: SCNNode) {
        if root.childNode(withName: "htKILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKILSoil(on root: SCNNode) {
        if root.childNode(withName: "htKILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKILCloth(on root: SCNNode) {
        if root.childNode(withName: "htKILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKILBase(on root: SCNNode) {
        if root.childNode(withName: "htKILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKILShadow(on root: SCNNode) {
        if root.childNode(withName: "htKILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKILShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
