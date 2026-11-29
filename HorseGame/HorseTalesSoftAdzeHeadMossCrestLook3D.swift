import SceneKit
import UIKit

/// Soft HT SoftAdzeHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdzeHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKVBlooms(on: root)
        addDKVStems(on: root)
        addDKVLeaves(on: root)
        addDKVBees(on: root)
        addDKVDew(on: root)
        addDKVGrass(on: root)
        addDKVButterfly(on: root)
        addDKVStone(on: root)
        addDKVSoil(on: root)
        addDKVCloth(on: root)
        addDKVBase(on: root)
        addDKVShadow(on: root)
        polishSoftAdzeHeadMossCrestMaterials(on: root)
    }

    private static func addDKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdzeHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKVStems(on root: SCNNode) {
        if root.childNode(withName: "htDKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdzeHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdzeHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKVBees(on root: SCNNode) {
        if root.childNode(withName: "htDKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdzeHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKVDew(on root: SCNNode) {
        if root.childNode(withName: "htDKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdzeHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdzeHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdzeHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKVStone(on root: SCNNode) {
        if root.childNode(withName: "htDKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdzeHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzeHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzeHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKVBase(on root: SCNNode) {
        if root.childNode(withName: "htDKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzeHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzeHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdzeHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
