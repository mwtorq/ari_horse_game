import SceneKit
import UIKit

/// Soft HT SoftEggplant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggplantLook3D {

    static func applyAll(on root: SCNNode) {{
        addEgpBlooms(on: root)
        addEgpStems(on: root)
        addEgpLeaves(on: root)
        addEgpBees(on: root)
        addEgpDew(on: root)
        addEgpGrass(on: root)
        addEgpButterfly(on: root)
        addEgpStone(on: root)
        addEgpSoil(on: root)
        addEgpCloth(on: root)
        addEgpBase(on: root)
        addEgpShadow(on: root)
        polishSoftEggplantMaterials(on: root)
    }

    private static func addEgpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEgpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggplantBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgpStems(on root: SCNNode) {
        if root.childNode(withName: "htEgpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggplantStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEgpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEgpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggplantLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEgpBees(on root: SCNNode) {
        if root.childNode(withName: "htEgpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggplantBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgpDew(on root: SCNNode) {
        if root.childNode(withName: "htEgpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggplantDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEgpGrass(on root: SCNNode) {
        if root.childNode(withName: "htEgpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggplantGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEgpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEgpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggplantButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgpStone(on root: SCNNode) {
        if root.childNode(withName: "htEgpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggplantStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEgpSoil(on root: SCNNode) {
        if root.childNode(withName: "htEgpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgpCloth(on root: SCNNode) {
        if root.childNode(withName: "htEgpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgpBase(on root: SCNNode) {
        if root.childNode(withName: "htEgpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgpShadow(on root: SCNNode) {
        if root.childNode(withName: "htEgpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEggplantShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggplantMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
