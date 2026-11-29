import SceneKit
import UIKit

/// Soft HT SoftFencePostTPostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFencePostTPostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXEBlooms(on: root)
        addFXEStems(on: root)
        addFXELeaves(on: root)
        addFXEBees(on: root)
        addFXEDew(on: root)
        addFXEGrass(on: root)
        addFXEButterfly(on: root)
        addFXEStone(on: root)
        addFXESoil(on: root)
        addFXECloth(on: root)
        addFXEBase(on: root)
        addFXEShadow(on: root)
        polishSoftFencePostTPostMossCrestMaterials(on: root)
    }

    private static func addFXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFencePostTPostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXEStems(on root: SCNNode) {
        if root.childNode(withName: "htFXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFencePostTPostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFencePostTPostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXEBees(on root: SCNNode) {
        if root.childNode(withName: "htFXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFencePostTPostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXEDew(on root: SCNNode) {
        if root.childNode(withName: "htFXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFencePostTPostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFencePostTPostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFencePostTPostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXEStone(on root: SCNNode) {
        if root.childNode(withName: "htFXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFencePostTPostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXESoil(on root: SCNNode) {
        if root.childNode(withName: "htFXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePostTPostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXECloth(on root: SCNNode) {
        if root.childNode(withName: "htFXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePostTPostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXEBase(on root: SCNNode) {
        if root.childNode(withName: "htFXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePostTPostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFencePostTPostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFencePostTPostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
