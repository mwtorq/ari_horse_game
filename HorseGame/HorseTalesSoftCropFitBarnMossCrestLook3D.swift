import SceneKit
import UIKit

/// Soft HT SoftCropFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIAQBlooms(on: root)
        addIAQStems(on: root)
        addIAQLeaves(on: root)
        addIAQBees(on: root)
        addIAQDew(on: root)
        addIAQGrass(on: root)
        addIAQButterfly(on: root)
        addIAQStone(on: root)
        addIAQSoil(on: root)
        addIAQCloth(on: root)
        addIAQBase(on: root)
        addIAQShadow(on: root)
        polishSoftCropFitBarnMossCrestMaterials(on: root)
    }

    private static func addIAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAQStems(on root: SCNNode) {
        if root.childNode(withName: "htIAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIAQBees(on root: SCNNode) {
        if root.childNode(withName: "htIAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAQDew(on root: SCNNode) {
        if root.childNode(withName: "htIAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIAQStone(on root: SCNNode) {
        if root.childNode(withName: "htIAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAQBase(on root: SCNNode) {
        if root.childNode(withName: "htIAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIAQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
