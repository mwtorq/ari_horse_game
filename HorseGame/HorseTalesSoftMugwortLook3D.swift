import SceneKit
import UIKit

/// Soft HT SoftMugwort accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMugwortLook3D {

    static func applyAll(on root: SCNNode) {
        addMgwBlooms(on: root)
        addMgwStems(on: root)
        addMgwLeaves(on: root)
        addMgwBees(on: root)
        addMgwDew(on: root)
        addMgwGrass(on: root)
        addMgwButterfly(on: root)
        addMgwStone(on: root)
        addMgwSoil(on: root)
        addMgwCloth(on: root)
        addMgwBase(on: root)
        addMgwShadow(on: root)
        polishSoftMugwortMaterials(on: root)
    }

    private static func addMgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMugwortBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgwStems(on root: SCNNode) {
        if root.childNode(withName: "htMgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMugwortStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMugwortLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMgwBees(on root: SCNNode) {
        if root.childNode(withName: "htMgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMugwortBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgwDew(on root: SCNNode) {
        if root.childNode(withName: "htMgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMugwortDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMugwortGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMugwortButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgwStone(on root: SCNNode) {
        if root.childNode(withName: "htMgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMugwortStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMugwortSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMugwortCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgwBase(on root: SCNNode) {
        if root.childNode(withName: "htMgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMugwortBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMugwortShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMugwortMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
