import SceneKit
import UIKit

/// Soft HT SoftCarnival accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarnivalLook3D {

    static func applyAll(on root: SCNNode) {{

        addCrnBlooms(on: root)
        addCrnStems(on: root)
        addCrnLeaves(on: root)
        addCrnBees(on: root)
        addCrnDew(on: root)
        addCrnGrass(on: root)
        addCrnButterfly(on: root)
        addCrnStone(on: root)
        addCrnSoil(on: root)
        addCrnCloth(on: root)
        addCrnBase(on: root)
        addCrnShadow(on: root)
        polishSoftCarnivalMaterials(on: root)
    }

    private static func addCrnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarnivalBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrnStems(on root: SCNNode) {
        if root.childNode(withName: "htCrnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarnivalStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarnivalLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrnBees(on root: SCNNode) {
        if root.childNode(withName: "htCrnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarnivalBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrnDew(on root: SCNNode) {
        if root.childNode(withName: "htCrnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarnivalDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrnGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarnivalGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarnivalButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrnStone(on root: SCNNode) {
        if root.childNode(withName: "htCrnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarnivalStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrnSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarnivalSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrnCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarnivalCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrnBase(on root: SCNNode) {
        if root.childNode(withName: "htCrnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarnivalBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrnShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarnivalShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarnivalMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
