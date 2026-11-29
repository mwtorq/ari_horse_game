import SceneKit
import UIKit

/// Soft HT SoftSpotPuttyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpotPuttyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPEBlooms(on: root)
        addEPEStems(on: root)
        addEPELeaves(on: root)
        addEPEBees(on: root)
        addEPEDew(on: root)
        addEPEGrass(on: root)
        addEPEButterfly(on: root)
        addEPEStone(on: root)
        addEPESoil(on: root)
        addEPECloth(on: root)
        addEPEBase(on: root)
        addEPEShadow(on: root)
        polishSoftSpotPuttyMossCrestMaterials(on: root)
    }

    private static func addEPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpotPuttyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPEStems(on root: SCNNode) {
        if root.childNode(withName: "htEPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpotPuttyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpotPuttyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPEBees(on root: SCNNode) {
        if root.childNode(withName: "htEPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpotPuttyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPEDew(on root: SCNNode) {
        if root.childNode(withName: "htEPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpotPuttyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpotPuttyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpotPuttyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPEStone(on root: SCNNode) {
        if root.childNode(withName: "htEPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpotPuttyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPESoil(on root: SCNNode) {
        if root.childNode(withName: "htEPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpotPuttyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPECloth(on root: SCNNode) {
        if root.childNode(withName: "htEPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpotPuttyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPEBase(on root: SCNNode) {
        if root.childNode(withName: "htEPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpotPuttyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpotPuttyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpotPuttyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
