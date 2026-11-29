import SceneKit
import UIKit

/// Soft HT SoftCollard accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCollardLook3D {

    static func applyAll(on root: SCNNode) {{
        addColBlooms(on: root)
        addColStems(on: root)
        addColLeaves(on: root)
        addColBees(on: root)
        addColDew(on: root)
        addColGrass(on: root)
        addColButterfly(on: root)
        addColStone(on: root)
        addColSoil(on: root)
        addColCloth(on: root)
        addColBase(on: root)
        addColShadow(on: root)
        polishSoftCollardMaterials(on: root)
    }

    private static func addColBlooms(on root: SCNNode) {
        if root.childNode(withName: "htColBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCollardBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addColStems(on root: SCNNode) {
        if root.childNode(withName: "htColStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCollardStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addColLeaves(on root: SCNNode) {
        if root.childNode(withName: "htColLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCollardLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addColBees(on root: SCNNode) {
        if root.childNode(withName: "htColBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCollardBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addColDew(on root: SCNNode) {
        if root.childNode(withName: "htColDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCollardDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addColGrass(on root: SCNNode) {
        if root.childNode(withName: "htColGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCollardGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addColButterfly(on root: SCNNode) {
        if root.childNode(withName: "htColButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCollardButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addColStone(on root: SCNNode) {
        if root.childNode(withName: "htColStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCollardStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addColSoil(on root: SCNNode) {
        if root.childNode(withName: "htColSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addColCloth(on root: SCNNode) {
        if root.childNode(withName: "htColCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addColBase(on root: SCNNode) {
        if root.childNode(withName: "htColBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addColShadow(on root: SCNNode) {
        if root.childNode(withName: "htColShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htColShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCollardShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCollardMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
