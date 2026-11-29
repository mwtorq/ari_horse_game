import SceneKit
import UIKit

/// Soft HT SoftRollerSpinnerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerSpinnerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDILBlooms(on: root)
        addDILStems(on: root)
        addDILLeaves(on: root)
        addDILBees(on: root)
        addDILDew(on: root)
        addDILGrass(on: root)
        addDILButterfly(on: root)
        addDILStone(on: root)
        addDILSoil(on: root)
        addDILCloth(on: root)
        addDILBase(on: root)
        addDILShadow(on: root)
        polishSoftRollerSpinnerMossCrestMaterials(on: root)
    }

    private static func addDILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerSpinnerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDILStems(on root: SCNNode) {
        if root.childNode(withName: "htDILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerSpinnerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerSpinnerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDILBees(on root: SCNNode) {
        if root.childNode(withName: "htDILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerSpinnerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDILDew(on root: SCNNode) {
        if root.childNode(withName: "htDILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerSpinnerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDILGrass(on root: SCNNode) {
        if root.childNode(withName: "htDILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerSpinnerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerSpinnerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDILStone(on root: SCNNode) {
        if root.childNode(withName: "htDILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerSpinnerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDILSoil(on root: SCNNode) {
        if root.childNode(withName: "htDILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollerSpinnerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDILCloth(on root: SCNNode) {
        if root.childNode(withName: "htDILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollerSpinnerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDILBase(on root: SCNNode) {
        if root.childNode(withName: "htDILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollerSpinnerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDILShadow(on root: SCNNode) {
        if root.childNode(withName: "htDILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDILShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollerSpinnerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerSpinnerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
