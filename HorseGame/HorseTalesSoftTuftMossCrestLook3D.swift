import SceneKit
import UIKit

/// Soft HT SoftTuftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTuftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTufBlooms(on: root)
        addTufStems(on: root)
        addTufLeaves(on: root)
        addTufBees(on: root)
        addTufDew(on: root)
        addTufGrass(on: root)
        addTufButterfly(on: root)
        addTufStone(on: root)
        addTufSoil(on: root)
        addTufCloth(on: root)
        addTufBase(on: root)
        addTufShadow(on: root)
        polishSoftTuftMossCrestMaterials(on: root)
    }

    private static func addTufBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTufBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTuftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTufStems(on root: SCNNode) {
        if root.childNode(withName: "htTufStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTuftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTufLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTufLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTuftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTufBees(on root: SCNNode) {
        if root.childNode(withName: "htTufBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTuftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTufDew(on root: SCNNode) {
        if root.childNode(withName: "htTufDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTuftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTufGrass(on root: SCNNode) {
        if root.childNode(withName: "htTufGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTuftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTufButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTufButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTuftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTufStone(on root: SCNNode) {
        if root.childNode(withName: "htTufStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTuftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTufSoil(on root: SCNNode) {
        if root.childNode(withName: "htTufSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTuftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTufCloth(on root: SCNNode) {
        if root.childNode(withName: "htTufCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTuftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTufBase(on root: SCNNode) {
        if root.childNode(withName: "htTufBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTuftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTufShadow(on root: SCNNode) {
        if root.childNode(withName: "htTufShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTufShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTuftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTuftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
