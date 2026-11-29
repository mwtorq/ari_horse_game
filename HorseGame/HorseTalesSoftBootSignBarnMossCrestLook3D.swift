import SceneKit
import UIKit

/// Soft HT SoftBootSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFRBlooms(on: root)
        addIFRStems(on: root)
        addIFRLeaves(on: root)
        addIFRBees(on: root)
        addIFRDew(on: root)
        addIFRGrass(on: root)
        addIFRButterfly(on: root)
        addIFRStone(on: root)
        addIFRSoil(on: root)
        addIFRCloth(on: root)
        addIFRBase(on: root)
        addIFRShadow(on: root)
        polishSoftBootSignBarnMossCrestMaterials(on: root)
    }

    private static func addIFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFRStems(on root: SCNNode) {
        if root.childNode(withName: "htIFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFRBees(on root: SCNNode) {
        if root.childNode(withName: "htIFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFRDew(on root: SCNNode) {
        if root.childNode(withName: "htIFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFRStone(on root: SCNNode) {
        if root.childNode(withName: "htIFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFRBase(on root: SCNNode) {
        if root.childNode(withName: "htIFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
