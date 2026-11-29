import SceneKit
import UIKit

/// Soft HT SoftBootClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFWBlooms(on: root)
        addIFWStems(on: root)
        addIFWLeaves(on: root)
        addIFWBees(on: root)
        addIFWDew(on: root)
        addIFWGrass(on: root)
        addIFWButterfly(on: root)
        addIFWStone(on: root)
        addIFWSoil(on: root)
        addIFWCloth(on: root)
        addIFWBase(on: root)
        addIFWShadow(on: root)
        polishSoftBootClipBarnMossCrestMaterials(on: root)
    }

    private static func addIFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFWStems(on root: SCNNode) {
        if root.childNode(withName: "htIFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFWBees(on root: SCNNode) {
        if root.childNode(withName: "htIFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFWDew(on root: SCNNode) {
        if root.childNode(withName: "htIFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFWStone(on root: SCNNode) {
        if root.childNode(withName: "htIFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFWBase(on root: SCNNode) {
        if root.childNode(withName: "htIFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
