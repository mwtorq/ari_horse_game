import SceneKit
import UIKit

/// Soft HT SoftCardinalFlowerStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalFlowerStemLook3D {

    static func applyAll(on root: SCNNode) {
        addCfrBlooms(on: root)
        addCfrStems(on: root)
        addCfrLeaves(on: root)
        addCfrBees(on: root)
        addCfrDew(on: root)
        addCfrGrass(on: root)
        addCfrButterfly(on: root)
        addCfrStone(on: root)
        addCfrSoil(on: root)
        addCfrCloth(on: root)
        addCfrBase(on: root)
        addCfrShadow(on: root)
        polishSoftCardinalFlowerStemMaterials(on: root)
    }

    private static func addCfrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalFlowerStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfrStems(on root: SCNNode) {
        if root.childNode(withName: "htCfrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalFlowerStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalFlowerStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfrBees(on root: SCNNode) {
        if root.childNode(withName: "htCfrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalFlowerStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfrDew(on root: SCNNode) {
        if root.childNode(withName: "htCfrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalFlowerStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfrGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalFlowerStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalFlowerStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfrStone(on root: SCNNode) {
        if root.childNode(withName: "htCfrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalFlowerStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfrSoil(on root: SCNNode) {
        if root.childNode(withName: "htCfrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfrCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfrBase(on root: SCNNode) {
        if root.childNode(withName: "htCfrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfrShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalFlowerStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
