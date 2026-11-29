import SceneKit
import UIKit

/// Soft HT SoftUltrasoundProbeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUltrasoundProbeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFABlooms(on: root)
        addGFAStems(on: root)
        addGFALeaves(on: root)
        addGFABees(on: root)
        addGFADew(on: root)
        addGFAGrass(on: root)
        addGFAButterfly(on: root)
        addGFAStone(on: root)
        addGFASoil(on: root)
        addGFACloth(on: root)
        addGFABase(on: root)
        addGFAShadow(on: root)
        polishSoftUltrasoundProbeBarnMossCrestMaterials(on: root)
    }

    private static func addGFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUltrasoundProbeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFAStems(on root: SCNNode) {
        if root.childNode(withName: "htGFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUltrasoundProbeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUltrasoundProbeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFABees(on root: SCNNode) {
        if root.childNode(withName: "htGFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUltrasoundProbeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFADew(on root: SCNNode) {
        if root.childNode(withName: "htGFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUltrasoundProbeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUltrasoundProbeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUltrasoundProbeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFAStone(on root: SCNNode) {
        if root.childNode(withName: "htGFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUltrasoundProbeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFASoil(on root: SCNNode) {
        if root.childNode(withName: "htGFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUltrasoundProbeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFACloth(on root: SCNNode) {
        if root.childNode(withName: "htGFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUltrasoundProbeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFABase(on root: SCNNode) {
        if root.childNode(withName: "htGFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUltrasoundProbeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softUltrasoundProbeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUltrasoundProbeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
