import SceneKit
import UIKit

/// Soft HT SoftChokecherryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChokecherryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPlxBlooms(on: root)
        addPlxStems(on: root)
        addPlxLeaves(on: root)
        addPlxBees(on: root)
        addPlxDew(on: root)
        addPlxGrass(on: root)
        addPlxButterfly(on: root)
        addPlxStone(on: root)
        addPlxSoil(on: root)
        addPlxCloth(on: root)
        addPlxBase(on: root)
        addPlxShadow(on: root)
        polishSoftChokecherryMossCrestMaterials(on: root)
    }

    private static func addPlxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPlxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChokecherryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlxStems(on root: SCNNode) {
        if root.childNode(withName: "htPlxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChokecherryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPlxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChokecherryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPlxBees(on root: SCNNode) {
        if root.childNode(withName: "htPlxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChokecherryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlxDew(on root: SCNNode) {
        if root.childNode(withName: "htPlxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChokecherryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPlxGrass(on root: SCNNode) {
        if root.childNode(withName: "htPlxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChokecherryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPlxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPlxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChokecherryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlxStone(on root: SCNNode) {
        if root.childNode(withName: "htPlxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChokecherryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlxSoil(on root: SCNNode) {
        if root.childNode(withName: "htPlxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChokecherryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlxCloth(on root: SCNNode) {
        if root.childNode(withName: "htPlxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChokecherryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlxBase(on root: SCNNode) {
        if root.childNode(withName: "htPlxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChokecherryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlxShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChokecherryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChokecherryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
