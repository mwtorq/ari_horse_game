import SceneKit
import UIKit

/// Soft HT SoftStomachTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStomachTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMVBlooms(on: root)
        addCMVStems(on: root)
        addCMVLeaves(on: root)
        addCMVBees(on: root)
        addCMVDew(on: root)
        addCMVGrass(on: root)
        addCMVButterfly(on: root)
        addCMVStone(on: root)
        addCMVSoil(on: root)
        addCMVCloth(on: root)
        addCMVBase(on: root)
        addCMVShadow(on: root)
        polishSoftStomachTubeMossCrestMaterials(on: root)
    }

    private static func addCMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStomachTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMVStems(on root: SCNNode) {
        if root.childNode(withName: "htCMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStomachTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStomachTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMVBees(on root: SCNNode) {
        if root.childNode(withName: "htCMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStomachTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMVDew(on root: SCNNode) {
        if root.childNode(withName: "htCMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStomachTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStomachTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStomachTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMVStone(on root: SCNNode) {
        if root.childNode(withName: "htCMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStomachTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStomachTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStomachTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMVBase(on root: SCNNode) {
        if root.childNode(withName: "htCMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStomachTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStomachTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStomachTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
