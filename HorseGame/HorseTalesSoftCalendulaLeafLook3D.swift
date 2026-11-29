import SceneKit
import UIKit

/// Soft HT SoftCalendulaLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalendulaLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCllBlooms(on: root)
        addCllStems(on: root)
        addCllLeaves(on: root)
        addCllBees(on: root)
        addCllDew(on: root)
        addCllGrass(on: root)
        addCllButterfly(on: root)
        addCllStone(on: root)
        addCllSoil(on: root)
        addCllCloth(on: root)
        addCllBase(on: root)
        addCllShadow(on: root)
        polishSoftCalendulaLeafMaterials(on: root)
    }

    private static func addCllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalendulaLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCllStems(on root: SCNNode) {
        if root.childNode(withName: "htCllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalendulaLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalendulaLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCllBees(on root: SCNNode) {
        if root.childNode(withName: "htCllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalendulaLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCllDew(on root: SCNNode) {
        if root.childNode(withName: "htCllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalendulaLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCllGrass(on root: SCNNode) {
        if root.childNode(withName: "htCllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalendulaLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalendulaLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCllStone(on root: SCNNode) {
        if root.childNode(withName: "htCllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalendulaLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCllSoil(on root: SCNNode) {
        if root.childNode(withName: "htCllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCllCloth(on root: SCNNode) {
        if root.childNode(withName: "htCllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCllBase(on root: SCNNode) {
        if root.childNode(withName: "htCllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCllShadow(on root: SCNNode) {
        if root.childNode(withName: "htCllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCllShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCalendulaLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalendulaLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
