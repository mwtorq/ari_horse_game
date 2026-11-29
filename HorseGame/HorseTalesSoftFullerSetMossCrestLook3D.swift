import SceneKit
import UIKit

/// Soft HT SoftFullerSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullerSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCJBlooms(on: root)
        addCCJStems(on: root)
        addCCJLeaves(on: root)
        addCCJBees(on: root)
        addCCJDew(on: root)
        addCCJGrass(on: root)
        addCCJButterfly(on: root)
        addCCJStone(on: root)
        addCCJSoil(on: root)
        addCCJCloth(on: root)
        addCCJBase(on: root)
        addCCJShadow(on: root)
        polishSoftFullerSetMossCrestMaterials(on: root)
    }

    private static func addCCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullerSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCJStems(on root: SCNNode) {
        if root.childNode(withName: "htCCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullerSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullerSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCJBees(on root: SCNNode) {
        if root.childNode(withName: "htCCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullerSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCJDew(on root: SCNNode) {
        if root.childNode(withName: "htCCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullerSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullerSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullerSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCJStone(on root: SCNNode) {
        if root.childNode(withName: "htCCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullerSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullerSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullerSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCJBase(on root: SCNNode) {
        if root.childNode(withName: "htCCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullerSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFullerSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullerSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
