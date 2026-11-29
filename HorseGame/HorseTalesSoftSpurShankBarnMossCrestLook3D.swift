import SceneKit
import UIKit

/// Soft HT SoftSpurShankBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurShankBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBHBlooms(on: root)
        addIBHStems(on: root)
        addIBHLeaves(on: root)
        addIBHBees(on: root)
        addIBHDew(on: root)
        addIBHGrass(on: root)
        addIBHButterfly(on: root)
        addIBHStone(on: root)
        addIBHSoil(on: root)
        addIBHCloth(on: root)
        addIBHBase(on: root)
        addIBHShadow(on: root)
        polishSoftSpurShankBarnMossCrestMaterials(on: root)
    }

    private static func addIBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurShankBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBHStems(on root: SCNNode) {
        if root.childNode(withName: "htIBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurShankBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurShankBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBHBees(on root: SCNNode) {
        if root.childNode(withName: "htIBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurShankBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBHDew(on root: SCNNode) {
        if root.childNode(withName: "htIBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurShankBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurShankBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurShankBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBHStone(on root: SCNNode) {
        if root.childNode(withName: "htIBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurShankBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurShankBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurShankBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBHBase(on root: SCNNode) {
        if root.childNode(withName: "htIBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurShankBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurShankBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurShankBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
