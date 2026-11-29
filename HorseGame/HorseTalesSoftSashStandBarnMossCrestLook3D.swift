import SceneKit
import UIKit

/// Soft HT SoftSashStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITQBlooms(on: root)
        addITQStems(on: root)
        addITQLeaves(on: root)
        addITQBees(on: root)
        addITQDew(on: root)
        addITQGrass(on: root)
        addITQButterfly(on: root)
        addITQStone(on: root)
        addITQSoil(on: root)
        addITQCloth(on: root)
        addITQBase(on: root)
        addITQShadow(on: root)
        polishSoftSashStandBarnMossCrestMaterials(on: root)
    }

    private static func addITQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITQStems(on root: SCNNode) {
        if root.childNode(withName: "htITQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITQBees(on root: SCNNode) {
        if root.childNode(withName: "htITQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITQDew(on root: SCNNode) {
        if root.childNode(withName: "htITQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITQGrass(on root: SCNNode) {
        if root.childNode(withName: "htITQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITQStone(on root: SCNNode) {
        if root.childNode(withName: "htITQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITQSoil(on root: SCNNode) {
        if root.childNode(withName: "htITQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITQCloth(on root: SCNNode) {
        if root.childNode(withName: "htITQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITQBase(on root: SCNNode) {
        if root.childNode(withName: "htITQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITQShadow(on root: SCNNode) {
        if root.childNode(withName: "htITQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
