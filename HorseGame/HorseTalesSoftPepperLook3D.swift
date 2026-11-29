import SceneKit
import UIKit

/// Soft HT SoftPepper accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPepperLook3D {

    static func applyAll(on root: SCNNode) {{
        addPprBlooms(on: root)
        addPprStems(on: root)
        addPprLeaves(on: root)
        addPprBees(on: root)
        addPprDew(on: root)
        addPprGrass(on: root)
        addPprButterfly(on: root)
        addPprStone(on: root)
        addPprSoil(on: root)
        addPprCloth(on: root)
        addPprBase(on: root)
        addPprShadow(on: root)
        polishSoftPepperMaterials(on: root)
    }

    private static func addPprBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPprBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPepperBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPprStems(on root: SCNNode) {
        if root.childNode(withName: "htPprStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPepperStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPprLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPprLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPepperLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPprBees(on root: SCNNode) {
        if root.childNode(withName: "htPprBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPepperBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPprDew(on root: SCNNode) {
        if root.childNode(withName: "htPprDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPepperDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPprGrass(on root: SCNNode) {
        if root.childNode(withName: "htPprGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPepperGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPprButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPprButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPepperButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPprStone(on root: SCNNode) {
        if root.childNode(withName: "htPprStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPepperStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPprSoil(on root: SCNNode) {
        if root.childNode(withName: "htPprSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPepperSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPprCloth(on root: SCNNode) {
        if root.childNode(withName: "htPprCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPepperCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPprBase(on root: SCNNode) {
        if root.childNode(withName: "htPprBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPepperBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPprShadow(on root: SCNNode) {
        if root.childNode(withName: "htPprShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPprShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPepperShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPepperMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
