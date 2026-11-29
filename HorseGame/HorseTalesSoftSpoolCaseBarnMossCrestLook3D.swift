import SceneKit
import UIKit

/// Soft HT SoftSpoolCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBUBlooms(on: root)
        addKBUStems(on: root)
        addKBULeaves(on: root)
        addKBUBees(on: root)
        addKBUDew(on: root)
        addKBUGrass(on: root)
        addKBUButterfly(on: root)
        addKBUStone(on: root)
        addKBUSoil(on: root)
        addKBUCloth(on: root)
        addKBUBase(on: root)
        addKBUShadow(on: root)
        polishSoftSpoolCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBUStems(on root: SCNNode) {
        if root.childNode(withName: "htKBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBUBees(on root: SCNNode) {
        if root.childNode(withName: "htKBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBUDew(on root: SCNNode) {
        if root.childNode(withName: "htKBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBUStone(on root: SCNNode) {
        if root.childNode(withName: "htKBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBUBase(on root: SCNNode) {
        if root.childNode(withName: "htKBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpoolCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
