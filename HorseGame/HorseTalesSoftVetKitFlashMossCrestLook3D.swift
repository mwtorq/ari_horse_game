import SceneKit
import UIKit

/// Soft HT SoftVetKitFlashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitFlashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMABlooms(on: root)
        addHMAStems(on: root)
        addHMALeaves(on: root)
        addHMABees(on: root)
        addHMADew(on: root)
        addHMAGrass(on: root)
        addHMAButterfly(on: root)
        addHMAStone(on: root)
        addHMASoil(on: root)
        addHMACloth(on: root)
        addHMABase(on: root)
        addHMAShadow(on: root)
        polishSoftVetKitFlashMossCrestMaterials(on: root)
    }

    private static func addHMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitFlashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMAStems(on root: SCNNode) {
        if root.childNode(withName: "htHMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitFlashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitFlashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMABees(on root: SCNNode) {
        if root.childNode(withName: "htHMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitFlashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMADew(on root: SCNNode) {
        if root.childNode(withName: "htHMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitFlashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitFlashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitFlashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMAStone(on root: SCNNode) {
        if root.childNode(withName: "htHMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitFlashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMASoil(on root: SCNNode) {
        if root.childNode(withName: "htHMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitFlashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMACloth(on root: SCNNode) {
        if root.childNode(withName: "htHMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitFlashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMABase(on root: SCNNode) {
        if root.childNode(withName: "htHMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitFlashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVetKitFlashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitFlashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
