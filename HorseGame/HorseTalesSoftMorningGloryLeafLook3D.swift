import SceneKit
import UIKit

/// Soft HT SoftMorningGloryLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorningGloryLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMgyBlooms(on: root)
        addMgyStems(on: root)
        addMgyLeaves(on: root)
        addMgyBees(on: root)
        addMgyDew(on: root)
        addMgyGrass(on: root)
        addMgyButterfly(on: root)
        addMgyStone(on: root)
        addMgySoil(on: root)
        addMgyCloth(on: root)
        addMgyBase(on: root)
        addMgyShadow(on: root)
        polishSoftMorningGloryLeafMaterials(on: root)
    }

    private static func addMgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorningGloryLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgyStems(on root: SCNNode) {
        if root.childNode(withName: "htMgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorningGloryLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorningGloryLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMgyBees(on root: SCNNode) {
        if root.childNode(withName: "htMgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorningGloryLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgyDew(on root: SCNNode) {
        if root.childNode(withName: "htMgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorningGloryLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htMgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorningGloryLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorningGloryLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMgyStone(on root: SCNNode) {
        if root.childNode(withName: "htMgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorningGloryLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMgySoil(on root: SCNNode) {
        if root.childNode(withName: "htMgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htMgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgyBase(on root: SCNNode) {
        if root.childNode(withName: "htMgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htMgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMgyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMorningGloryLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorningGloryLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
