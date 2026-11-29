import SceneKit
import UIKit

/// Soft HT SoftPotato accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPotatoLook3D {

    static func applyAll(on root: SCNNode) {
        addPtoBlooms(on: root)
        addPtoStems(on: root)
        addPtoLeaves(on: root)
        addPtoBees(on: root)
        addPtoDew(on: root)
        addPtoGrass(on: root)
        addPtoButterfly(on: root)
        addPtoStone(on: root)
        addPtoSoil(on: root)
        addPtoCloth(on: root)
        addPtoBase(on: root)
        addPtoShadow(on: root)
        polishSoftPotatoMaterials(on: root)
    }

    private static func addPtoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPtoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPotatoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtoStems(on root: SCNNode) {
        if root.childNode(withName: "htPtoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPotatoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPtoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPotatoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPtoBees(on root: SCNNode) {
        if root.childNode(withName: "htPtoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPotatoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtoDew(on root: SCNNode) {
        if root.childNode(withName: "htPtoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPotatoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPtoGrass(on root: SCNNode) {
        if root.childNode(withName: "htPtoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPotatoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPtoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPtoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPotatoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtoStone(on root: SCNNode) {
        if root.childNode(withName: "htPtoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPotatoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtoSoil(on root: SCNNode) {
        if root.childNode(withName: "htPtoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtoCloth(on root: SCNNode) {
        if root.childNode(withName: "htPtoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtoBase(on root: SCNNode) {
        if root.childNode(withName: "htPtoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtoShadow(on root: SCNNode) {
        if root.childNode(withName: "htPtoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPotatoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPotatoMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
