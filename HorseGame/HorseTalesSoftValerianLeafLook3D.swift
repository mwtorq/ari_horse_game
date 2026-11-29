import SceneKit
import UIKit

/// Soft HT SoftValerianLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValerianLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addVllBlooms(on: root)
        addVllStems(on: root)
        addVllLeaves(on: root)
        addVllBees(on: root)
        addVllDew(on: root)
        addVllGrass(on: root)
        addVllButterfly(on: root)
        addVllStone(on: root)
        addVllSoil(on: root)
        addVllCloth(on: root)
        addVllBase(on: root)
        addVllShadow(on: root)
        polishSoftValerianLeafMaterials(on: root)
    }

    private static func addVllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softValerianLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVllStems(on root: SCNNode) {
        if root.childNode(withName: "htVllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softValerianLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softValerianLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVllBees(on root: SCNNode) {
        if root.childNode(withName: "htVllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softValerianLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVllDew(on root: SCNNode) {
        if root.childNode(withName: "htVllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softValerianLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVllGrass(on root: SCNNode) {
        if root.childNode(withName: "htVllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softValerianLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softValerianLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVllStone(on root: SCNNode) {
        if root.childNode(withName: "htVllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softValerianLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVllSoil(on root: SCNNode) {
        if root.childNode(withName: "htVllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVllCloth(on root: SCNNode) {
        if root.childNode(withName: "htVllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVllBase(on root: SCNNode) {
        if root.childNode(withName: "htVllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVllShadow(on root: SCNNode) {
        if root.childNode(withName: "htVllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVllShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValerianLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
