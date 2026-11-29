import SceneKit
import UIKit

/// Soft HT SoftSurfaceGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurfaceGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFMBlooms(on: root)
        addEFMStems(on: root)
        addEFMLeaves(on: root)
        addEFMBees(on: root)
        addEFMDew(on: root)
        addEFMGrass(on: root)
        addEFMButterfly(on: root)
        addEFMStone(on: root)
        addEFMSoil(on: root)
        addEFMCloth(on: root)
        addEFMBase(on: root)
        addEFMShadow(on: root)
        polishSoftSurfaceGaugeMossCrestMaterials(on: root)
    }

    private static func addEFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurfaceGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFMStems(on root: SCNNode) {
        if root.childNode(withName: "htEFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurfaceGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurfaceGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFMBees(on root: SCNNode) {
        if root.childNode(withName: "htEFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurfaceGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFMDew(on root: SCNNode) {
        if root.childNode(withName: "htEFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurfaceGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurfaceGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurfaceGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFMStone(on root: SCNNode) {
        if root.childNode(withName: "htEFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurfaceGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurfaceGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurfaceGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFMBase(on root: SCNNode) {
        if root.childNode(withName: "htEFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurfaceGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurfaceGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurfaceGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
