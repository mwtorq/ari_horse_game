import SceneKit
import UIKit

/// Soft HT SoftGlovesPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlovesPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBESBlooms(on: root)
        addBESStems(on: root)
        addBESLeaves(on: root)
        addBESBees(on: root)
        addBESDew(on: root)
        addBESGrass(on: root)
        addBESButterfly(on: root)
        addBESStone(on: root)
        addBESSoil(on: root)
        addBESCloth(on: root)
        addBESBase(on: root)
        addBESShadow(on: root)
        polishSoftGlovesPairMossCrestMaterials(on: root)
    }

    private static func addBESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlovesPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBESStems(on root: SCNNode) {
        if root.childNode(withName: "htBESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlovesPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlovesPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBESBees(on root: SCNNode) {
        if root.childNode(withName: "htBESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlovesPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBESDew(on root: SCNNode) {
        if root.childNode(withName: "htBESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlovesPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBESGrass(on root: SCNNode) {
        if root.childNode(withName: "htBESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlovesPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlovesPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBESStone(on root: SCNNode) {
        if root.childNode(withName: "htBESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlovesPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBESSoil(on root: SCNNode) {
        if root.childNode(withName: "htBESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovesPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBESCloth(on root: SCNNode) {
        if root.childNode(withName: "htBESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovesPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBESBase(on root: SCNNode) {
        if root.childNode(withName: "htBESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovesPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBESShadow(on root: SCNNode) {
        if root.childNode(withName: "htBESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBESShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGlovesPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlovesPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
