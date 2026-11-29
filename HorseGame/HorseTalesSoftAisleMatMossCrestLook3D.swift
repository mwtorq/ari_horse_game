import SceneKit
import UIKit

/// Soft HT SoftAisleMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAisleMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEmkBlooms(on: root)
        addEmkStems(on: root)
        addEmkLeaves(on: root)
        addEmkBees(on: root)
        addEmkDew(on: root)
        addEmkGrass(on: root)
        addEmkButterfly(on: root)
        addEmkStone(on: root)
        addEmkSoil(on: root)
        addEmkCloth(on: root)
        addEmkBase(on: root)
        addEmkShadow(on: root)
        polishSoftAisleMatMossCrestMaterials(on: root)
    }

    private static func addEmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAisleMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmkStems(on root: SCNNode) {
        if root.childNode(withName: "htEmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAisleMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAisleMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEmkBees(on root: SCNNode) {
        if root.childNode(withName: "htEmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAisleMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmkDew(on root: SCNNode) {
        if root.childNode(withName: "htEmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAisleMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htEmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAisleMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAisleMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmkStone(on root: SCNNode) {
        if root.childNode(withName: "htEmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAisleMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htEmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAisleMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htEmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAisleMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmkBase(on root: SCNNode) {
        if root.childNode(withName: "htEmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAisleMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htEmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmkShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAisleMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAisleMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
