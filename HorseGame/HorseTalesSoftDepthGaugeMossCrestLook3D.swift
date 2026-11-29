import SceneKit
import UIKit

/// Soft HT SoftDepthGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDepthGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZDBlooms(on: root)
        addCZDStems(on: root)
        addCZDLeaves(on: root)
        addCZDBees(on: root)
        addCZDDew(on: root)
        addCZDGrass(on: root)
        addCZDButterfly(on: root)
        addCZDStone(on: root)
        addCZDSoil(on: root)
        addCZDCloth(on: root)
        addCZDBase(on: root)
        addCZDShadow(on: root)
        polishSoftDepthGaugeMossCrestMaterials(on: root)
    }

    private static func addCZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDepthGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZDStems(on root: SCNNode) {
        if root.childNode(withName: "htCZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDepthGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDepthGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZDBees(on root: SCNNode) {
        if root.childNode(withName: "htCZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDepthGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZDDew(on root: SCNNode) {
        if root.childNode(withName: "htCZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDepthGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDepthGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDepthGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZDStone(on root: SCNNode) {
        if root.childNode(withName: "htCZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDepthGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDepthGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDepthGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZDBase(on root: SCNNode) {
        if root.childNode(withName: "htCZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDepthGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDepthGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDepthGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
