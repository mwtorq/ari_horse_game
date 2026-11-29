import SceneKit
import UIKit

/// Soft HT SoftBindweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBindweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBdfBlooms(on: root)
        addBdfStems(on: root)
        addBdfLeaves(on: root)
        addBdfBees(on: root)
        addBdfDew(on: root)
        addBdfGrass(on: root)
        addBdfButterfly(on: root)
        addBdfStone(on: root)
        addBdfSoil(on: root)
        addBdfCloth(on: root)
        addBdfBase(on: root)
        addBdfShadow(on: root)
        polishSoftBindweedLeafMaterials(on: root)
    }

    private static func addBdfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBdfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBindweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdfStems(on root: SCNNode) {
        if root.childNode(withName: "htBdfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBindweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBdfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBdfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBindweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBdfBees(on root: SCNNode) {
        if root.childNode(withName: "htBdfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBindweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdfDew(on root: SCNNode) {
        if root.childNode(withName: "htBdfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBindweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBdfGrass(on root: SCNNode) {
        if root.childNode(withName: "htBdfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBindweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBdfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBdfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBindweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBdfStone(on root: SCNNode) {
        if root.childNode(withName: "htBdfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBindweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBdfSoil(on root: SCNNode) {
        if root.childNode(withName: "htBdfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdfCloth(on root: SCNNode) {
        if root.childNode(withName: "htBdfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdfBase(on root: SCNNode) {
        if root.childNode(withName: "htBdfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBdfShadow(on root: SCNNode) {
        if root.childNode(withName: "htBdfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBdfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBindweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBindweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
