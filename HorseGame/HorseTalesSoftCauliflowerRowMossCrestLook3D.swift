import SceneKit
import UIKit

/// Soft HT SoftCauliflowerRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCauliflowerRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAISBlooms(on: root)
        addAISStems(on: root)
        addAISLeaves(on: root)
        addAISBees(on: root)
        addAISDew(on: root)
        addAISGrass(on: root)
        addAISButterfly(on: root)
        addAISStone(on: root)
        addAISSoil(on: root)
        addAISCloth(on: root)
        addAISBase(on: root)
        addAISShadow(on: root)
        polishSoftCauliflowerRowMossCrestMaterials(on: root)
    }

    private static func addAISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCauliflowerRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAISStems(on root: SCNNode) {
        if root.childNode(withName: "htAISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCauliflowerRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCauliflowerRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAISBees(on root: SCNNode) {
        if root.childNode(withName: "htAISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCauliflowerRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAISDew(on root: SCNNode) {
        if root.childNode(withName: "htAISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCauliflowerRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAISGrass(on root: SCNNode) {
        if root.childNode(withName: "htAISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCauliflowerRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCauliflowerRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAISStone(on root: SCNNode) {
        if root.childNode(withName: "htAISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCauliflowerRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAISSoil(on root: SCNNode) {
        if root.childNode(withName: "htAISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAISCloth(on root: SCNNode) {
        if root.childNode(withName: "htAISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAISBase(on root: SCNNode) {
        if root.childNode(withName: "htAISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAISShadow(on root: SCNNode) {
        if root.childNode(withName: "htAISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAISShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCauliflowerRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCauliflowerRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
