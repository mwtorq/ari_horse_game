import SceneKit
import UIKit

/// Soft HT SoftSoftWhiteRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftWhiteRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEOBlooms(on: root)
        addAEOStems(on: root)
        addAEOLeaves(on: root)
        addAEOBees(on: root)
        addAEODew(on: root)
        addAEOGrass(on: root)
        addAEOButterfly(on: root)
        addAEOStone(on: root)
        addAEOSoil(on: root)
        addAEOCloth(on: root)
        addAEOBase(on: root)
        addAEOShadow(on: root)
        polishSoftSoftWhiteRowMossCrestMaterials(on: root)
    }

    private static func addAEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftWhiteRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEOStems(on root: SCNNode) {
        if root.childNode(withName: "htAEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftWhiteRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftWhiteRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEOBees(on root: SCNNode) {
        if root.childNode(withName: "htAEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftWhiteRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEODew(on root: SCNNode) {
        if root.childNode(withName: "htAEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftWhiteRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftWhiteRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftWhiteRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEOStone(on root: SCNNode) {
        if root.childNode(withName: "htAEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftWhiteRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftWhiteRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftWhiteRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEOBase(on root: SCNNode) {
        if root.childNode(withName: "htAEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftWhiteRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSoftWhiteRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftWhiteRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
