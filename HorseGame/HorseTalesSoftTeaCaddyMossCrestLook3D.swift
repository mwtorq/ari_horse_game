import SceneKit
import UIKit

/// Soft HT SoftTeaCaddyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaCaddyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUVBlooms(on: root)
        addDUVStems(on: root)
        addDUVLeaves(on: root)
        addDUVBees(on: root)
        addDUVDew(on: root)
        addDUVGrass(on: root)
        addDUVButterfly(on: root)
        addDUVStone(on: root)
        addDUVSoil(on: root)
        addDUVCloth(on: root)
        addDUVBase(on: root)
        addDUVShadow(on: root)
        polishSoftTeaCaddyMossCrestMaterials(on: root)
    }

    private static func addDUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaCaddyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUVStems(on root: SCNNode) {
        if root.childNode(withName: "htDUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaCaddyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaCaddyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUVBees(on root: SCNNode) {
        if root.childNode(withName: "htDUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaCaddyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUVDew(on root: SCNNode) {
        if root.childNode(withName: "htDUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaCaddyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaCaddyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaCaddyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUVStone(on root: SCNNode) {
        if root.childNode(withName: "htDUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaCaddyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTeaCaddyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTeaCaddyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUVBase(on root: SCNNode) {
        if root.childNode(withName: "htDUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTeaCaddyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTeaCaddyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaCaddyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
