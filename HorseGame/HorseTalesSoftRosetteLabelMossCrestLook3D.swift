import SceneKit
import UIKit

/// Soft HT SoftRosetteLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRTBlooms(on: root)
        addIRTStems(on: root)
        addIRTLeaves(on: root)
        addIRTBees(on: root)
        addIRTDew(on: root)
        addIRTGrass(on: root)
        addIRTButterfly(on: root)
        addIRTStone(on: root)
        addIRTSoil(on: root)
        addIRTCloth(on: root)
        addIRTBase(on: root)
        addIRTShadow(on: root)
        polishSoftRosetteLabelMossCrestMaterials(on: root)
    }

    private static func addIRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRTStems(on root: SCNNode) {
        if root.childNode(withName: "htIRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRTBees(on root: SCNNode) {
        if root.childNode(withName: "htIRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRTDew(on root: SCNNode) {
        if root.childNode(withName: "htIRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRTStone(on root: SCNNode) {
        if root.childNode(withName: "htIRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRTBase(on root: SCNNode) {
        if root.childNode(withName: "htIRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRosetteLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
