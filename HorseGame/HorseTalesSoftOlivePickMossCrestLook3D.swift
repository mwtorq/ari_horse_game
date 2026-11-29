import SceneKit
import UIKit

/// Soft HT SoftOlivePickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOlivePickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXRBlooms(on: root)
        addDXRStems(on: root)
        addDXRLeaves(on: root)
        addDXRBees(on: root)
        addDXRDew(on: root)
        addDXRGrass(on: root)
        addDXRButterfly(on: root)
        addDXRStone(on: root)
        addDXRSoil(on: root)
        addDXRCloth(on: root)
        addDXRBase(on: root)
        addDXRShadow(on: root)
        polishSoftOlivePickMossCrestMaterials(on: root)
    }

    private static func addDXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softOlivePickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXRStems(on root: SCNNode) {
        if root.childNode(withName: "htDXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softOlivePickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softOlivePickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXRBees(on root: SCNNode) {
        if root.childNode(withName: "htDXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softOlivePickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXRDew(on root: SCNNode) {
        if root.childNode(withName: "htDXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softOlivePickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softOlivePickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softOlivePickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXRStone(on root: SCNNode) {
        if root.childNode(withName: "htDXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softOlivePickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOlivePickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOlivePickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXRBase(on root: SCNNode) {
        if root.childNode(withName: "htDXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOlivePickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOlivePickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOlivePickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
