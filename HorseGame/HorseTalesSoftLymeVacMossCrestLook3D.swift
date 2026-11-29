import SceneKit
import UIKit

/// Soft HT SoftLymeVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLymeVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKZBlooms(on: root)
        addCKZStems(on: root)
        addCKZLeaves(on: root)
        addCKZBees(on: root)
        addCKZDew(on: root)
        addCKZGrass(on: root)
        addCKZButterfly(on: root)
        addCKZStone(on: root)
        addCKZSoil(on: root)
        addCKZCloth(on: root)
        addCKZBase(on: root)
        addCKZShadow(on: root)
        polishSoftLymeVacMossCrestMaterials(on: root)
    }

    private static func addCKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLymeVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKZStems(on root: SCNNode) {
        if root.childNode(withName: "htCKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLymeVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLymeVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKZBees(on root: SCNNode) {
        if root.childNode(withName: "htCKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLymeVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKZDew(on root: SCNNode) {
        if root.childNode(withName: "htCKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLymeVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLymeVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLymeVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKZStone(on root: SCNNode) {
        if root.childNode(withName: "htCKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLymeVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLymeVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLymeVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKZBase(on root: SCNNode) {
        if root.childNode(withName: "htCKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLymeVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLymeVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLymeVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
