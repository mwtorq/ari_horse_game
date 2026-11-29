import SceneKit
import UIKit

/// Soft HT SoftWinterSavoryLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterSavoryLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addWslBlooms(on: root)
        addWslStems(on: root)
        addWslLeaves(on: root)
        addWslBees(on: root)
        addWslDew(on: root)
        addWslGrass(on: root)
        addWslButterfly(on: root)
        addWslStone(on: root)
        addWslSoil(on: root)
        addWslCloth(on: root)
        addWslBase(on: root)
        addWslShadow(on: root)
        polishSoftWinterSavoryLeafMaterials(on: root)
    }

    private static func addWslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterSavoryLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWslStems(on root: SCNNode) {
        if root.childNode(withName: "htWslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterSavoryLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterSavoryLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWslBees(on root: SCNNode) {
        if root.childNode(withName: "htWslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterSavoryLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWslDew(on root: SCNNode) {
        if root.childNode(withName: "htWslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterSavoryLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWslGrass(on root: SCNNode) {
        if root.childNode(withName: "htWslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterSavoryLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterSavoryLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWslStone(on root: SCNNode) {
        if root.childNode(withName: "htWslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterSavoryLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWslSoil(on root: SCNNode) {
        if root.childNode(withName: "htWslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWslCloth(on root: SCNNode) {
        if root.childNode(withName: "htWslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWslBase(on root: SCNNode) {
        if root.childNode(withName: "htWslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWslShadow(on root: SCNNode) {
        if root.childNode(withName: "htWslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWslShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterSavoryLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterSavoryLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
