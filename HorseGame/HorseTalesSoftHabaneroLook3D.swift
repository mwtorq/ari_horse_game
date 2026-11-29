import SceneKit
import UIKit

/// Soft HT SoftHabanero accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHabaneroLook3D {

    static func applyAll(on root: SCNNode) {{
        addHabBlooms(on: root)
        addHabStems(on: root)
        addHabLeaves(on: root)
        addHabBees(on: root)
        addHabDew(on: root)
        addHabGrass(on: root)
        addHabButterfly(on: root)
        addHabStone(on: root)
        addHabSoil(on: root)
        addHabCloth(on: root)
        addHabBase(on: root)
        addHabShadow(on: root)
        polishSoftHabaneroMaterials(on: root)
    }

    private static func addHabBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHabBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHabaneroBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHabStems(on root: SCNNode) {
        if root.childNode(withName: "htHabStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHabaneroStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHabLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHabLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHabaneroLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHabBees(on root: SCNNode) {
        if root.childNode(withName: "htHabBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHabaneroBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHabDew(on root: SCNNode) {
        if root.childNode(withName: "htHabDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHabaneroDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHabGrass(on root: SCNNode) {
        if root.childNode(withName: "htHabGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHabaneroGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHabButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHabButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHabaneroButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHabStone(on root: SCNNode) {
        if root.childNode(withName: "htHabStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHabaneroStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHabSoil(on root: SCNNode) {
        if root.childNode(withName: "htHabSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHabaneroSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHabCloth(on root: SCNNode) {
        if root.childNode(withName: "htHabCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHabaneroCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHabBase(on root: SCNNode) {
        if root.childNode(withName: "htHabBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHabaneroBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHabShadow(on root: SCNNode) {
        if root.childNode(withName: "htHabShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHabShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHabaneroShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHabaneroMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
