import SceneKit
import UIKit

/// Soft HT SoftCropTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAOBlooms(on: root)
        addIAOStems(on: root)
        addIAOLeaves(on: root)
        addIAOBees(on: root)
        addIAODew(on: root)
        addIAOGrass(on: root)
        addIAOButterfly(on: root)
        addIAOStone(on: root)
        addIAOSoil(on: root)
        addIAOCloth(on: root)
        addIAOBase(on: root)
        addIAOShadow(on: root)
        polishSoftCropTagBarnMossCrestMaterials(on: root)
    }

    private static func addIAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAOStems(on root: SCNNode) {
        if root.childNode(withName: "htIAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAOBees(on root: SCNNode) {
        if root.childNode(withName: "htIAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAODew(on root: SCNNode) {
        if root.childNode(withName: "htIAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAOStone(on root: SCNNode) {
        if root.childNode(withName: "htIAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAOBase(on root: SCNNode) {
        if root.childNode(withName: "htIAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
