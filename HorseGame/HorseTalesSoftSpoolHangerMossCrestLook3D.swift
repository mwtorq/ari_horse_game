import SceneKit
import UIKit

/// Soft HT SoftSpoolHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBRBlooms(on: root)
        addKBRStems(on: root)
        addKBRLeaves(on: root)
        addKBRBees(on: root)
        addKBRDew(on: root)
        addKBRGrass(on: root)
        addKBRButterfly(on: root)
        addKBRStone(on: root)
        addKBRSoil(on: root)
        addKBRCloth(on: root)
        addKBRBase(on: root)
        addKBRShadow(on: root)
        polishSoftSpoolHangerMossCrestMaterials(on: root)
    }

    private static func addKBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBRStems(on root: SCNNode) {
        if root.childNode(withName: "htKBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBRBees(on root: SCNNode) {
        if root.childNode(withName: "htKBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBRDew(on root: SCNNode) {
        if root.childNode(withName: "htKBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBRStone(on root: SCNNode) {
        if root.childNode(withName: "htKBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBRBase(on root: SCNNode) {
        if root.childNode(withName: "htKBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpoolHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
