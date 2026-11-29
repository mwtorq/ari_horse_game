import SceneKit
import UIKit

/// Soft HT SoftTieWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILXBlooms(on: root)
        addILXStems(on: root)
        addILXLeaves(on: root)
        addILXBees(on: root)
        addILXDew(on: root)
        addILXGrass(on: root)
        addILXButterfly(on: root)
        addILXStone(on: root)
        addILXSoil(on: root)
        addILXCloth(on: root)
        addILXBase(on: root)
        addILXShadow(on: root)
        polishSoftTieWashBarnMossCrestMaterials(on: root)
    }

    private static func addILXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILXStems(on root: SCNNode) {
        if root.childNode(withName: "htILXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILXBees(on root: SCNNode) {
        if root.childNode(withName: "htILXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILXDew(on root: SCNNode) {
        if root.childNode(withName: "htILXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILXGrass(on root: SCNNode) {
        if root.childNode(withName: "htILXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILXStone(on root: SCNNode) {
        if root.childNode(withName: "htILXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILXSoil(on root: SCNNode) {
        if root.childNode(withName: "htILXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILXCloth(on root: SCNNode) {
        if root.childNode(withName: "htILXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILXBase(on root: SCNNode) {
        if root.childNode(withName: "htILXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILXShadow(on root: SCNNode) {
        if root.childNode(withName: "htILXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
