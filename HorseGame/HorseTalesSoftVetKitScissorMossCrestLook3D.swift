import SceneKit
import UIKit

/// Soft HT SoftVetKitScissorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitScissorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLPBlooms(on: root)
        addHLPStems(on: root)
        addHLPLeaves(on: root)
        addHLPBees(on: root)
        addHLPDew(on: root)
        addHLPGrass(on: root)
        addHLPButterfly(on: root)
        addHLPStone(on: root)
        addHLPSoil(on: root)
        addHLPCloth(on: root)
        addHLPBase(on: root)
        addHLPShadow(on: root)
        polishSoftVetKitScissorMossCrestMaterials(on: root)
    }

    private static func addHLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitScissorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLPStems(on root: SCNNode) {
        if root.childNode(withName: "htHLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitScissorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitScissorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLPBees(on root: SCNNode) {
        if root.childNode(withName: "htHLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitScissorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLPDew(on root: SCNNode) {
        if root.childNode(withName: "htHLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitScissorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitScissorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitScissorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLPStone(on root: SCNNode) {
        if root.childNode(withName: "htHLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitScissorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitScissorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitScissorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLPBase(on root: SCNNode) {
        if root.childNode(withName: "htHLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitScissorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitScissorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitScissorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
