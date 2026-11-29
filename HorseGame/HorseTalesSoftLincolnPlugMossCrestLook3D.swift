import SceneKit
import UIKit

/// Soft HT SoftLincolnPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLincolnPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENOBlooms(on: root)
        addENOStems(on: root)
        addENOLeaves(on: root)
        addENOBees(on: root)
        addENODew(on: root)
        addENOGrass(on: root)
        addENOButterfly(on: root)
        addENOStone(on: root)
        addENOSoil(on: root)
        addENOCloth(on: root)
        addENOBase(on: root)
        addENOShadow(on: root)
        polishSoftLincolnPlugMossCrestMaterials(on: root)
    }

    private static func addENOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLincolnPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENOStems(on root: SCNNode) {
        if root.childNode(withName: "htENOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLincolnPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLincolnPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENOBees(on root: SCNNode) {
        if root.childNode(withName: "htENOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLincolnPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENODew(on root: SCNNode) {
        if root.childNode(withName: "htENODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLincolnPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENOGrass(on root: SCNNode) {
        if root.childNode(withName: "htENOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLincolnPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLincolnPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENOStone(on root: SCNNode) {
        if root.childNode(withName: "htENOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLincolnPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENOSoil(on root: SCNNode) {
        if root.childNode(withName: "htENOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLincolnPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENOCloth(on root: SCNNode) {
        if root.childNode(withName: "htENOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLincolnPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENOBase(on root: SCNNode) {
        if root.childNode(withName: "htENOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLincolnPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENOShadow(on root: SCNNode) {
        if root.childNode(withName: "htENOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLincolnPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLincolnPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
