import SceneKit
import UIKit

/// Soft HT SoftCabbage accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCabbageLook3D {

    static func applyAll(on root: SCNNode) {{
        addCbgBlooms(on: root)
        addCbgStems(on: root)
        addCbgLeaves(on: root)
        addCbgBees(on: root)
        addCbgDew(on: root)
        addCbgGrass(on: root)
        addCbgButterfly(on: root)
        addCbgStone(on: root)
        addCbgSoil(on: root)
        addCbgCloth(on: root)
        addCbgBase(on: root)
        addCbgShadow(on: root)
        polishSoftCabbageMaterials(on: root)
    }

    private static func addCbgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCabbageBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbgStems(on root: SCNNode) {
        if root.childNode(withName: "htCbgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCabbageStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCabbageLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbgBees(on root: SCNNode) {
        if root.childNode(withName: "htCbgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCabbageBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbgDew(on root: SCNNode) {
        if root.childNode(withName: "htCbgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCabbageDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbgGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCabbageGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCabbageButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbgStone(on root: SCNNode) {
        if root.childNode(withName: "htCbgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCabbageStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbgSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCabbageSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbgCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCabbageCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbgBase(on root: SCNNode) {
        if root.childNode(withName: "htCbgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCabbageBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbgShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCabbageShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCabbageMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
