import SceneKit
import UIKit

/// Soft HT SoftBarnOutletCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnOutletCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPVBlooms(on: root)
        addGPVStems(on: root)
        addGPVLeaves(on: root)
        addGPVBees(on: root)
        addGPVDew(on: root)
        addGPVGrass(on: root)
        addGPVButterfly(on: root)
        addGPVStone(on: root)
        addGPVSoil(on: root)
        addGPVCloth(on: root)
        addGPVBase(on: root)
        addGPVShadow(on: root)
        polishSoftBarnOutletCoverMossCrestMaterials(on: root)
    }

    private static func addGPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnOutletCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPVStems(on root: SCNNode) {
        if root.childNode(withName: "htGPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnOutletCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnOutletCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPVBees(on root: SCNNode) {
        if root.childNode(withName: "htGPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnOutletCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPVDew(on root: SCNNode) {
        if root.childNode(withName: "htGPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnOutletCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnOutletCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnOutletCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPVStone(on root: SCNNode) {
        if root.childNode(withName: "htGPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnOutletCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnOutletCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnOutletCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPVBase(on root: SCNNode) {
        if root.childNode(withName: "htGPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnOutletCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBarnOutletCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnOutletCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
