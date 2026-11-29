import SceneKit
import UIKit

/// Soft HT SoftTarragon accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTarragonLook3D {

    static func applyAll(on root: SCNNode) {
        addTrgBlooms(on: root)
        addTrgStems(on: root)
        addTrgLeaves(on: root)
        addTrgBees(on: root)
        addTrgDew(on: root)
        addTrgGrass(on: root)
        addTrgButterfly(on: root)
        addTrgStone(on: root)
        addTrgSoil(on: root)
        addTrgCloth(on: root)
        addTrgBase(on: root)
        addTrgShadow(on: root)
        polishSoftTarragonMaterials(on: root)
    }

    private static func addTrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTarragonBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrgStems(on root: SCNNode) {
        if root.childNode(withName: "htTrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTarragonStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTarragonLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrgBees(on root: SCNNode) {
        if root.childNode(withName: "htTrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTarragonBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrgDew(on root: SCNNode) {
        if root.childNode(withName: "htTrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTarragonDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTarragonGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTarragonButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrgStone(on root: SCNNode) {
        if root.childNode(withName: "htTrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTarragonStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrgBase(on root: SCNNode) {
        if root.childNode(withName: "htTrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTarragonShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTarragonMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
