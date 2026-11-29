import SceneKit
import UIKit

/// Soft HT SoftClubmossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClubmossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCluBlooms(on: root)
        addCluStems(on: root)
        addCluLeaves(on: root)
        addCluBees(on: root)
        addCluDew(on: root)
        addCluGrass(on: root)
        addCluButterfly(on: root)
        addCluStone(on: root)
        addCluSoil(on: root)
        addCluCloth(on: root)
        addCluBase(on: root)
        addCluShadow(on: root)
        polishSoftClubmossCrestMaterials(on: root)
    }

    private static func addCluBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCluBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClubmossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCluStems(on root: SCNNode) {
        if root.childNode(withName: "htCluStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClubmossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCluLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCluLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClubmossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCluBees(on root: SCNNode) {
        if root.childNode(withName: "htCluBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClubmossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCluDew(on root: SCNNode) {
        if root.childNode(withName: "htCluDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClubmossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCluGrass(on root: SCNNode) {
        if root.childNode(withName: "htCluGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClubmossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCluButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCluButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClubmossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCluStone(on root: SCNNode) {
        if root.childNode(withName: "htCluStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClubmossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCluSoil(on root: SCNNode) {
        if root.childNode(withName: "htCluSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClubmossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCluCloth(on root: SCNNode) {
        if root.childNode(withName: "htCluCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClubmossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCluBase(on root: SCNNode) {
        if root.childNode(withName: "htCluBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClubmossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCluShadow(on root: SCNNode) {
        if root.childNode(withName: "htCluShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCluShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClubmossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClubmossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
