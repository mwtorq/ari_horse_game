import SceneKit
import UIKit

/// Soft HT SoftDock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDockLook3D {

    static func applyAll(on root: SCNNode) {
        addDokBlooms(on: root)
        addDokStems(on: root)
        addDokLeaves(on: root)
        addDokBees(on: root)
        addDokDew(on: root)
        addDokGrass(on: root)
        addDokButterfly(on: root)
        addDokStone(on: root)
        addDokSoil(on: root)
        addDokCloth(on: root)
        addDokBase(on: root)
        addDokShadow(on: root)
        polishSoftDockMaterials(on: root)
    }

    private static func addDokBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDokBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDockBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDokStems(on root: SCNNode) {
        if root.childNode(withName: "htDokStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDockStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDokLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDokLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDockLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDokBees(on root: SCNNode) {
        if root.childNode(withName: "htDokBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDockBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDokDew(on root: SCNNode) {
        if root.childNode(withName: "htDokDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDockDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDokGrass(on root: SCNNode) {
        if root.childNode(withName: "htDokGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDockGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDokButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDokButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDockButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDokStone(on root: SCNNode) {
        if root.childNode(withName: "htDokStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDockStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDokSoil(on root: SCNNode) {
        if root.childNode(withName: "htDokSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDockSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDokCloth(on root: SCNNode) {
        if root.childNode(withName: "htDokCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDockCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDokBase(on root: SCNNode) {
        if root.childNode(withName: "htDokBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDockBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDokShadow(on root: SCNNode) {
        if root.childNode(withName: "htDokShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDokShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDockShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
