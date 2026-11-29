import SceneKit
import UIKit

/// Soft HT SoftBayLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBayLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSbyBlooms(on: root)
        addSbyStems(on: root)
        addSbyLeaves(on: root)
        addSbyBees(on: root)
        addSbyDew(on: root)
        addSbyGrass(on: root)
        addSbyButterfly(on: root)
        addSbyStone(on: root)
        addSbySoil(on: root)
        addSbyCloth(on: root)
        addSbyBase(on: root)
        addSbyShadow(on: root)
        polishSoftBayLeafMaterials(on: root)
    }

    private static func addSbyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBayLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbyStems(on root: SCNNode) {
        if root.childNode(withName: "htSbyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBayLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBayLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbyBees(on root: SCNNode) {
        if root.childNode(withName: "htSbyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBayLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbyDew(on root: SCNNode) {
        if root.childNode(withName: "htSbyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBayLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbyGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBayLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBayLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbyStone(on root: SCNNode) {
        if root.childNode(withName: "htSbyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBayLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbySoil(on root: SCNNode) {
        if root.childNode(withName: "htSbySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbyCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbyBase(on root: SCNNode) {
        if root.childNode(withName: "htSbyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbyShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBayLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBayLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
