import SceneKit
import UIKit

/// Soft HT SoftLipWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLOBlooms(on: root)
        addKLOStems(on: root)
        addKLOLeaves(on: root)
        addKLOBees(on: root)
        addKLODew(on: root)
        addKLOGrass(on: root)
        addKLOButterfly(on: root)
        addKLOStone(on: root)
        addKLOSoil(on: root)
        addKLOCloth(on: root)
        addKLOBase(on: root)
        addKLOShadow(on: root)
        polishSoftLipWashBarnMossCrestMaterials(on: root)
    }

    private static func addKLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLOStems(on root: SCNNode) {
        if root.childNode(withName: "htKLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLOBees(on root: SCNNode) {
        if root.childNode(withName: "htKLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLODew(on root: SCNNode) {
        if root.childNode(withName: "htKLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLOStone(on root: SCNNode) {
        if root.childNode(withName: "htKLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLOBase(on root: SCNNode) {
        if root.childNode(withName: "htKLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
