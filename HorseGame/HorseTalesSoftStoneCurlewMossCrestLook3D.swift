import SceneKit
import UIKit

/// Soft HT SoftStoneCurlewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoneCurlewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMSBlooms(on: root)
        addBMSStems(on: root)
        addBMSLeaves(on: root)
        addBMSBees(on: root)
        addBMSDew(on: root)
        addBMSGrass(on: root)
        addBMSButterfly(on: root)
        addBMSStone(on: root)
        addBMSSoil(on: root)
        addBMSCloth(on: root)
        addBMSBase(on: root)
        addBMSShadow(on: root)
        polishSoftStoneCurlewMossCrestMaterials(on: root)
    }

    private static func addBMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoneCurlewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMSStems(on root: SCNNode) {
        if root.childNode(withName: "htBMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoneCurlewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoneCurlewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMSBees(on root: SCNNode) {
        if root.childNode(withName: "htBMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoneCurlewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMSDew(on root: SCNNode) {
        if root.childNode(withName: "htBMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoneCurlewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoneCurlewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoneCurlewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMSStone(on root: SCNNode) {
        if root.childNode(withName: "htBMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoneCurlewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCurlewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCurlewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMSBase(on root: SCNNode) {
        if root.childNode(withName: "htBMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCurlewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCurlewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoneCurlewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
