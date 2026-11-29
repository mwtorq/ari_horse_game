import SceneKit
import UIKit

/// Soft HT SoftSummitBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummitBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSumBlooms(on: root)
        addSumStems(on: root)
        addSumLeaves(on: root)
        addSumBees(on: root)
        addSumDew(on: root)
        addSumGrass(on: root)
        addSumButterfly(on: root)
        addSumStone(on: root)
        addSumSoil(on: root)
        addSumCloth(on: root)
        addSumBase(on: root)
        addSumShadow(on: root)
        polishSoftSummitBlazingCrestMaterials(on: root)
    }

    private static func addSumBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSumBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummitBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSumStems(on root: SCNNode) {
        if root.childNode(withName: "htSumStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummitBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSumLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSumLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummitBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSumBees(on root: SCNNode) {
        if root.childNode(withName: "htSumBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummitBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSumDew(on root: SCNNode) {
        if root.childNode(withName: "htSumDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummitBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSumGrass(on root: SCNNode) {
        if root.childNode(withName: "htSumGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummitBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSumButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSumButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummitBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSumStone(on root: SCNNode) {
        if root.childNode(withName: "htSumStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummitBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSumSoil(on root: SCNNode) {
        if root.childNode(withName: "htSumSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummitBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSumCloth(on root: SCNNode) {
        if root.childNode(withName: "htSumCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummitBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSumBase(on root: SCNNode) {
        if root.childNode(withName: "htSumBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummitBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSumShadow(on root: SCNNode) {
        if root.childNode(withName: "htSumShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSumShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummitBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummitBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
