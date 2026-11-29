import SceneKit
import UIKit

/// Soft HT SoftRodLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKITBlooms(on: root)
        addKITStems(on: root)
        addKITLeaves(on: root)
        addKITBees(on: root)
        addKITDew(on: root)
        addKITGrass(on: root)
        addKITButterfly(on: root)
        addKITStone(on: root)
        addKITSoil(on: root)
        addKITCloth(on: root)
        addKITBase(on: root)
        addKITShadow(on: root)
        polishSoftRodLabelMossCrestMaterials(on: root)
    }

    private static func addKITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKITStems(on root: SCNNode) {
        if root.childNode(withName: "htKITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKITBees(on root: SCNNode) {
        if root.childNode(withName: "htKITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKITDew(on root: SCNNode) {
        if root.childNode(withName: "htKITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKITGrass(on root: SCNNode) {
        if root.childNode(withName: "htKITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKITStone(on root: SCNNode) {
        if root.childNode(withName: "htKITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKITSoil(on root: SCNNode) {
        if root.childNode(withName: "htKITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKITCloth(on root: SCNNode) {
        if root.childNode(withName: "htKITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKITBase(on root: SCNNode) {
        if root.childNode(withName: "htKITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKITShadow(on root: SCNNode) {
        if root.childNode(withName: "htKITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKITShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRodLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
