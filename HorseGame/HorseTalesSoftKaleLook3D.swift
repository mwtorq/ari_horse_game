import SceneKit
import UIKit

/// Soft HT SoftKale accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKaleLook3D {

    static func applyAll(on root: SCNNode) {{
        addKalBlooms(on: root)
        addKalStems(on: root)
        addKalLeaves(on: root)
        addKalBees(on: root)
        addKalDew(on: root)
        addKalGrass(on: root)
        addKalButterfly(on: root)
        addKalStone(on: root)
        addKalSoil(on: root)
        addKalCloth(on: root)
        addKalBase(on: root)
        addKalShadow(on: root)
        polishSoftKaleMaterials(on: root)
    }

    private static func addKalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKaleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKalStems(on root: SCNNode) {
        if root.childNode(withName: "htKalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKaleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKaleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKalBees(on root: SCNNode) {
        if root.childNode(withName: "htKalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKaleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKalDew(on root: SCNNode) {
        if root.childNode(withName: "htKalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKaleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKalGrass(on root: SCNNode) {
        if root.childNode(withName: "htKalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKaleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKaleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKalStone(on root: SCNNode) {
        if root.childNode(withName: "htKalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKaleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKalSoil(on root: SCNNode) {
        if root.childNode(withName: "htKalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKalCloth(on root: SCNNode) {
        if root.childNode(withName: "htKalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKalBase(on root: SCNNode) {
        if root.childNode(withName: "htKalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKalShadow(on root: SCNNode) {
        if root.childNode(withName: "htKalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKalShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKaleMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
