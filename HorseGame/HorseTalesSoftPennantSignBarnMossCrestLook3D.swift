import SceneKit
import UIKit

/// Soft HT SoftPennantSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVRBlooms(on: root)
        addIVRStems(on: root)
        addIVRLeaves(on: root)
        addIVRBees(on: root)
        addIVRDew(on: root)
        addIVRGrass(on: root)
        addIVRButterfly(on: root)
        addIVRStone(on: root)
        addIVRSoil(on: root)
        addIVRCloth(on: root)
        addIVRBase(on: root)
        addIVRShadow(on: root)
        polishSoftPennantSignBarnMossCrestMaterials(on: root)
    }

    private static func addIVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVRStems(on root: SCNNode) {
        if root.childNode(withName: "htIVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVRBees(on root: SCNNode) {
        if root.childNode(withName: "htIVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVRDew(on root: SCNNode) {
        if root.childNode(withName: "htIVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVRStone(on root: SCNNode) {
        if root.childNode(withName: "htIVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVRBase(on root: SCNNode) {
        if root.childNode(withName: "htIVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPennantSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
