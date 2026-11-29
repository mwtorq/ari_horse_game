import SceneKit
import UIKit

/// Soft HT SoftPoblano accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoblanoLook3D {

    static func applyAll(on root: SCNNode) {{
        addPobBlooms(on: root)
        addPobStems(on: root)
        addPobLeaves(on: root)
        addPobBees(on: root)
        addPobDew(on: root)
        addPobGrass(on: root)
        addPobButterfly(on: root)
        addPobStone(on: root)
        addPobSoil(on: root)
        addPobCloth(on: root)
        addPobBase(on: root)
        addPobShadow(on: root)
        polishSoftPoblanoMaterials(on: root)
    }

    private static func addPobBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPobBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoblanoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPobStems(on root: SCNNode) {
        if root.childNode(withName: "htPobStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoblanoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPobLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPobLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoblanoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPobBees(on root: SCNNode) {
        if root.childNode(withName: "htPobBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoblanoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPobDew(on root: SCNNode) {
        if root.childNode(withName: "htPobDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoblanoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPobGrass(on root: SCNNode) {
        if root.childNode(withName: "htPobGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoblanoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPobButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPobButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoblanoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPobStone(on root: SCNNode) {
        if root.childNode(withName: "htPobStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoblanoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPobSoil(on root: SCNNode) {
        if root.childNode(withName: "htPobSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoblanoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPobCloth(on root: SCNNode) {
        if root.childNode(withName: "htPobCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoblanoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPobBase(on root: SCNNode) {
        if root.childNode(withName: "htPobBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoblanoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPobShadow(on root: SCNNode) {
        if root.childNode(withName: "htPobShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPobShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoblanoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoblanoMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
