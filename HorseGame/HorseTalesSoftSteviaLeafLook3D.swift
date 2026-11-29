import SceneKit
import UIKit

/// Soft HT SoftSteviaLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteviaLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addStlBlooms(on: root)
        addStlStems(on: root)
        addStlLeaves(on: root)
        addStlBees(on: root)
        addStlDew(on: root)
        addStlGrass(on: root)
        addStlButterfly(on: root)
        addStlStone(on: root)
        addStlSoil(on: root)
        addStlCloth(on: root)
        addStlBase(on: root)
        addStlShadow(on: root)
        polishSoftSteviaLeafMaterials(on: root)
    }

    private static func addStlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteviaLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStlStems(on root: SCNNode) {
        if root.childNode(withName: "htStlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteviaLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteviaLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStlBees(on root: SCNNode) {
        if root.childNode(withName: "htStlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteviaLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStlDew(on root: SCNNode) {
        if root.childNode(withName: "htStlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteviaLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStlGrass(on root: SCNNode) {
        if root.childNode(withName: "htStlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteviaLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteviaLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStlStone(on root: SCNNode) {
        if root.childNode(withName: "htStlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteviaLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStlSoil(on root: SCNNode) {
        if root.childNode(withName: "htStlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStlCloth(on root: SCNNode) {
        if root.childNode(withName: "htStlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStlBase(on root: SCNNode) {
        if root.childNode(withName: "htStlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStlShadow(on root: SCNNode) {
        if root.childNode(withName: "htStlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteviaLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteviaLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
