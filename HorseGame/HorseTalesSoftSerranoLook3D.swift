import SceneKit
import UIKit

/// Soft HT SoftSerrano accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSerranoLook3D {

    static func applyAll(on root: SCNNode) {{
        addSerBlooms(on: root)
        addSerStems(on: root)
        addSerLeaves(on: root)
        addSerBees(on: root)
        addSerDew(on: root)
        addSerGrass(on: root)
        addSerButterfly(on: root)
        addSerStone(on: root)
        addSerSoil(on: root)
        addSerCloth(on: root)
        addSerBase(on: root)
        addSerShadow(on: root)
        polishSoftSerranoMaterials(on: root)
    }

    private static func addSerBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSerBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSerranoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSerStems(on root: SCNNode) {
        if root.childNode(withName: "htSerStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSerranoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSerLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSerLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSerranoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSerBees(on root: SCNNode) {
        if root.childNode(withName: "htSerBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSerranoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSerDew(on root: SCNNode) {
        if root.childNode(withName: "htSerDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSerranoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSerGrass(on root: SCNNode) {
        if root.childNode(withName: "htSerGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSerranoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSerButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSerButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSerranoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSerStone(on root: SCNNode) {
        if root.childNode(withName: "htSerStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSerranoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSerSoil(on root: SCNNode) {
        if root.childNode(withName: "htSerSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSerranoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSerCloth(on root: SCNNode) {
        if root.childNode(withName: "htSerCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSerranoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSerBase(on root: SCNNode) {
        if root.childNode(withName: "htSerBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSerranoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSerShadow(on root: SCNNode) {
        if root.childNode(withName: "htSerShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSerShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSerranoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSerranoMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
