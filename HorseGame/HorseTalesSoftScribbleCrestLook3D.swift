import SceneKit
import UIKit

/// Soft HT SoftScribbleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScribbleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSrcBlooms(on: root)
        addSrcStems(on: root)
        addSrcLeaves(on: root)
        addSrcBees(on: root)
        addSrcDew(on: root)
        addSrcGrass(on: root)
        addSrcButterfly(on: root)
        addSrcStone(on: root)
        addSrcSoil(on: root)
        addSrcCloth(on: root)
        addSrcBase(on: root)
        addSrcShadow(on: root)
        polishSoftScribbleCrestMaterials(on: root)
    }

    private static func addSrcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScribbleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrcStems(on root: SCNNode) {
        if root.childNode(withName: "htSrcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScribbleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScribbleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrcBees(on root: SCNNode) {
        if root.childNode(withName: "htSrcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScribbleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrcDew(on root: SCNNode) {
        if root.childNode(withName: "htSrcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScribbleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScribbleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScribbleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrcStone(on root: SCNNode) {
        if root.childNode(withName: "htSrcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScribbleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScribbleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScribbleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrcBase(on root: SCNNode) {
        if root.childNode(withName: "htSrcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScribbleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScribbleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScribbleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
