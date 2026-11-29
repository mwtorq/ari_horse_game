import SceneKit
import UIKit

/// Soft HT SoftShirtFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKNBlooms(on: root)
        addIKNStems(on: root)
        addIKNLeaves(on: root)
        addIKNBees(on: root)
        addIKNDew(on: root)
        addIKNGrass(on: root)
        addIKNButterfly(on: root)
        addIKNStone(on: root)
        addIKNSoil(on: root)
        addIKNCloth(on: root)
        addIKNBase(on: root)
        addIKNShadow(on: root)
        polishSoftShirtFitBarnMossCrestMaterials(on: root)
    }

    private static func addIKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKNStems(on root: SCNNode) {
        if root.childNode(withName: "htIKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKNBees(on root: SCNNode) {
        if root.childNode(withName: "htIKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKNDew(on root: SCNNode) {
        if root.childNode(withName: "htIKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKNStone(on root: SCNNode) {
        if root.childNode(withName: "htIKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKNBase(on root: SCNNode) {
        if root.childNode(withName: "htIKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShirtFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
