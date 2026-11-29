import SceneKit
import UIKit

/// Soft HT SoftMexicanHat accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMexicanHatLook3D {

    static func applyAll(on root: SCNNode) {
        addMxhBlooms(on: root)
        addMxhStems(on: root)
        addMxhLeaves(on: root)
        addMxhBees(on: root)
        addMxhDew(on: root)
        addMxhGrass(on: root)
        addMxhButterfly(on: root)
        addMxhStone(on: root)
        addMxhSoil(on: root)
        addMxhCloth(on: root)
        addMxhBase(on: root)
        addMxhShadow(on: root)
        polishSoftMexicanHatMaterials(on: root)
    }

    private static func addMxhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMxhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMexicanHatBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMxhStems(on root: SCNNode) {
        if root.childNode(withName: "htMxhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMexicanHatStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMxhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMxhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMexicanHatLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMxhBees(on root: SCNNode) {
        if root.childNode(withName: "htMxhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMexicanHatBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMxhDew(on root: SCNNode) {
        if root.childNode(withName: "htMxhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMexicanHatDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMxhGrass(on root: SCNNode) {
        if root.childNode(withName: "htMxhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMexicanHatGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMxhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMxhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMexicanHatButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMxhStone(on root: SCNNode) {
        if root.childNode(withName: "htMxhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMexicanHatStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMxhSoil(on root: SCNNode) {
        if root.childNode(withName: "htMxhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMexicanHatSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMxhCloth(on root: SCNNode) {
        if root.childNode(withName: "htMxhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMexicanHatCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMxhBase(on root: SCNNode) {
        if root.childNode(withName: "htMxhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMexicanHatBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMxhShadow(on root: SCNNode) {
        if root.childNode(withName: "htMxhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMxhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMexicanHatShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMexicanHatMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
