import SceneKit
import UIKit

/// Soft HT SoftGroutSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroutSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGVBlooms(on: root)
        addDGVStems(on: root)
        addDGVLeaves(on: root)
        addDGVBees(on: root)
        addDGVDew(on: root)
        addDGVGrass(on: root)
        addDGVButterfly(on: root)
        addDGVStone(on: root)
        addDGVSoil(on: root)
        addDGVCloth(on: root)
        addDGVBase(on: root)
        addDGVShadow(on: root)
        polishSoftGroutSawMossCrestMaterials(on: root)
    }

    private static func addDGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroutSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGVStems(on root: SCNNode) {
        if root.childNode(withName: "htDGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroutSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroutSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGVBees(on root: SCNNode) {
        if root.childNode(withName: "htDGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroutSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGVDew(on root: SCNNode) {
        if root.childNode(withName: "htDGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroutSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroutSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroutSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGVStone(on root: SCNNode) {
        if root.childNode(withName: "htDGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroutSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroutSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroutSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGVBase(on root: SCNNode) {
        if root.childNode(withName: "htDGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroutSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroutSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroutSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
