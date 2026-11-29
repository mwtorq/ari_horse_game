import SceneKit
import UIKit

/// Soft HT SoftPlaqueTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYOBlooms(on: root)
        addIYOStems(on: root)
        addIYOLeaves(on: root)
        addIYOBees(on: root)
        addIYODew(on: root)
        addIYOGrass(on: root)
        addIYOButterfly(on: root)
        addIYOStone(on: root)
        addIYOSoil(on: root)
        addIYOCloth(on: root)
        addIYOBase(on: root)
        addIYOShadow(on: root)
        polishSoftPlaqueTrayBarnMossCrestMaterials(on: root)
    }

    private static func addIYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYOStems(on root: SCNNode) {
        if root.childNode(withName: "htIYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYOBees(on root: SCNNode) {
        if root.childNode(withName: "htIYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYODew(on root: SCNNode) {
        if root.childNode(withName: "htIYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYOStone(on root: SCNNode) {
        if root.childNode(withName: "htIYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYOBase(on root: SCNNode) {
        if root.childNode(withName: "htIYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
