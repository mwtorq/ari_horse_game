import SceneKit
import UIKit

/// Soft HT SoftPatchLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPatchLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPawBlooms(on: root)
        addPawStems(on: root)
        addPawLeaves(on: root)
        addPawBees(on: root)
        addPawDew(on: root)
        addPawGrass(on: root)
        addPawButterfly(on: root)
        addPawStone(on: root)
        addPawSoil(on: root)
        addPawCloth(on: root)
        addPawBase(on: root)
        addPawShadow(on: root)
        polishSoftPatchLichenCrestMaterials(on: root)
    }

    private static func addPawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPatchLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPawStems(on root: SCNNode) {
        if root.childNode(withName: "htPawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPatchLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPatchLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPawBees(on root: SCNNode) {
        if root.childNode(withName: "htPawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPatchLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPawDew(on root: SCNNode) {
        if root.childNode(withName: "htPawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPatchLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPawGrass(on root: SCNNode) {
        if root.childNode(withName: "htPawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPatchLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPatchLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPawStone(on root: SCNNode) {
        if root.childNode(withName: "htPawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPatchLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPawSoil(on root: SCNNode) {
        if root.childNode(withName: "htPawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPatchLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPawCloth(on root: SCNNode) {
        if root.childNode(withName: "htPawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPatchLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPawBase(on root: SCNNode) {
        if root.childNode(withName: "htPawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPatchLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPawShadow(on root: SCNNode) {
        if root.childNode(withName: "htPawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPawShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPatchLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPatchLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
