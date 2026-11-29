import SceneKit
import UIKit

/// Soft HT SoftORingBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftORingBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWVBlooms(on: root)
        addAWVStems(on: root)
        addAWVLeaves(on: root)
        addAWVBees(on: root)
        addAWVDew(on: root)
        addAWVGrass(on: root)
        addAWVButterfly(on: root)
        addAWVStone(on: root)
        addAWVSoil(on: root)
        addAWVCloth(on: root)
        addAWVBase(on: root)
        addAWVShadow(on: root)
        polishSoftORingBitMossCrestMaterials(on: root)
    }

    private static func addAWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softORingBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWVStems(on root: SCNNode) {
        if root.childNode(withName: "htAWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softORingBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softORingBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWVBees(on root: SCNNode) {
        if root.childNode(withName: "htAWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softORingBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWVDew(on root: SCNNode) {
        if root.childNode(withName: "htAWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softORingBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softORingBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softORingBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWVStone(on root: SCNNode) {
        if root.childNode(withName: "htAWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softORingBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softORingBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softORingBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWVBase(on root: SCNNode) {
        if root.childNode(withName: "htAWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softORingBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softORingBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftORingBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
