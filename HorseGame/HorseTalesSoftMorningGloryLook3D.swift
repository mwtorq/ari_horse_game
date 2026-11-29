import SceneKit
import UIKit

/// Soft HT SoftMorningGlory accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorningGloryLook3D {

    static func applyAll(on root: SCNNode) {
        addMglBlooms(on: root)
        addMglStems(on: root)
        addMglLeaves(on: root)
        addMglBees(on: root)
        addMglDew(on: root)
        addMglGrass(on: root)
        addMglButterfly(on: root)
        addMglStone(on: root)
        addMglSoil(on: root)
        addMglCloth(on: root)
        addMglBase(on: root)
        addMglShadow(on: root)
        polishSoftMorningGloryMaterials(on: root)
    }

    private static func addMglBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMglBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorningGloryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMglStems(on root: SCNNode) {
        if root.childNode(withName: "htMglStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorningGloryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMglLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMglLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorningGloryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMglBees(on root: SCNNode) {
        if root.childNode(withName: "htMglBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorningGloryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMglDew(on root: SCNNode) {
        if root.childNode(withName: "htMglDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorningGloryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMglGrass(on root: SCNNode) {
        if root.childNode(withName: "htMglGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorningGloryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMglButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMglButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorningGloryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMglStone(on root: SCNNode) {
        if root.childNode(withName: "htMglStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorningGloryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMglSoil(on root: SCNNode) {
        if root.childNode(withName: "htMglSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGlorySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMglCloth(on root: SCNNode) {
        if root.childNode(withName: "htMglCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMglBase(on root: SCNNode) {
        if root.childNode(withName: "htMglBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMglShadow(on root: SCNNode) {
        if root.childNode(withName: "htMglShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMglShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorningGloryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
