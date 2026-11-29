import SceneKit
import UIKit

/// Soft HT SoftBluegrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluegrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBlgBlooms(on: root)
        addBlgStems(on: root)
        addBlgLeaves(on: root)
        addBlgBees(on: root)
        addBlgDew(on: root)
        addBlgGrass(on: root)
        addBlgButterfly(on: root)
        addBlgStone(on: root)
        addBlgSoil(on: root)
        addBlgCloth(on: root)
        addBlgBase(on: root)
        addBlgShadow(on: root)
        polishSoftBluegrassCrestMaterials(on: root)
    }

    private static func addBlgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluegrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlgStems(on root: SCNNode) {
        if root.childNode(withName: "htBlgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluegrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluegrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlgBees(on root: SCNNode) {
        if root.childNode(withName: "htBlgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluegrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlgDew(on root: SCNNode) {
        if root.childNode(withName: "htBlgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluegrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlgGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluegrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluegrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlgStone(on root: SCNNode) {
        if root.childNode(withName: "htBlgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluegrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlgSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBluegrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlgCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBluegrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlgBase(on root: SCNNode) {
        if root.childNode(withName: "htBlgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBluegrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlgShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBluegrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluegrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
