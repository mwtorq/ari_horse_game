import SceneKit
import UIKit

/// Soft HT SoftCherryTomato accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCherryTomatoLook3D {

    static func applyAll(on root: SCNNode) {{
        addCtmBlooms(on: root)
        addCtmStems(on: root)
        addCtmLeaves(on: root)
        addCtmBees(on: root)
        addCtmDew(on: root)
        addCtmGrass(on: root)
        addCtmButterfly(on: root)
        addCtmStone(on: root)
        addCtmSoil(on: root)
        addCtmCloth(on: root)
        addCtmBase(on: root)
        addCtmShadow(on: root)
        polishSoftCherryTomatoMaterials(on: root)
    }

    private static func addCtmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCherryTomatoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtmStems(on root: SCNNode) {
        if root.childNode(withName: "htCtmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCherryTomatoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCherryTomatoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtmBees(on root: SCNNode) {
        if root.childNode(withName: "htCtmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCherryTomatoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtmDew(on root: SCNNode) {
        if root.childNode(withName: "htCtmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCherryTomatoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtmGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCherryTomatoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCherryTomatoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtmStone(on root: SCNNode) {
        if root.childNode(withName: "htCtmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCherryTomatoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtmSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherryTomatoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtmCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherryTomatoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtmBase(on root: SCNNode) {
        if root.childNode(withName: "htCtmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherryTomatoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtmShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherryTomatoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCherryTomatoMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
