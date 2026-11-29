import SceneKit
import UIKit

/// Soft HT SoftChapsFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGXBlooms(on: root)
        addIGXStems(on: root)
        addIGXLeaves(on: root)
        addIGXBees(on: root)
        addIGXDew(on: root)
        addIGXGrass(on: root)
        addIGXButterfly(on: root)
        addIGXStone(on: root)
        addIGXSoil(on: root)
        addIGXCloth(on: root)
        addIGXBase(on: root)
        addIGXShadow(on: root)
        polishSoftChapsFitBarnMossCrestMaterials(on: root)
    }

    private static func addIGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGXStems(on root: SCNNode) {
        if root.childNode(withName: "htIGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGXBees(on root: SCNNode) {
        if root.childNode(withName: "htIGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGXDew(on root: SCNNode) {
        if root.childNode(withName: "htIGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGXStone(on root: SCNNode) {
        if root.childNode(withName: "htIGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGXBase(on root: SCNNode) {
        if root.childNode(withName: "htIGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChapsFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
