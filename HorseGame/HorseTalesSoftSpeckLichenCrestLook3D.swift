import SceneKit
import UIKit

/// Soft HT SoftSpeckLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeckLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpgBlooms(on: root)
        addSpgStems(on: root)
        addSpgLeaves(on: root)
        addSpgBees(on: root)
        addSpgDew(on: root)
        addSpgGrass(on: root)
        addSpgButterfly(on: root)
        addSpgStone(on: root)
        addSpgSoil(on: root)
        addSpgCloth(on: root)
        addSpgBase(on: root)
        addSpgShadow(on: root)
        polishSoftSpeckLichenCrestMaterials(on: root)
    }

    private static func addSpgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeckLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpgStems(on root: SCNNode) {
        if root.childNode(withName: "htSpgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeckLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeckLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpgBees(on root: SCNNode) {
        if root.childNode(withName: "htSpgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeckLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpgDew(on root: SCNNode) {
        if root.childNode(withName: "htSpgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeckLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpgGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeckLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeckLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpgStone(on root: SCNNode) {
        if root.childNode(withName: "htSpgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeckLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpgSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeckLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpgCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeckLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpgBase(on root: SCNNode) {
        if root.childNode(withName: "htSpgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeckLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpgShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpgShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeckLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeckLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
