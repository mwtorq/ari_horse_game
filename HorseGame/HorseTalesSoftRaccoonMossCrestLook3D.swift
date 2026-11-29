import SceneKit
import UIKit

/// Soft HT SoftRaccoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaccoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXfpBlooms(on: root)
        addXfpStems(on: root)
        addXfpLeaves(on: root)
        addXfpBees(on: root)
        addXfpDew(on: root)
        addXfpGrass(on: root)
        addXfpButterfly(on: root)
        addXfpStone(on: root)
        addXfpSoil(on: root)
        addXfpCloth(on: root)
        addXfpBase(on: root)
        addXfpShadow(on: root)
        polishSoftRaccoonMossCrestMaterials(on: root)
    }

    private static func addXfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaccoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXfpStems(on root: SCNNode) {
        if root.childNode(withName: "htXfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaccoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaccoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXfpBees(on root: SCNNode) {
        if root.childNode(withName: "htXfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaccoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXfpDew(on root: SCNNode) {
        if root.childNode(withName: "htXfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaccoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htXfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaccoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaccoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXfpStone(on root: SCNNode) {
        if root.childNode(withName: "htXfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaccoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htXfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRaccoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htXfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRaccoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXfpBase(on root: SCNNode) {
        if root.childNode(withName: "htXfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRaccoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htXfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfpShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRaccoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaccoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
