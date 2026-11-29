import SceneKit
import UIKit

/// Soft HT SoftSilagePitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilagePitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSLBlooms(on: root)
        addBSLStems(on: root)
        addBSLLeaves(on: root)
        addBSLBees(on: root)
        addBSLDew(on: root)
        addBSLGrass(on: root)
        addBSLButterfly(on: root)
        addBSLStone(on: root)
        addBSLSoil(on: root)
        addBSLCloth(on: root)
        addBSLBase(on: root)
        addBSLShadow(on: root)
        polishSoftSilagePitMossCrestMaterials(on: root)
    }

    private static func addBSLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilagePitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSLStems(on root: SCNNode) {
        if root.childNode(withName: "htBSLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilagePitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilagePitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSLBees(on root: SCNNode) {
        if root.childNode(withName: "htBSLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilagePitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSLDew(on root: SCNNode) {
        if root.childNode(withName: "htBSLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilagePitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilagePitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilagePitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSLStone(on root: SCNNode) {
        if root.childNode(withName: "htBSLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilagePitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilagePitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilagePitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSLBase(on root: SCNNode) {
        if root.childNode(withName: "htBSLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilagePitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilagePitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilagePitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
