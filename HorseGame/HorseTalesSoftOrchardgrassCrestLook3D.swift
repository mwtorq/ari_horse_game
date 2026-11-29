import SceneKit
import UIKit

/// Soft HT SoftOrchardgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrchardgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOgcBlooms(on: root)
        addOgcStems(on: root)
        addOgcLeaves(on: root)
        addOgcBees(on: root)
        addOgcDew(on: root)
        addOgcGrass(on: root)
        addOgcButterfly(on: root)
        addOgcStone(on: root)
        addOgcSoil(on: root)
        addOgcCloth(on: root)
        addOgcBase(on: root)
        addOgcShadow(on: root)
        polishSoftOrchardgrassCrestMaterials(on: root)
    }

    private static func addOgcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOgcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrchardgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOgcStems(on root: SCNNode) {
        if root.childNode(withName: "htOgcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrchardgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOgcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOgcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrchardgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOgcBees(on root: SCNNode) {
        if root.childNode(withName: "htOgcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrchardgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOgcDew(on root: SCNNode) {
        if root.childNode(withName: "htOgcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrchardgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOgcGrass(on root: SCNNode) {
        if root.childNode(withName: "htOgcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrchardgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOgcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOgcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrchardgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOgcStone(on root: SCNNode) {
        if root.childNode(withName: "htOgcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrchardgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOgcSoil(on root: SCNNode) {
        if root.childNode(withName: "htOgcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOrchardgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOgcCloth(on root: SCNNode) {
        if root.childNode(withName: "htOgcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOrchardgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOgcBase(on root: SCNNode) {
        if root.childNode(withName: "htOgcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOrchardgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOgcShadow(on root: SCNNode) {
        if root.childNode(withName: "htOgcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOrchardgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrchardgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
