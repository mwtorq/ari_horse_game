import SceneKit
import UIKit

/// Soft HT SoftTomato accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTomatoLook3D {

    static func applyAll(on root: SCNNode) {{
        addTmtBlooms(on: root)
        addTmtStems(on: root)
        addTmtLeaves(on: root)
        addTmtBees(on: root)
        addTmtDew(on: root)
        addTmtGrass(on: root)
        addTmtButterfly(on: root)
        addTmtStone(on: root)
        addTmtSoil(on: root)
        addTmtCloth(on: root)
        addTmtBase(on: root)
        addTmtShadow(on: root)
        polishSoftTomatoMaterials(on: root)
    }

    private static func addTmtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTmtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTomatoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmtStems(on root: SCNNode) {
        if root.childNode(withName: "htTmtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTomatoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTmtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTomatoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTmtBees(on root: SCNNode) {
        if root.childNode(withName: "htTmtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTomatoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmtDew(on root: SCNNode) {
        if root.childNode(withName: "htTmtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTomatoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTmtGrass(on root: SCNNode) {
        if root.childNode(withName: "htTmtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTomatoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTmtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTmtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTomatoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmtStone(on root: SCNNode) {
        if root.childNode(withName: "htTmtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTomatoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmtSoil(on root: SCNNode) {
        if root.childNode(withName: "htTmtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTomatoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmtCloth(on root: SCNNode) {
        if root.childNode(withName: "htTmtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTomatoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmtBase(on root: SCNNode) {
        if root.childNode(withName: "htTmtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTomatoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmtShadow(on root: SCNNode) {
        if root.childNode(withName: "htTmtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTomatoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTomatoMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
