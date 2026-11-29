import SceneKit
import UIKit

/// Soft HT SoftNeedleSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCOBlooms(on: root)
        addKCOStems(on: root)
        addKCOLeaves(on: root)
        addKCOBees(on: root)
        addKCODew(on: root)
        addKCOGrass(on: root)
        addKCOButterfly(on: root)
        addKCOStone(on: root)
        addKCOSoil(on: root)
        addKCOCloth(on: root)
        addKCOBase(on: root)
        addKCOShadow(on: root)
        polishSoftNeedleSprayMossCrestMaterials(on: root)
    }

    private static func addKCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCOStems(on root: SCNNode) {
        if root.childNode(withName: "htKCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCOBees(on root: SCNNode) {
        if root.childNode(withName: "htKCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCODew(on root: SCNNode) {
        if root.childNode(withName: "htKCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCOStone(on root: SCNNode) {
        if root.childNode(withName: "htKCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCOBase(on root: SCNNode) {
        if root.childNode(withName: "htKCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
