import SceneKit
import UIKit

/// Soft HT SoftCropRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRLBlooms(on: root)
        addFRLStems(on: root)
        addFRLLeaves(on: root)
        addFRLBees(on: root)
        addFRLDew(on: root)
        addFRLGrass(on: root)
        addFRLButterfly(on: root)
        addFRLStone(on: root)
        addFRLSoil(on: root)
        addFRLCloth(on: root)
        addFRLBase(on: root)
        addFRLShadow(on: root)
        polishSoftCropRackBarnMossCrestMaterials(on: root)
    }

    private static func addFRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRLStems(on root: SCNNode) {
        if root.childNode(withName: "htFRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRLBees(on root: SCNNode) {
        if root.childNode(withName: "htFRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRLDew(on root: SCNNode) {
        if root.childNode(withName: "htFRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRLStone(on root: SCNNode) {
        if root.childNode(withName: "htFRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRLBase(on root: SCNNode) {
        if root.childNode(withName: "htFRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
