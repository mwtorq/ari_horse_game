import SceneKit
import UIKit

/// Soft HT SoftWashRackClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFMBlooms(on: root)
        addHFMStems(on: root)
        addHFMLeaves(on: root)
        addHFMBees(on: root)
        addHFMDew(on: root)
        addHFMGrass(on: root)
        addHFMButterfly(on: root)
        addHFMStone(on: root)
        addHFMSoil(on: root)
        addHFMCloth(on: root)
        addHFMBase(on: root)
        addHFMShadow(on: root)
        polishSoftWashRackClipMossCrestMaterials(on: root)
    }

    private static func addHFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFMStems(on root: SCNNode) {
        if root.childNode(withName: "htHFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFMBees(on root: SCNNode) {
        if root.childNode(withName: "htHFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFMDew(on root: SCNNode) {
        if root.childNode(withName: "htHFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFMStone(on root: SCNNode) {
        if root.childNode(withName: "htHFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFMBase(on root: SCNNode) {
        if root.childNode(withName: "htHFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
