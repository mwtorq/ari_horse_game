import SceneKit
import UIKit

/// Soft HT SoftGramagrassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGramagrassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJbxBlooms(on: root)
        addJbxStems(on: root)
        addJbxLeaves(on: root)
        addJbxBees(on: root)
        addJbxDew(on: root)
        addJbxGrass(on: root)
        addJbxButterfly(on: root)
        addJbxStone(on: root)
        addJbxSoil(on: root)
        addJbxCloth(on: root)
        addJbxBase(on: root)
        addJbxShadow(on: root)
        polishSoftGramagrassMossCrestMaterials(on: root)
    }

    private static func addJbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGramagrassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbxStems(on root: SCNNode) {
        if root.childNode(withName: "htJbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGramagrassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGramagrassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJbxBees(on root: SCNNode) {
        if root.childNode(withName: "htJbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGramagrassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbxDew(on root: SCNNode) {
        if root.childNode(withName: "htJbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGramagrassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htJbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGramagrassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGramagrassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbxStone(on root: SCNNode) {
        if root.childNode(withName: "htJbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGramagrassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htJbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htJbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbxBase(on root: SCNNode) {
        if root.childNode(withName: "htJbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htJbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGramagrassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGramagrassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
