import SceneKit
import UIKit

/// Soft HT SoftSquabLoftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquabLoftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOMBlooms(on: root)
        addBOMStems(on: root)
        addBOMLeaves(on: root)
        addBOMBees(on: root)
        addBOMDew(on: root)
        addBOMGrass(on: root)
        addBOMButterfly(on: root)
        addBOMStone(on: root)
        addBOMSoil(on: root)
        addBOMCloth(on: root)
        addBOMBase(on: root)
        addBOMShadow(on: root)
        polishSoftSquabLoftMossCrestMaterials(on: root)
    }

    private static func addBOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquabLoftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOMStems(on root: SCNNode) {
        if root.childNode(withName: "htBOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquabLoftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquabLoftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOMBees(on root: SCNNode) {
        if root.childNode(withName: "htBOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquabLoftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOMDew(on root: SCNNode) {
        if root.childNode(withName: "htBOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquabLoftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquabLoftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquabLoftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOMStone(on root: SCNNode) {
        if root.childNode(withName: "htBOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquabLoftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquabLoftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquabLoftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOMBase(on root: SCNNode) {
        if root.childNode(withName: "htBOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquabLoftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSquabLoftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquabLoftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
