import SceneKit
import UIKit

/// Soft HT SoftShallot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShallotLook3D {

    static func applyAll(on root: SCNNode) {
        addShlBlooms(on: root)
        addShlStems(on: root)
        addShlLeaves(on: root)
        addShlBees(on: root)
        addShlDew(on: root)
        addShlGrass(on: root)
        addShlButterfly(on: root)
        addShlStone(on: root)
        addShlSoil(on: root)
        addShlCloth(on: root)
        addShlBase(on: root)
        addShlShadow(on: root)
        polishSoftShallotMaterials(on: root)
    }

    private static func addShlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShallotBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShlStems(on root: SCNNode) {
        if root.childNode(withName: "htShlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShallotStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShallotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShlBees(on root: SCNNode) {
        if root.childNode(withName: "htShlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShallotBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShlDew(on root: SCNNode) {
        if root.childNode(withName: "htShlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShallotDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShlGrass(on root: SCNNode) {
        if root.childNode(withName: "htShlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShallotGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShallotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShlStone(on root: SCNNode) {
        if root.childNode(withName: "htShlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShallotStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShlSoil(on root: SCNNode) {
        if root.childNode(withName: "htShlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShallotSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShlCloth(on root: SCNNode) {
        if root.childNode(withName: "htShlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShallotCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShlBase(on root: SCNNode) {
        if root.childNode(withName: "htShlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShallotBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShlShadow(on root: SCNNode) {
        if root.childNode(withName: "htShlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShallotShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShallotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
