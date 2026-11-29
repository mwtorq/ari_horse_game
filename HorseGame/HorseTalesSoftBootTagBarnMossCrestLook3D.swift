import SceneKit
import UIKit

/// Soft HT SoftBootTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFMBlooms(on: root)
        addIFMStems(on: root)
        addIFMLeaves(on: root)
        addIFMBees(on: root)
        addIFMDew(on: root)
        addIFMGrass(on: root)
        addIFMButterfly(on: root)
        addIFMStone(on: root)
        addIFMSoil(on: root)
        addIFMCloth(on: root)
        addIFMBase(on: root)
        addIFMShadow(on: root)
        polishSoftBootTagBarnMossCrestMaterials(on: root)
    }

    private static func addIFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFMStems(on root: SCNNode) {
        if root.childNode(withName: "htIFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFMBees(on root: SCNNode) {
        if root.childNode(withName: "htIFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFMDew(on root: SCNNode) {
        if root.childNode(withName: "htIFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFMStone(on root: SCNNode) {
        if root.childNode(withName: "htIFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFMBase(on root: SCNNode) {
        if root.childNode(withName: "htIFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
