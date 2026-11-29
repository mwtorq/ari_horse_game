import SceneKit
import UIKit

/// Soft HT SoftCayenne accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCayenneLook3D {

    static func applyAll(on root: SCNNode) {{
        addCayBlooms(on: root)
        addCayStems(on: root)
        addCayLeaves(on: root)
        addCayBees(on: root)
        addCayDew(on: root)
        addCayGrass(on: root)
        addCayButterfly(on: root)
        addCayStone(on: root)
        addCaySoil(on: root)
        addCayCloth(on: root)
        addCayBase(on: root)
        addCayShadow(on: root)
        polishSoftCayenneMaterials(on: root)
    }

    private static func addCayBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCayBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCayenneBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCayStems(on root: SCNNode) {
        if root.childNode(withName: "htCayStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCayenneStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCayLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCayLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCayenneLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCayBees(on root: SCNNode) {
        if root.childNode(withName: "htCayBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCayenneBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCayDew(on root: SCNNode) {
        if root.childNode(withName: "htCayDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCayenneDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCayGrass(on root: SCNNode) {
        if root.childNode(withName: "htCayGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCayenneGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCayButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCayButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCayenneButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCayStone(on root: SCNNode) {
        if root.childNode(withName: "htCayStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCayenneStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCaySoil(on root: SCNNode) {
        if root.childNode(withName: "htCaySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCaySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCayenneSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCayCloth(on root: SCNNode) {
        if root.childNode(withName: "htCayCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCayenneCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCayBase(on root: SCNNode) {
        if root.childNode(withName: "htCayBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCayenneBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCayShadow(on root: SCNNode) {
        if root.childNode(withName: "htCayShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCayShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCayenneShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCayenneMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
