import SceneKit
import UIKit

/// Soft HT SoftMeadowsweet accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowsweetLook3D {

    static func applyAll(on root: SCNNode) {
        addMswBlooms(on: root)
        addMswStems(on: root)
        addMswLeaves(on: root)
        addMswBees(on: root)
        addMswDew(on: root)
        addMswGrass(on: root)
        addMswButterfly(on: root)
        addMswStone(on: root)
        addMswSoil(on: root)
        addMswCloth(on: root)
        addMswBase(on: root)
        addMswShadow(on: root)
        polishSoftMeadowsweetMaterials(on: root)
    }

    private static func addMswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowsweetBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMswStems(on root: SCNNode) {
        if root.childNode(withName: "htMswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowsweetStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowsweetLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMswBees(on root: SCNNode) {
        if root.childNode(withName: "htMswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowsweetBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMswDew(on root: SCNNode) {
        if root.childNode(withName: "htMswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowsweetDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMswGrass(on root: SCNNode) {
        if root.childNode(withName: "htMswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowsweetGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowsweetButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMswStone(on root: SCNNode) {
        if root.childNode(withName: "htMswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowsweetStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMswSoil(on root: SCNNode) {
        if root.childNode(withName: "htMswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMeadowsweetSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMswCloth(on root: SCNNode) {
        if root.childNode(withName: "htMswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMeadowsweetCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMswBase(on root: SCNNode) {
        if root.childNode(withName: "htMswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMeadowsweetBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMswShadow(on root: SCNNode) {
        if root.childNode(withName: "htMswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMswShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMeadowsweetShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowsweetMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
