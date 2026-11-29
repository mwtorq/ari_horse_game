import SceneKit
import UIKit

/// Soft HT SoftEdgeFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKPBlooms(on: root)
        addKKPStems(on: root)
        addKKPLeaves(on: root)
        addKKPBees(on: root)
        addKKPDew(on: root)
        addKKPGrass(on: root)
        addKKPButterfly(on: root)
        addKKPStone(on: root)
        addKKPSoil(on: root)
        addKKPCloth(on: root)
        addKKPBase(on: root)
        addKKPShadow(on: root)
        polishSoftEdgeFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKPStems(on root: SCNNode) {
        if root.childNode(withName: "htKKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKPBees(on root: SCNNode) {
        if root.childNode(withName: "htKKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKPDew(on root: SCNNode) {
        if root.childNode(withName: "htKKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKPStone(on root: SCNNode) {
        if root.childNode(withName: "htKKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKPBase(on root: SCNNode) {
        if root.childNode(withName: "htKKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
