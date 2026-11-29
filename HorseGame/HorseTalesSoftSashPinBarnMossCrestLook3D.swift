import SceneKit
import UIKit

/// Soft HT SoftSashPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITOBlooms(on: root)
        addITOStems(on: root)
        addITOLeaves(on: root)
        addITOBees(on: root)
        addITODew(on: root)
        addITOGrass(on: root)
        addITOButterfly(on: root)
        addITOStone(on: root)
        addITOSoil(on: root)
        addITOCloth(on: root)
        addITOBase(on: root)
        addITOShadow(on: root)
        polishSoftSashPinBarnMossCrestMaterials(on: root)
    }

    private static func addITOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITOStems(on root: SCNNode) {
        if root.childNode(withName: "htITOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITOBees(on root: SCNNode) {
        if root.childNode(withName: "htITOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITODew(on root: SCNNode) {
        if root.childNode(withName: "htITODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITOGrass(on root: SCNNode) {
        if root.childNode(withName: "htITOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITOStone(on root: SCNNode) {
        if root.childNode(withName: "htITOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITOSoil(on root: SCNNode) {
        if root.childNode(withName: "htITOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITOCloth(on root: SCNNode) {
        if root.childNode(withName: "htITOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITOBase(on root: SCNNode) {
        if root.childNode(withName: "htITOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITOShadow(on root: SCNNode) {
        if root.childNode(withName: "htITOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSashPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
