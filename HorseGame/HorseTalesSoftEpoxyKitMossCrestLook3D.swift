import SceneKit
import UIKit

/// Soft HT SoftEpoxyKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEpoxyKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFVBlooms(on: root)
        addDFVStems(on: root)
        addDFVLeaves(on: root)
        addDFVBees(on: root)
        addDFVDew(on: root)
        addDFVGrass(on: root)
        addDFVButterfly(on: root)
        addDFVStone(on: root)
        addDFVSoil(on: root)
        addDFVCloth(on: root)
        addDFVBase(on: root)
        addDFVShadow(on: root)
        polishSoftEpoxyKitMossCrestMaterials(on: root)
    }

    private static func addDFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEpoxyKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFVStems(on root: SCNNode) {
        if root.childNode(withName: "htDFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEpoxyKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEpoxyKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFVBees(on root: SCNNode) {
        if root.childNode(withName: "htDFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEpoxyKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFVDew(on root: SCNNode) {
        if root.childNode(withName: "htDFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEpoxyKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEpoxyKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEpoxyKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFVStone(on root: SCNNode) {
        if root.childNode(withName: "htDFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEpoxyKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEpoxyKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEpoxyKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFVBase(on root: SCNNode) {
        if root.childNode(withName: "htDFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEpoxyKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEpoxyKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEpoxyKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
