import SceneKit
import UIKit

/// Soft HT SoftPeppergrassLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppergrassLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPglBlooms(on: root)
        addPglStems(on: root)
        addPglLeaves(on: root)
        addPglBees(on: root)
        addPglDew(on: root)
        addPglGrass(on: root)
        addPglButterfly(on: root)
        addPglStone(on: root)
        addPglSoil(on: root)
        addPglCloth(on: root)
        addPglBase(on: root)
        addPglShadow(on: root)
        polishSoftPeppergrassLeafMaterials(on: root)
    }

    private static func addPglBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPglBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppergrassLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPglStems(on root: SCNNode) {
        if root.childNode(withName: "htPglStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppergrassLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPglLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPglLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppergrassLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPglBees(on root: SCNNode) {
        if root.childNode(withName: "htPglBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppergrassLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPglDew(on root: SCNNode) {
        if root.childNode(withName: "htPglDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppergrassLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPglGrass(on root: SCNNode) {
        if root.childNode(withName: "htPglGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppergrassLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPglButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPglButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppergrassLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPglStone(on root: SCNNode) {
        if root.childNode(withName: "htPglStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppergrassLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPglSoil(on root: SCNNode) {
        if root.childNode(withName: "htPglSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPglCloth(on root: SCNNode) {
        if root.childNode(withName: "htPglCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPglBase(on root: SCNNode) {
        if root.childNode(withName: "htPglBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPglShadow(on root: SCNNode) {
        if root.childNode(withName: "htPglShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPglShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeppergrassLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppergrassLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
