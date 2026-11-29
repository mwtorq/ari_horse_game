import SceneKit
import UIKit

/// Soft HT SoftPigweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPgfBlooms(on: root)
        addPgfStems(on: root)
        addPgfLeaves(on: root)
        addPgfBees(on: root)
        addPgfDew(on: root)
        addPgfGrass(on: root)
        addPgfButterfly(on: root)
        addPgfStone(on: root)
        addPgfSoil(on: root)
        addPgfCloth(on: root)
        addPgfBase(on: root)
        addPgfShadow(on: root)
        polishSoftPigweedLeafMaterials(on: root)
    }

    private static func addPgfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPgfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgfStems(on root: SCNNode) {
        if root.childNode(withName: "htPgfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPgfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPgfBees(on root: SCNNode) {
        if root.childNode(withName: "htPgfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgfDew(on root: SCNNode) {
        if root.childNode(withName: "htPgfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPgfGrass(on root: SCNNode) {
        if root.childNode(withName: "htPgfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPgfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPgfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPgfStone(on root: SCNNode) {
        if root.childNode(withName: "htPgfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPgfSoil(on root: SCNNode) {
        if root.childNode(withName: "htPgfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgfCloth(on root: SCNNode) {
        if root.childNode(withName: "htPgfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgfBase(on root: SCNNode) {
        if root.childNode(withName: "htPgfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPgfShadow(on root: SCNNode) {
        if root.childNode(withName: "htPgfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPgfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPigweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
