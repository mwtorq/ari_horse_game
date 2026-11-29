import SceneKit
import UIKit

/// Soft HT SoftMineralLickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMineralLickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSIBlooms(on: root)
        addBSIStems(on: root)
        addBSILeaves(on: root)
        addBSIBees(on: root)
        addBSIDew(on: root)
        addBSIGrass(on: root)
        addBSIButterfly(on: root)
        addBSIStone(on: root)
        addBSISoil(on: root)
        addBSICloth(on: root)
        addBSIBase(on: root)
        addBSIShadow(on: root)
        polishSoftMineralLickMossCrestMaterials(on: root)
    }

    private static func addBSIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMineralLickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSIStems(on root: SCNNode) {
        if root.childNode(withName: "htBSIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMineralLickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMineralLickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSIBees(on root: SCNNode) {
        if root.childNode(withName: "htBSIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMineralLickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSIDew(on root: SCNNode) {
        if root.childNode(withName: "htBSIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMineralLickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMineralLickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMineralLickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSIStone(on root: SCNNode) {
        if root.childNode(withName: "htBSIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMineralLickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSISoil(on root: SCNNode) {
        if root.childNode(withName: "htBSISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMineralLickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSICloth(on root: SCNNode) {
        if root.childNode(withName: "htBSICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMineralLickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSIBase(on root: SCNNode) {
        if root.childNode(withName: "htBSIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMineralLickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMineralLickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMineralLickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
