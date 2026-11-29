import SceneKit
import UIKit

/// Soft HT SoftSmoothAster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmoothAsterLook3D {

    static func applyAll(on root: SCNNode) {
        addSmaBlooms(on: root)
        addSmaStems(on: root)
        addSmaLeaves(on: root)
        addSmaBees(on: root)
        addSmaDew(on: root)
        addSmaGrass(on: root)
        addSmaButterfly(on: root)
        addSmaStone(on: root)
        addSmaSoil(on: root)
        addSmaCloth(on: root)
        addSmaBase(on: root)
        addSmaShadow(on: root)
        polishSoftSmoothAsterMaterials(on: root)
    }

    private static func addSmaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmoothAsterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmaStems(on root: SCNNode) {
        if root.childNode(withName: "htSmaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmoothAsterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmoothAsterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmaBees(on root: SCNNode) {
        if root.childNode(withName: "htSmaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmoothAsterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmaDew(on root: SCNNode) {
        if root.childNode(withName: "htSmaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmoothAsterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmoothAsterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmoothAsterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmaStone(on root: SCNNode) {
        if root.childNode(withName: "htSmaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmoothAsterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmoothAsterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmoothAsterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmaBase(on root: SCNNode) {
        if root.childNode(withName: "htSmaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmoothAsterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmoothAsterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmoothAsterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
