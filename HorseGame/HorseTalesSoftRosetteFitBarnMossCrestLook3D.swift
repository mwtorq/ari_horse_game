import SceneKit
import UIKit

/// Soft HT SoftRosetteFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRWBlooms(on: root)
        addIRWStems(on: root)
        addIRWLeaves(on: root)
        addIRWBees(on: root)
        addIRWDew(on: root)
        addIRWGrass(on: root)
        addIRWButterfly(on: root)
        addIRWStone(on: root)
        addIRWSoil(on: root)
        addIRWCloth(on: root)
        addIRWBase(on: root)
        addIRWShadow(on: root)
        polishSoftRosetteFitBarnMossCrestMaterials(on: root)
    }

    private static func addIRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRWStems(on root: SCNNode) {
        if root.childNode(withName: "htIRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRWBees(on root: SCNNode) {
        if root.childNode(withName: "htIRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRWDew(on root: SCNNode) {
        if root.childNode(withName: "htIRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRWStone(on root: SCNNode) {
        if root.childNode(withName: "htIRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRWBase(on root: SCNNode) {
        if root.childNode(withName: "htIRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRosetteFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
