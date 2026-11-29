import SceneKit
import UIKit

/// Soft HT SoftRosetteRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRHBlooms(on: root)
        addIRHStems(on: root)
        addIRHLeaves(on: root)
        addIRHBees(on: root)
        addIRHDew(on: root)
        addIRHGrass(on: root)
        addIRHButterfly(on: root)
        addIRHStone(on: root)
        addIRHSoil(on: root)
        addIRHCloth(on: root)
        addIRHBase(on: root)
        addIRHShadow(on: root)
        polishSoftRosetteRedBarnMossCrestMaterials(on: root)
    }

    private static func addIRHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRHStems(on root: SCNNode) {
        if root.childNode(withName: "htIRHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRHBees(on root: SCNNode) {
        if root.childNode(withName: "htIRHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRHDew(on root: SCNNode) {
        if root.childNode(withName: "htIRHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRHStone(on root: SCNNode) {
        if root.childNode(withName: "htIRHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRHBase(on root: SCNNode) {
        if root.childNode(withName: "htIRHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
