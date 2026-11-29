import SceneKit
import UIKit

/// Soft HT SoftOkra accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOkraLook3D {

    static func applyAll(on root: SCNNode) {{
        addOkrBlooms(on: root)
        addOkrStems(on: root)
        addOkrLeaves(on: root)
        addOkrBees(on: root)
        addOkrDew(on: root)
        addOkrGrass(on: root)
        addOkrButterfly(on: root)
        addOkrStone(on: root)
        addOkrSoil(on: root)
        addOkrCloth(on: root)
        addOkrBase(on: root)
        addOkrShadow(on: root)
        polishSoftOkraMaterials(on: root)
    }

    private static func addOkrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOkrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOkraBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkrStems(on root: SCNNode) {
        if root.childNode(withName: "htOkrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOkraStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOkrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOkraLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOkrBees(on root: SCNNode) {
        if root.childNode(withName: "htOkrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOkraBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkrDew(on root: SCNNode) {
        if root.childNode(withName: "htOkrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOkraDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOkrGrass(on root: SCNNode) {
        if root.childNode(withName: "htOkrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOkraGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOkrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOkrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOkraButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOkrStone(on root: SCNNode) {
        if root.childNode(withName: "htOkrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOkraStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOkrSoil(on root: SCNNode) {
        if root.childNode(withName: "htOkrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOkraSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkrCloth(on root: SCNNode) {
        if root.childNode(withName: "htOkrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOkraCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkrBase(on root: SCNNode) {
        if root.childNode(withName: "htOkrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOkraBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOkrShadow(on root: SCNNode) {
        if root.childNode(withName: "htOkrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOkrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOkraShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOkraMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
