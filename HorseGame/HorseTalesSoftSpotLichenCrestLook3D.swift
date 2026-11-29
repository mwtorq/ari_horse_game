import SceneKit
import UIKit

/// Soft HT SoftSpotLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpotLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpuBlooms(on: root)
        addSpuStems(on: root)
        addSpuLeaves(on: root)
        addSpuBees(on: root)
        addSpuDew(on: root)
        addSpuGrass(on: root)
        addSpuButterfly(on: root)
        addSpuStone(on: root)
        addSpuSoil(on: root)
        addSpuCloth(on: root)
        addSpuBase(on: root)
        addSpuShadow(on: root)
        polishSoftSpotLichenCrestMaterials(on: root)
    }

    private static func addSpuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpotLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpuStems(on root: SCNNode) {
        if root.childNode(withName: "htSpuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpotLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpotLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpuBees(on root: SCNNode) {
        if root.childNode(withName: "htSpuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpotLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpuDew(on root: SCNNode) {
        if root.childNode(withName: "htSpuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpotLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpuGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpotLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpotLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpuStone(on root: SCNNode) {
        if root.childNode(withName: "htSpuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpotLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpuSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpotLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpuCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpotLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpuBase(on root: SCNNode) {
        if root.childNode(withName: "htSpuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpotLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpuShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpotLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpotLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
