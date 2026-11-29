import SceneKit
import UIKit

/// Soft HT SoftCrossTieSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDLBlooms(on: root)
        addHDLStems(on: root)
        addHDLLeaves(on: root)
        addHDLBees(on: root)
        addHDLDew(on: root)
        addHDLGrass(on: root)
        addHDLButterfly(on: root)
        addHDLStone(on: root)
        addHDLSoil(on: root)
        addHDLCloth(on: root)
        addHDLBase(on: root)
        addHDLShadow(on: root)
        polishSoftCrossTieSpongeMossCrestMaterials(on: root)
    }

    private static func addHDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDLStems(on root: SCNNode) {
        if root.childNode(withName: "htHDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDLBees(on root: SCNNode) {
        if root.childNode(withName: "htHDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDLDew(on root: SCNNode) {
        if root.childNode(withName: "htHDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDLStone(on root: SCNNode) {
        if root.childNode(withName: "htHDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDLBase(on root: SCNNode) {
        if root.childNode(withName: "htHDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
