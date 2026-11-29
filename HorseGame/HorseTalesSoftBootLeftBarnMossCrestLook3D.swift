import SceneKit
import UIKit

/// Soft HT SoftBootLeftBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLeftBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFUBlooms(on: root)
        addIFUStems(on: root)
        addIFULeaves(on: root)
        addIFUBees(on: root)
        addIFUDew(on: root)
        addIFUGrass(on: root)
        addIFUButterfly(on: root)
        addIFUStone(on: root)
        addIFUSoil(on: root)
        addIFUCloth(on: root)
        addIFUBase(on: root)
        addIFUShadow(on: root)
        polishSoftBootLeftBarnMossCrestMaterials(on: root)
    }

    private static func addIFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLeftBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFUStems(on root: SCNNode) {
        if root.childNode(withName: "htIFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLeftBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLeftBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFUBees(on root: SCNNode) {
        if root.childNode(withName: "htIFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLeftBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFUDew(on root: SCNNode) {
        if root.childNode(withName: "htIFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLeftBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLeftBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLeftBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFUStone(on root: SCNNode) {
        if root.childNode(withName: "htIFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLeftBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLeftBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLeftBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFUBase(on root: SCNNode) {
        if root.childNode(withName: "htIFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLeftBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLeftBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLeftBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
