import SceneKit
import UIKit

/// Soft HT SoftManureForkLongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureForkLongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLVBlooms(on: root)
        addDLVStems(on: root)
        addDLVLeaves(on: root)
        addDLVBees(on: root)
        addDLVDew(on: root)
        addDLVGrass(on: root)
        addDLVButterfly(on: root)
        addDLVStone(on: root)
        addDLVSoil(on: root)
        addDLVCloth(on: root)
        addDLVBase(on: root)
        addDLVShadow(on: root)
        polishSoftManureForkLongMossCrestMaterials(on: root)
    }

    private static func addDLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureForkLongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLVStems(on root: SCNNode) {
        if root.childNode(withName: "htDLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureForkLongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureForkLongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLVBees(on root: SCNNode) {
        if root.childNode(withName: "htDLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureForkLongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLVDew(on root: SCNNode) {
        if root.childNode(withName: "htDLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureForkLongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureForkLongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureForkLongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLVStone(on root: SCNNode) {
        if root.childNode(withName: "htDLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureForkLongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureForkLongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureForkLongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLVBase(on root: SCNNode) {
        if root.childNode(withName: "htDLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureForkLongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softManureForkLongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureForkLongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
