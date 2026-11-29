import SceneKit
import UIKit

/// Soft HT SoftPennantWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVUBlooms(on: root)
        addIVUStems(on: root)
        addIVULeaves(on: root)
        addIVUBees(on: root)
        addIVUDew(on: root)
        addIVUGrass(on: root)
        addIVUButterfly(on: root)
        addIVUStone(on: root)
        addIVUSoil(on: root)
        addIVUCloth(on: root)
        addIVUBase(on: root)
        addIVUShadow(on: root)
        polishSoftPennantWashBarnMossCrestMaterials(on: root)
    }

    private static func addIVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVUStems(on root: SCNNode) {
        if root.childNode(withName: "htIVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVUBees(on root: SCNNode) {
        if root.childNode(withName: "htIVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVUDew(on root: SCNNode) {
        if root.childNode(withName: "htIVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVUStone(on root: SCNNode) {
        if root.childNode(withName: "htIVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVUBase(on root: SCNNode) {
        if root.childNode(withName: "htIVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPennantWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
