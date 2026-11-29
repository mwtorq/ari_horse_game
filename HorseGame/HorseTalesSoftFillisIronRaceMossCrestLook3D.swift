import SceneKit
import UIKit

/// Soft HT SoftFillisIronRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFillisIronRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNABlooms(on: root)
        addGNAStems(on: root)
        addGNALeaves(on: root)
        addGNABees(on: root)
        addGNADew(on: root)
        addGNAGrass(on: root)
        addGNAButterfly(on: root)
        addGNAStone(on: root)
        addGNASoil(on: root)
        addGNACloth(on: root)
        addGNABase(on: root)
        addGNAShadow(on: root)
        polishSoftFillisIronRaceMossCrestMaterials(on: root)
    }

    private static func addGNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFillisIronRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNAStems(on root: SCNNode) {
        if root.childNode(withName: "htGNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFillisIronRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFillisIronRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNABees(on root: SCNNode) {
        if root.childNode(withName: "htGNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFillisIronRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNADew(on root: SCNNode) {
        if root.childNode(withName: "htGNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFillisIronRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFillisIronRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFillisIronRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNAStone(on root: SCNNode) {
        if root.childNode(withName: "htGNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFillisIronRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNASoil(on root: SCNNode) {
        if root.childNode(withName: "htGNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFillisIronRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNACloth(on root: SCNNode) {
        if root.childNode(withName: "htGNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFillisIronRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNABase(on root: SCNNode) {
        if root.childNode(withName: "htGNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFillisIronRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFillisIronRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFillisIronRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
