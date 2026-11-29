import SceneKit
import UIKit

/// Soft HT SoftBeardlessWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeardlessWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBlwBlooms(on: root)
        addBlwStems(on: root)
        addBlwLeaves(on: root)
        addBlwBees(on: root)
        addBlwDew(on: root)
        addBlwGrass(on: root)
        addBlwButterfly(on: root)
        addBlwStone(on: root)
        addBlwSoil(on: root)
        addBlwCloth(on: root)
        addBlwBase(on: root)
        addBlwShadow(on: root)
        polishSoftBeardlessWheatCrestMaterials(on: root)
    }

    private static func addBlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeardlessWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlwStems(on root: SCNNode) {
        if root.childNode(withName: "htBlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeardlessWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeardlessWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlwBees(on root: SCNNode) {
        if root.childNode(withName: "htBlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeardlessWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlwDew(on root: SCNNode) {
        if root.childNode(withName: "htBlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeardlessWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeardlessWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeardlessWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlwStone(on root: SCNNode) {
        if root.childNode(withName: "htBlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeardlessWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardlessWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardlessWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlwBase(on root: SCNNode) {
        if root.childNode(withName: "htBlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardlessWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardlessWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeardlessWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
