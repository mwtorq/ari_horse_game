import SceneKit
import UIKit

/// Soft HT SoftCauliflower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCauliflowerLook3D {

    static func applyAll(on root: SCNNode) {{
        addScfBlooms(on: root)
        addScfStems(on: root)
        addScfLeaves(on: root)
        addScfBees(on: root)
        addScfDew(on: root)
        addScfGrass(on: root)
        addScfButterfly(on: root)
        addScfStone(on: root)
        addScfSoil(on: root)
        addScfCloth(on: root)
        addScfBase(on: root)
        addScfShadow(on: root)
        polishSoftCauliflowerMaterials(on: root)
    }

    private static func addScfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCauliflowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScfStems(on root: SCNNode) {
        if root.childNode(withName: "htScfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCauliflowerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCauliflowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScfBees(on root: SCNNode) {
        if root.childNode(withName: "htScfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCauliflowerBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScfDew(on root: SCNNode) {
        if root.childNode(withName: "htScfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCauliflowerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScfGrass(on root: SCNNode) {
        if root.childNode(withName: "htScfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCauliflowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCauliflowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScfStone(on root: SCNNode) {
        if root.childNode(withName: "htScfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCauliflowerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScfSoil(on root: SCNNode) {
        if root.childNode(withName: "htScfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScfCloth(on root: SCNNode) {
        if root.childNode(withName: "htScfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScfBase(on root: SCNNode) {
        if root.childNode(withName: "htScfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScfShadow(on root: SCNNode) {
        if root.childNode(withName: "htScfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCauliflowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
