import SceneKit
import UIKit

/// Soft HT SoftViennaPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViennaPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPVBlooms(on: root)
        addBPVStems(on: root)
        addBPVLeaves(on: root)
        addBPVBees(on: root)
        addBPVDew(on: root)
        addBPVGrass(on: root)
        addBPVButterfly(on: root)
        addBPVStone(on: root)
        addBPVSoil(on: root)
        addBPVCloth(on: root)
        addBPVBase(on: root)
        addBPVShadow(on: root)
        polishSoftViennaPigeonMossCrestMaterials(on: root)
    }

    private static func addBPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softViennaPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPVStems(on root: SCNNode) {
        if root.childNode(withName: "htBPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softViennaPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softViennaPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPVBees(on root: SCNNode) {
        if root.childNode(withName: "htBPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softViennaPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPVDew(on root: SCNNode) {
        if root.childNode(withName: "htBPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softViennaPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softViennaPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softViennaPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPVStone(on root: SCNNode) {
        if root.childNode(withName: "htBPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softViennaPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softViennaPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softViennaPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPVBase(on root: SCNNode) {
        if root.childNode(withName: "htBPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softViennaPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softViennaPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViennaPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
