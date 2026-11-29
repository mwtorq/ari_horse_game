import SceneKit
import UIKit

/// Soft HT SoftFoxDenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoxDenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWfpBlooms(on: root)
        addWfpStems(on: root)
        addWfpLeaves(on: root)
        addWfpBees(on: root)
        addWfpDew(on: root)
        addWfpGrass(on: root)
        addWfpButterfly(on: root)
        addWfpStone(on: root)
        addWfpSoil(on: root)
        addWfpCloth(on: root)
        addWfpBase(on: root)
        addWfpShadow(on: root)
        polishSoftFoxDenMossCrestMaterials(on: root)
    }

    private static func addWfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoxDenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfpStems(on root: SCNNode) {
        if root.childNode(withName: "htWfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoxDenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoxDenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWfpBees(on root: SCNNode) {
        if root.childNode(withName: "htWfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoxDenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfpDew(on root: SCNNode) {
        if root.childNode(withName: "htWfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoxDenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htWfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoxDenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoxDenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfpStone(on root: SCNNode) {
        if root.childNode(withName: "htWfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoxDenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htWfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoxDenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htWfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoxDenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfpBase(on root: SCNNode) {
        if root.childNode(withName: "htWfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoxDenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htWfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfpShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoxDenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoxDenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
