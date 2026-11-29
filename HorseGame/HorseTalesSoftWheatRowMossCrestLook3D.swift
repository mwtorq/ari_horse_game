import SceneKit
import UIKit

/// Soft HT SoftWheatRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheatRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADVBlooms(on: root)
        addADVStems(on: root)
        addADVLeaves(on: root)
        addADVBees(on: root)
        addADVDew(on: root)
        addADVGrass(on: root)
        addADVButterfly(on: root)
        addADVStone(on: root)
        addADVSoil(on: root)
        addADVCloth(on: root)
        addADVBase(on: root)
        addADVShadow(on: root)
        polishSoftWheatRowMossCrestMaterials(on: root)
    }

    private static func addADVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheatRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADVStems(on root: SCNNode) {
        if root.childNode(withName: "htADVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheatRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheatRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADVBees(on root: SCNNode) {
        if root.childNode(withName: "htADVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheatRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADVDew(on root: SCNNode) {
        if root.childNode(withName: "htADVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheatRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADVGrass(on root: SCNNode) {
        if root.childNode(withName: "htADVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheatRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheatRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADVStone(on root: SCNNode) {
        if root.childNode(withName: "htADVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheatRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADVSoil(on root: SCNNode) {
        if root.childNode(withName: "htADVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheatRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADVCloth(on root: SCNNode) {
        if root.childNode(withName: "htADVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheatRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADVBase(on root: SCNNode) {
        if root.childNode(withName: "htADVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheatRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADVShadow(on root: SCNNode) {
        if root.childNode(withName: "htADVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWheatRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheatRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
