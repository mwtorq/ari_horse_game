import SceneKit
import UIKit

/// Soft HT SoftGravelPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGravelPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCswBlooms(on: root)
        addCswStems(on: root)
        addCswLeaves(on: root)
        addCswBees(on: root)
        addCswDew(on: root)
        addCswGrass(on: root)
        addCswButterfly(on: root)
        addCswStone(on: root)
        addCswSoil(on: root)
        addCswCloth(on: root)
        addCswBase(on: root)
        addCswShadow(on: root)
        polishSoftGravelPathMossCrestMaterials(on: root)
    }

    private static func addCswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGravelPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCswStems(on root: SCNNode) {
        if root.childNode(withName: "htCswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGravelPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGravelPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCswBees(on root: SCNNode) {
        if root.childNode(withName: "htCswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGravelPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCswDew(on root: SCNNode) {
        if root.childNode(withName: "htCswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGravelPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCswGrass(on root: SCNNode) {
        if root.childNode(withName: "htCswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGravelPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGravelPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCswStone(on root: SCNNode) {
        if root.childNode(withName: "htCswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGravelPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCswSoil(on root: SCNNode) {
        if root.childNode(withName: "htCswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGravelPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCswCloth(on root: SCNNode) {
        if root.childNode(withName: "htCswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGravelPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCswBase(on root: SCNNode) {
        if root.childNode(withName: "htCswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGravelPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCswShadow(on root: SCNNode) {
        if root.childNode(withName: "htCswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCswShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGravelPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGravelPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
