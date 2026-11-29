import SceneKit
import UIKit

/// Soft HT SoftLeatherOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBLBlooms(on: root)
        addBBLStems(on: root)
        addBBLLeaves(on: root)
        addBBLBees(on: root)
        addBBLDew(on: root)
        addBBLGrass(on: root)
        addBBLButterfly(on: root)
        addBBLStone(on: root)
        addBBLSoil(on: root)
        addBBLCloth(on: root)
        addBBLBase(on: root)
        addBBLShadow(on: root)
        polishSoftLeatherOilMossCrestMaterials(on: root)
    }

    private static func addBBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBLStems(on root: SCNNode) {
        if root.childNode(withName: "htBBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBLBees(on root: SCNNode) {
        if root.childNode(withName: "htBBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBLDew(on root: SCNNode) {
        if root.childNode(withName: "htBBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBLStone(on root: SCNNode) {
        if root.childNode(withName: "htBBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeatherOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeatherOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBLBase(on root: SCNNode) {
        if root.childNode(withName: "htBBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeatherOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeatherOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
