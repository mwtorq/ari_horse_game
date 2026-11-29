import SceneKit
import UIKit

/// Soft HT SoftOilFilterWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilFilterWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWEBlooms(on: root)
        addCWEStems(on: root)
        addCWELeaves(on: root)
        addCWEBees(on: root)
        addCWEDew(on: root)
        addCWEGrass(on: root)
        addCWEButterfly(on: root)
        addCWEStone(on: root)
        addCWESoil(on: root)
        addCWECloth(on: root)
        addCWEBase(on: root)
        addCWEShadow(on: root)
        polishSoftOilFilterWrenchMossCrestMaterials(on: root)
    }

    private static func addCWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilFilterWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWEStems(on root: SCNNode) {
        if root.childNode(withName: "htCWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilFilterWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilFilterWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWEBees(on root: SCNNode) {
        if root.childNode(withName: "htCWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilFilterWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWEDew(on root: SCNNode) {
        if root.childNode(withName: "htCWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilFilterWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilFilterWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilFilterWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWEStone(on root: SCNNode) {
        if root.childNode(withName: "htCWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilFilterWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWESoil(on root: SCNNode) {
        if root.childNode(withName: "htCWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilFilterWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWECloth(on root: SCNNode) {
        if root.childNode(withName: "htCWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilFilterWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWEBase(on root: SCNNode) {
        if root.childNode(withName: "htCWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilFilterWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilFilterWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilFilterWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
