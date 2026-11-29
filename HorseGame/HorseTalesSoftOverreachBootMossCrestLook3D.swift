import SceneKit
import UIKit

/// Soft HT SoftOverreachBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOverreachBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBUBlooms(on: root)
        addFBUStems(on: root)
        addFBULeaves(on: root)
        addFBUBees(on: root)
        addFBUDew(on: root)
        addFBUGrass(on: root)
        addFBUButterfly(on: root)
        addFBUStone(on: root)
        addFBUSoil(on: root)
        addFBUCloth(on: root)
        addFBUBase(on: root)
        addFBUShadow(on: root)
        polishSoftOverreachBootMossCrestMaterials(on: root)
    }

    private static func addFBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOverreachBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBUStems(on root: SCNNode) {
        if root.childNode(withName: "htFBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOverreachBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOverreachBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBUBees(on root: SCNNode) {
        if root.childNode(withName: "htFBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOverreachBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBUDew(on root: SCNNode) {
        if root.childNode(withName: "htFBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOverreachBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOverreachBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOverreachBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBUStone(on root: SCNNode) {
        if root.childNode(withName: "htFBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOverreachBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOverreachBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOverreachBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBUBase(on root: SCNNode) {
        if root.childNode(withName: "htFBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOverreachBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOverreachBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOverreachBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
