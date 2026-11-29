import SceneKit
import UIKit

/// Soft HT SoftSummerSavoryLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerSavoryLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSmvBlooms(on: root)
        addSmvStems(on: root)
        addSmvLeaves(on: root)
        addSmvBees(on: root)
        addSmvDew(on: root)
        addSmvGrass(on: root)
        addSmvButterfly(on: root)
        addSmvStone(on: root)
        addSmvSoil(on: root)
        addSmvCloth(on: root)
        addSmvBase(on: root)
        addSmvShadow(on: root)
        polishSoftSummerSavoryLeafMaterials(on: root)
    }

    private static func addSmvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerSavoryLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmvStems(on root: SCNNode) {
        if root.childNode(withName: "htSmvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerSavoryLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerSavoryLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmvBees(on root: SCNNode) {
        if root.childNode(withName: "htSmvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerSavoryLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmvDew(on root: SCNNode) {
        if root.childNode(withName: "htSmvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerSavoryLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerSavoryLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerSavoryLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmvStone(on root: SCNNode) {
        if root.childNode(withName: "htSmvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerSavoryLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmvBase(on root: SCNNode) {
        if root.childNode(withName: "htSmvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerSavoryLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
