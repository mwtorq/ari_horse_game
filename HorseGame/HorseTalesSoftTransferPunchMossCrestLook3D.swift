import SceneKit
import UIKit

/// Soft HT SoftTransferPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTransferPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBHBlooms(on: root)
        addDBHStems(on: root)
        addDBHLeaves(on: root)
        addDBHBees(on: root)
        addDBHDew(on: root)
        addDBHGrass(on: root)
        addDBHButterfly(on: root)
        addDBHStone(on: root)
        addDBHSoil(on: root)
        addDBHCloth(on: root)
        addDBHBase(on: root)
        addDBHShadow(on: root)
        polishSoftTransferPunchMossCrestMaterials(on: root)
    }

    private static func addDBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTransferPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBHStems(on root: SCNNode) {
        if root.childNode(withName: "htDBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTransferPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTransferPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBHBees(on root: SCNNode) {
        if root.childNode(withName: "htDBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTransferPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBHDew(on root: SCNNode) {
        if root.childNode(withName: "htDBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTransferPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTransferPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTransferPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBHStone(on root: SCNNode) {
        if root.childNode(withName: "htDBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTransferPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTransferPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTransferPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBHBase(on root: SCNNode) {
        if root.childNode(withName: "htDBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTransferPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTransferPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTransferPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
