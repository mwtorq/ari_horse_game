import SceneKit
import UIKit

/// Soft HT SoftBreechesFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIBBlooms(on: root)
        addIIBStems(on: root)
        addIIBLeaves(on: root)
        addIIBBees(on: root)
        addIIBDew(on: root)
        addIIBGrass(on: root)
        addIIBButterfly(on: root)
        addIIBStone(on: root)
        addIIBSoil(on: root)
        addIIBCloth(on: root)
        addIIBBase(on: root)
        addIIBShadow(on: root)
        polishSoftBreechesFitBarnMossCrestMaterials(on: root)
    }

    private static func addIIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIBStems(on root: SCNNode) {
        if root.childNode(withName: "htIIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIBBees(on root: SCNNode) {
        if root.childNode(withName: "htIIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIBDew(on root: SCNNode) {
        if root.childNode(withName: "htIIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIBStone(on root: SCNNode) {
        if root.childNode(withName: "htIIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIBBase(on root: SCNNode) {
        if root.childNode(withName: "htIIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBreechesFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
