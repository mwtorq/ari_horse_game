import SceneKit
import UIKit

/// Soft HT SoftStoneSledMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoneSledMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZVBlooms(on: root)
        addBZVStems(on: root)
        addBZVLeaves(on: root)
        addBZVBees(on: root)
        addBZVDew(on: root)
        addBZVGrass(on: root)
        addBZVButterfly(on: root)
        addBZVStone(on: root)
        addBZVSoil(on: root)
        addBZVCloth(on: root)
        addBZVBase(on: root)
        addBZVShadow(on: root)
        polishSoftStoneSledMossCrestMaterials(on: root)
    }

    private static func addBZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoneSledMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZVStems(on root: SCNNode) {
        if root.childNode(withName: "htBZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoneSledMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoneSledMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZVBees(on root: SCNNode) {
        if root.childNode(withName: "htBZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoneSledMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZVDew(on root: SCNNode) {
        if root.childNode(withName: "htBZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoneSledMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoneSledMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoneSledMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZVStone(on root: SCNNode) {
        if root.childNode(withName: "htBZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoneSledMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneSledMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneSledMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZVBase(on root: SCNNode) {
        if root.childNode(withName: "htBZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneSledMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneSledMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoneSledMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
