import SceneKit
import UIKit

/// Soft HT SoftSavoryLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSavoryLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSvlBlooms(on: root)
        addSvlStems(on: root)
        addSvlLeaves(on: root)
        addSvlBees(on: root)
        addSvlDew(on: root)
        addSvlGrass(on: root)
        addSvlButterfly(on: root)
        addSvlStone(on: root)
        addSvlSoil(on: root)
        addSvlCloth(on: root)
        addSvlBase(on: root)
        addSvlShadow(on: root)
        polishSoftSavoryLeafMaterials(on: root)
    }

    private static func addSvlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSvlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSavoryLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvlStems(on root: SCNNode) {
        if root.childNode(withName: "htSvlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSavoryLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSvlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSavoryLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSvlBees(on root: SCNNode) {
        if root.childNode(withName: "htSvlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSavoryLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvlDew(on root: SCNNode) {
        if root.childNode(withName: "htSvlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSavoryLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSvlGrass(on root: SCNNode) {
        if root.childNode(withName: "htSvlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSavoryLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSvlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSvlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSavoryLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSvlStone(on root: SCNNode) {
        if root.childNode(withName: "htSvlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSavoryLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSvlSoil(on root: SCNNode) {
        if root.childNode(withName: "htSvlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvlCloth(on root: SCNNode) {
        if root.childNode(withName: "htSvlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvlBase(on root: SCNNode) {
        if root.childNode(withName: "htSvlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSvlShadow(on root: SCNNode) {
        if root.childNode(withName: "htSvlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSvlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSavoryLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSavoryLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
