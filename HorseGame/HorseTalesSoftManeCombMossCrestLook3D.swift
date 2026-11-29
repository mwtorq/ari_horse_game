import SceneKit
import UIKit

/// Soft HT SoftManeCombMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManeCombMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPycBlooms(on: root)
        addPycStems(on: root)
        addPycLeaves(on: root)
        addPycBees(on: root)
        addPycDew(on: root)
        addPycGrass(on: root)
        addPycButterfly(on: root)
        addPycStone(on: root)
        addPycSoil(on: root)
        addPycCloth(on: root)
        addPycBase(on: root)
        addPycShadow(on: root)
        polishSoftManeCombMossCrestMaterials(on: root)
    }

    private static func addPycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManeCombMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPycStems(on root: SCNNode) {
        if root.childNode(withName: "htPycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManeCombMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManeCombMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPycBees(on root: SCNNode) {
        if root.childNode(withName: "htPycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManeCombMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPycDew(on root: SCNNode) {
        if root.childNode(withName: "htPycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManeCombMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPycGrass(on root: SCNNode) {
        if root.childNode(withName: "htPycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManeCombMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManeCombMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPycStone(on root: SCNNode) {
        if root.childNode(withName: "htPycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManeCombMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPycSoil(on root: SCNNode) {
        if root.childNode(withName: "htPycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManeCombMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPycCloth(on root: SCNNode) {
        if root.childNode(withName: "htPycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManeCombMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPycBase(on root: SCNNode) {
        if root.childNode(withName: "htPycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManeCombMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPycShadow(on root: SCNNode) {
        if root.childNode(withName: "htPycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPycShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManeCombMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManeCombMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
