import SceneKit
import UIKit

/// Soft HT SoftChiveBlossomRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiveBlossomRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHVBlooms(on: root)
        addAHVStems(on: root)
        addAHVLeaves(on: root)
        addAHVBees(on: root)
        addAHVDew(on: root)
        addAHVGrass(on: root)
        addAHVButterfly(on: root)
        addAHVStone(on: root)
        addAHVSoil(on: root)
        addAHVCloth(on: root)
        addAHVBase(on: root)
        addAHVShadow(on: root)
        polishSoftChiveBlossomRowMossCrestMaterials(on: root)
    }

    private static func addAHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiveBlossomRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHVStems(on root: SCNNode) {
        if root.childNode(withName: "htAHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiveBlossomRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiveBlossomRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHVBees(on root: SCNNode) {
        if root.childNode(withName: "htAHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiveBlossomRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHVDew(on root: SCNNode) {
        if root.childNode(withName: "htAHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiveBlossomRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiveBlossomRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiveBlossomRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHVStone(on root: SCNNode) {
        if root.childNode(withName: "htAHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiveBlossomRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiveBlossomRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiveBlossomRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHVBase(on root: SCNNode) {
        if root.childNode(withName: "htAHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiveBlossomRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiveBlossomRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiveBlossomRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
