import SceneKit
import UIKit

/// Soft HT SoftPDRTipSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPDRTipSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETNBlooms(on: root)
        addETNStems(on: root)
        addETNLeaves(on: root)
        addETNBees(on: root)
        addETNDew(on: root)
        addETNGrass(on: root)
        addETNButterfly(on: root)
        addETNStone(on: root)
        addETNSoil(on: root)
        addETNCloth(on: root)
        addETNBase(on: root)
        addETNShadow(on: root)
        polishSoftPDRTipSetMossCrestMaterials(on: root)
    }

    private static func addETNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPDRTipSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETNStems(on root: SCNNode) {
        if root.childNode(withName: "htETNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPDRTipSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPDRTipSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETNBees(on root: SCNNode) {
        if root.childNode(withName: "htETNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPDRTipSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETNDew(on root: SCNNode) {
        if root.childNode(withName: "htETNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPDRTipSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETNGrass(on root: SCNNode) {
        if root.childNode(withName: "htETNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPDRTipSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPDRTipSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETNStone(on root: SCNNode) {
        if root.childNode(withName: "htETNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPDRTipSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETNSoil(on root: SCNNode) {
        if root.childNode(withName: "htETNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPDRTipSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETNCloth(on root: SCNNode) {
        if root.childNode(withName: "htETNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPDRTipSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETNBase(on root: SCNNode) {
        if root.childNode(withName: "htETNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPDRTipSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETNShadow(on root: SCNNode) {
        if root.childNode(withName: "htETNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPDRTipSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPDRTipSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
