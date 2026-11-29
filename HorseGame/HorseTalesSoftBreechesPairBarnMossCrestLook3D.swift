import SceneKit
import UIKit

/// Soft HT SoftBreechesPairBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesPairBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIILBlooms(on: root)
        addIILStems(on: root)
        addIILLeaves(on: root)
        addIILBees(on: root)
        addIILDew(on: root)
        addIILGrass(on: root)
        addIILButterfly(on: root)
        addIILStone(on: root)
        addIILSoil(on: root)
        addIILCloth(on: root)
        addIILBase(on: root)
        addIILShadow(on: root)
        polishSoftBreechesPairBarnMossCrestMaterials(on: root)
    }

    private static func addIILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesPairBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIILStems(on root: SCNNode) {
        if root.childNode(withName: "htIILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesPairBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesPairBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIILBees(on root: SCNNode) {
        if root.childNode(withName: "htIILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesPairBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIILDew(on root: SCNNode) {
        if root.childNode(withName: "htIILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesPairBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIILGrass(on root: SCNNode) {
        if root.childNode(withName: "htIILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesPairBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesPairBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIILStone(on root: SCNNode) {
        if root.childNode(withName: "htIILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesPairBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIILSoil(on root: SCNNode) {
        if root.childNode(withName: "htIILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesPairBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIILCloth(on root: SCNNode) {
        if root.childNode(withName: "htIILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesPairBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIILBase(on root: SCNNode) {
        if root.childNode(withName: "htIILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesPairBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIILShadow(on root: SCNNode) {
        if root.childNode(withName: "htIILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIILShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesPairBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesPairBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
